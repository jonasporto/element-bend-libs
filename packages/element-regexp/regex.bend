import Base
import ./uprops.bend as Up
import ./ucase.bend as Uc

# Regular expressions (the JavaScript syntax Element needs so far), pure:
# a pattern is parsed with a stack of open groups, compiled to a small
# program (char, class, any, split, jump, save, assert, match) and run by a
# backtracking matcher over an explicit thread stack with fuel: a pattern
# that explodes stops with an error, it is never guessed.
#
# Supported: literals and escapes (\n \t \r \f \v \0 \xHH \uHHHH, \/ and
# other escaped punctuation), ., classes [...] with ranges, negation and the
# \d \w \s \D \W \S shorthands, alternation, capturing and (?:) groups,
# * + ? {n} {n,} {n,m} with lazy forms, ^ $ (multiline with m), \b \B,
# lookahead (?= (?! and lookbehind (?<= (?<!, named groups (?<name> (the
# names are the caller's: a RegExp builds match.groups), and the flags g i m s y.
# Backreferences \1..\N match the text the group captured (empty when it
# took no part). Under u or v: \p{...} and \P{...} (the properties
# uprops.bend lists, as V8 matches them, with and without i) and
# \u{H...}. Not yet: \k<name>, a property not listed there, a backreference inside a
# lookbehind (JavaScript matches it backwards), \N past the last group (a
# legacy octal escape); they are syntax errors ("not supported"), not
# silent mismatches.
# With i, letters fold in ASCII and Latin-1.
#
# A quantified atom repeats as ECMAScript's RepeatMatcher says (22.2.2.3.1):
# each iteration starts with the atom's groups cleared ((?:(a)|b)+ on "ab"
# leaves group 1 undefined), and an optional iteration (past the minimum)
# that ends where it began fails. Without that check a body that can match
# empty looped on the spot until the fuel ran out: highlight.js's
# /(^(<[^>]+>|\t|)+|\n)/gm stopped on the empty string RegExp is checked on
# (rust-lang.org, 2026-11-14); (a|)?b took "" for its group where V8 has
# undefined. A pattern that truly explodes ((a+)+b on a's) still stops.

type CI is Data:
  CRange{lo: U32, hi: U32}
  CShort{kind: U32}
  # a Unicode property (\p{...}), resolved when the class is compiled
  CProp{p: Up.UP}

type Rx is Data:
  XEmpty{}
  XChar{c: U32}
  XAny{}
  XClass{neg: Bool, items: +List<CI>}
  XAssert{kind: U32}
  XSeq{a: Rx, b: Rx}
  XAlt{a: Rx, b: Rx}
  XGroup{idx: U32, r: Rx}
  XRep{r: Rx, min: U32, max: U32, greedy: Bool}
  # lookaround: 1 (?=, 2 (?!, 3 (?<=, 4 (?<!
  XLook{kind: U32, r: Rx}
  XBack{n: U32}
  # a counted repetition's copies (r{n,m}): XIter is one of the n it must
  # take, XOpt one past them: r, and the copies after it (rest) only when
  # r took part
  XIter{r: Rx}
  XOpt{r: Rx, rest: Rx, greedy: Bool}

type I is Data:
  IChar{c: U32}
  IAny{}
  IClass{neg: Bool, items: +List<CI>}
  ISplit{a: U32, b: U32}
  IJmp{a: U32}
  ISave{n: U32}
  IAssert{kind: U32}
  IMatch{}
  # Lookaround. ILook pushes a barrier (a thread at `fail` holding the state
  # before it) and runs the body; a lookbehind also pushes the starts its
  # body may take (lo..hi characters back). ILookEnd (the body matched)
  # drops the threads down to the barrier: the body's choices are not
  # revisited (lookaround is atomic in JavaScript). ILookFail is the barrier
  # run when every way through the body failed.
  ILook{fail: U32, behind: Bool, lo: U32, hi: U32}
  ILookEnd{kind: U32, end: U32, fail: U32}
  ILookFail{kind: U32, end: U32}
  # a backreference: the text group n captured, again
  IBack{n: U32}
  # an iteration's start: groups lo..hi cleared (IClear); the position kept
  # in mark k (IMark), and the iteration failed when it ends there (ICheck)
  IClear{lo: U32, hi: U32}
  IMark{k: U32}
  ICheck{k: U32}

type Code is Data:
  Code{ins: +List<I>, next: U32}

type PT is Data:
  PTip{}
  PLeaf{k: U32, i: I}
  PNode{lo: PT, hi: PT}

type Fr is Data:
  Fr{alts: +List<Rx>, cur: +List<Rx>, cap: U32}

type PS is Data:
  PS{alts: +List<Rx>, cur: +List<Rx>, stack: +List<Fr>, groups: U32, cap: U32}
  PErr{msg: String}

type RxRes is Data:
  RxOk{r: Rx, groups: U32}
  RxErr{msg: String}

# (marks: where each open optional iteration began, by its loop's depth)
type Thread is Data:
  Thread{pc: U32, pos: U32, prev: U32, rest: String, saves: +List<U32>, marks: +List<U32>}

type Match is Data:
  NoMatch{}
  Matched{start: U32, end: U32, caps: +List<U32>}
  MErr{msg: String}

type Esc is Data:
  Esc{short: U32, assert: U32, c: U32, used: Nat}

type Q is Data:
  Q{min: U32, max: U32, used: Nat}

type CS is Data:
  CS{items: +List<CI>, rest: String, ok: Bool}

type PK is Data:
  PK{s: String, ps: PS}
  PFin{r: RxRes}

type St is Data:
  TRun{t: Thread, stack: +List<Thread>}
  TDone{m: Match}

type Prog is Data:
  Prog{pt: PT, groups: U32}
  PBad{msg: String}

# The syntax tree, binary (sequence and alternation have two sides).

# The program by pc: a trie on the pc's bits (the heap's shape in vm.bend).

# A parse in progress: finished alternatives of the current group, its
# current sequence (reversed), the enclosing groups, the next group index.

# ---- parsing ----------------------------------------------------------------------------

def unset() -> U32:
  4294967295

def seq_of(xs: List<&2, Rx>, +acc: Rx) -> Rx:
  match xs:
    case Nil{}:
      acc
    case Con{x, t}:
      seq_of(t, XSeq{x, acc})

# The current sequence (reversed) as one tree.
def seq(xs: List<&2, Rx>) -> Rx:
  match xs:
    case Nil{}:
      XEmpty{}
    case Con{x, t}:
      seq_of(t, x)

def alt_of(xs: List<&2, Rx>, +acc: Rx) -> Rx:
  match xs:
    case Nil{}:
      acc
    case Con{x, t}:
      alt_of(t, XAlt{x, acc})

# Alternatives (reversed: the last is first in the list) as one tree.
def alts_tree(xs: List<&2, Rx>, +last: Rx) -> Rx:
  alt_of(xs, last)

def hexd(+c: U32) -> U32:
  Bool.pick(U32, (c >= 48 : U32) && (c <= 57 : U32), (c - 48 : U32), Bool.pick(U32, (c >= 97 : U32) && (c <= 102 : U32), (c - 87 : U32),
    Bool.pick(U32, (c >= 65 : U32) && (c <= 70 : U32), (c - 55 : U32), 99)))

def hex_n(s: String, n: Nat, +acc: U32) -> U32:
  match s:
    case SNil{}:
      acc
    case SCon{c, t}:
      match n:
        case 0n:
          acc
        case 1n+r:
          hex_n(t, r, ((acc * 16 : U32) + hexd(Char.to_u32(c)) : U32))

def code0(s: String) -> U32:
  match s:
    case SNil{}:
      0
    case SCon{c, t}:
      Char.to_u32(c)

# An escape's meaning: a shorthand class (d w s D W S: 1..6), an assertion
# (\b 12, \B 13) or a character; `used` is how many characters followed the
# backslash.

def esc_plain(+e: U32, +s: String) -> Esc:
  Bool.pick(Esc, U32.is_eq(e, 100), Esc{1, 0, 0, 1n}, Bool.pick(Esc, U32.is_eq(e, 119), Esc{2, 0, 0, 1n}, Bool.pick(Esc, U32.is_eq(e, 115), Esc{3, 0, 0, 1n},
  Bool.pick(Esc, U32.is_eq(e, 68), Esc{4, 0, 0, 1n}, Bool.pick(Esc, U32.is_eq(e, 87), Esc{5, 0, 0, 1n}, Bool.pick(Esc, U32.is_eq(e, 83), Esc{6, 0, 0, 1n},
  Bool.pick(Esc, U32.is_eq(e, 98), Esc{0, 12, 0, 1n}, Bool.pick(Esc, U32.is_eq(e, 66), Esc{0, 13, 0, 1n},
  Bool.pick(Esc, U32.is_eq(e, 110), Esc{0, 0, 10, 1n}, Bool.pick(Esc, U32.is_eq(e, 116), Esc{0, 0, 9, 1n}, Bool.pick(Esc, U32.is_eq(e, 114), Esc{0, 0, 13, 1n},
  Bool.pick(Esc, U32.is_eq(e, 102), Esc{0, 0, 12, 1n}, Bool.pick(Esc, U32.is_eq(e, 118), Esc{0, 0, 11, 1n}, Bool.pick(Esc, U32.is_eq(e, 48), Esc{0, 0, 0, 1n},
  Bool.pick(Esc, U32.is_eq(e, 120), Esc{0, 0, hex_n(String.drop(s, 1n), 2n, 0), 3n},
  Bool.pick(Esc, U32.is_eq(e, 117), Esc{0, 0, hex_n(String.drop(s, 1n), 4n, 0), 5n}, Esc{0, 0, e, 1n}))))))))))))))))

def esc_of(+s: String) -> Esc:
  +e = code0(s)
  # a property escape the u pre-pass wrote (ustep_prop): short 1000 + its code
  +cnt = Up.count()
  +top = ((cnt + 1 : U32) * 4 : U32)
  +off = (e - 983040 : U32)
  +pua = (e >= 983044 : U32) && (off < top : U32)
  Bool.pick(Esc, pua, Esc{(off + 1000 : U32), 0, 0, 1n}, esc_plain(e, s))

def is_digit(+c: U32) -> Bool:
  (c >= 48 : U32) && (c <= 57 : U32)

# Stop at the first non-digit. Only scalar alternatives are eager; the
# unused remainder must not recursively run or allocate continuations.
def num_until(s: String, +acc: U32, +n: Nat, stopped: Bool) -> Esc:
  match s:
    case SNil{}:
      Esc{0, 0, acc, n}
    case SCon{c, t}:
      match stopped:
        case True{}:
          Esc{0, 0, acc, n}
        case False{}:
          +k = Char.to_u32(c)
          +digit = is_digit(k)
          num_until(t, Bool.pick(U32, digit, ((acc * 10 : U32) + (k - 48 : U32) : U32), acc), Bool.pick(Nat, digit, Nat.add(n, 1n), n), Bool.not(digit))

def num_go(s: String, acc: U32, n: Nat) -> Esc:
  num_until(s, acc, n, False{})

def esc_c(e: Esc) -> U32:
  match e:
    case Esc{short, assert, c, used}:
      c

def esc_used(e: Esc) -> Nat:
  match e:
    case Esc{short, assert, c, used}:
      used

# {n}, {n,}, {n,m} after `{`: min, max (unset: no bound), characters used;
# used 0 when it is not a quantifier (then "{" is a literal).

def quant_of(+s: String) -> Q:
  +a = num_go(s, 0, 0n)
  +after = String.drop(s, esc_used(a))
  +comma = String.starts_with(after, ",")
  +b = num_go(String.drop(after, 1n), 0, 0n)
  +after_b = String.drop(after, Nat.add(1n, esc_used(b)))
  Bool.pick(Q, U32.is_zero(U32.from_nat(esc_used(a))), Q{0, 0, 0n},
    Bool.pick(Q, String.starts_with(after, "}"), Q{esc_c(a), esc_c(a), Nat.add(esc_used(a), 1n)},
      Bool.pick(Q, comma && String.starts_with(after_b, "}"),
        Q{esc_c(a), Bool.pick(U32, U32.is_zero(U32.from_nat(esc_used(b))), unset(), esc_c(b)), Nat.add(Nat.add(esc_used(a), esc_used(b)), 2n)},
        Q{0, 0, 0n})))

def esc_short(e: Esc) -> U32:
  match e:
    case Esc{short, assert, c, used}:
      short

# ---- character classes --------------------------------------------------------------------

def ci_of(+e: Esc, +c: U32) -> CI:
  Bool.pick(CI, U32.is_zero(esc_short(e)), CRange{c, c}, CShort{esc_short(e)})

def class_loop(fuel: Nat, s: String, close: Bool, +acc: List<&2, CI>) -> CS:
  match fuel:
    case 0n:
      CS{acc, s, False{}}
    case 1n+f:
      match s:
        case SNil{}:
          CS{acc, SNil{}, False{}}
        case SCon{+c, +t}:
          match close:
            case True{}:
              CS{List.reverse(&2, CI, acc), t, True{}}
            case False{}:
              +k = Char.to_u32(c)
              +e = esc_of(t)
              +lo = Bool.pick(U32, U32.is_eq(k, 92), esc_c(e), k)
              +after = Bool.pick(String, U32.is_eq(k, 92), String.drop(t, esc_used(e)), t)
              +range = String.starts_with(after, "-") && Bool.not(String.starts_with(after, "-]")) && Bool.not(String.is_empty(String.drop(after, 1n)))
              +hi_s = String.drop(after, 1n)
              +hk = code0(hi_s)
              +he = esc_of(String.drop(hi_s, 1n))
              +hi = Bool.pick(U32, U32.is_eq(hk, 92), esc_c(he), hk)
              +after_hi = Bool.pick(String, U32.is_eq(hk, 92), String.drop(hi_s, Nat.add(1n, esc_used(he))), String.drop(hi_s, 1n))
              +item = Bool.pick(CI, U32.is_eq(k, 92) && Bool.not(U32.is_zero(esc_short(e))), CShort{esc_short(e)}, Bool.pick(CI, range, CRange{lo, hi}, CRange{lo, lo}))
              +next = Bool.pick(String, range, after_hi, after)
              class_loop(f, next, String.starts_with(next, "]"), item <> acc)

# One class member at s: a character, an escape, or a range a-b; `close`
# says s starts with the closing bracket.
def class_go(fuel: Nat, +s: String, +acc: List<&2, CI>) -> CS:
  class_loop(fuel, s, String.starts_with(s, "]"), acc)

# ---- the parse loop -------------------------------------------------------------------------

def push_atom(ps: PS, +x: Rx) -> PS:
  match ps:
    case PS{alts, cur, stack, groups, cap}:
      PS{alts, x <> cur, stack, groups, cap}
    case PErr{msg}:
      PErr{msg}

# ---- compiling ------------------------------------------------------------------------------

def rep_n(k: Nat, +r: Rx, +acc: Rx) -> Rx:
  match k:
    case 0n:
      acc
    case 1n+n:
      rep_n(n, r, XSeq{XIter{r}, acc})

def opt_n(k: Nat, +r: Rx, +greedy: Bool) -> Rx:
  match k:
    case 0n:
      XEmpty{}
    case 1n+n:
      XOpt{r, opt_n(n, r, greedy), greedy}

# Only build the chosen tail. An eager pick builds up to1000 optional copies
# even for an unbounded repetition, then immediately discards that tree.
def expand_tail(unbounded: Bool, +r: Rx, +min: U32, +max: U32, +greedy: Bool) -> Rx:
  match unbounded:
    case True{}:
      XRep{r, 0, unset(), greedy}
    case False{}:
      opt_n(U32.to_nat(U32.min((max - min : U32), 1000)), r, greedy)

# r{min,max} as min copies, then (max - min) optional ones or a star.
def expand(+r: Rx, +min: U32, +max: U32, +greedy: Bool) -> Rx:
  +tail = expand_tail(U32.is_eq(max, unset()), r, min, max, greedy)
  rep_n(U32.to_nat(U32.min(min, 1000)), r, tail)

def rep_selected(loop: Bool, +r: Rx, +min: U32, +max: U32, +greedy: Bool) -> Rx:
  match loop:
    case True{}:
      XRep{r, min, max, greedy}
    case False{}:
      expand(r, min, max, greedy)

# The last atom repeated (a quantifier); a quantifier with nothing before it
# is an error.
# r{min,max} as the compiler takes it: ? and * stay loops, anything else is
# expanded here (min copies, then optional ones or a *).
def rep_of(+r: Rx, +min: U32, +max: U32, +greedy: Bool) -> Rx:
  rep_selected(U32.is_zero(min) && (U32.is_eq(max, 1) || U32.is_eq(max, unset())), r, min, max, greedy)

def repeat_last(ps: PS, +min: U32, +max: U32, +greedy: Bool) -> PS:
  match ps:
    case PS{alts, cur, stack, groups, cap}:
      match cur:
        case Nil{}:
          PErr{"nothing to repeat"}
        case Con{x, t}:
          PS{alts, rep_of(x, min, max, greedy) <> t, stack, groups, cap}
    case PErr{msg}:
      PErr{msg}

def bar(ps: PS) -> PS:
  match ps:
    case PS{alts, cur, stack, groups, cap}:
      PS{seq(cur) <> alts, Nil{}, stack, groups, cap}
    case PErr{msg}:
      PErr{msg}

def open_group(ps: PS, +capturing: Bool) -> PS:
  match ps:
    case PS{alts, cur, stack, +groups, cap}:
      +g = Bool.pick(U32, capturing, (groups + 1 : U32), 0)
      PS{Nil{}, Nil{}, Fr{alts, cur, cap} <> stack, Bool.pick(U32, capturing, (groups + 1 : U32), groups), g}
    case PErr{msg}:
      PErr{msg}

# A group's body as its kind wants it: plain (?:), a capture, or a
# lookaround (its cap is 4294967280 + the lookaround's kind).
def wrap_group(plain: Bool, +cap: U32, +body: Rx) -> Rx:
  match plain:
    case True{}:
      body
    case False{}:
      Bool.pick(Rx, (cap > 4294967280 : U32), XLook{(cap - 4294967280 : U32), body}, XGroup{cap, body})

def open_look(ps: PS, +kind: U32) -> PS:
  match ps:
    case PS{alts, cur, stack, groups, cap}:
      PS{Nil{}, Nil{}, Fr{alts, cur, cap} <> stack, groups, (4294967280 + kind : U32)}
    case PErr{msg}:
      PErr{msg}

# the characters of "?<name>" (0: no closing >)
def upto_gt(s: String, +n: Nat) -> Nat:
  match s:
    case SNil{}:
      0n
    case SCon{c, t}:
      Bool.pick(Nat, U32.is_eq(Char.to_u32(c), 62), Nat.add(n, 1n), upto_gt(t, Nat.add(n, 1n)))

def named_open(n: Nat, +t: String, +ps: PS) -> PK:
  match n:
    case 0n:
      PFin{RxErr{"invalid capture group name"}}
    case 1n+r:
      PK{String.drop(t, Nat.add(r, 1n)), open_group(ps, True{})}

def close_group(ps: PS) -> PS:
  match ps:
    case PS{alts, cur, stack, groups, +cap}:
      match stack:
        case Nil{}:
          PErr{"unmatched )"}
        case Con{fr, st}:
          match fr:
            case Fr{palts, pcur, pcap}:
              +body = alts_tree(alts, seq(cur))
              PS{palts, wrap_group(U32.is_zero(cap), cap, body) <> pcur, st, groups, pcap}
    case PErr{msg}:
      PErr{msg}

def finish(ps: PS) -> RxRes:
  match ps:
    case PS{alts, cur, stack, groups, cap}:
      Bool.pick(RxRes, List.is_empty(&2, Fr, stack), RxOk{alts_tree(alts, seq(cur)), groups}, RxErr{"unterminated group"})
    case PErr{msg}:
      RxErr{msg}

def ps_err(ps: PS) -> Bool:
  match ps:
    case PS{alts, cur, stack, groups, cap}:
      False{}
    case PErr{msg}:
      True{}

# One turn of the parse: the pattern left and the parse so far, or the end.

def class_turn(cs: CS, +neg: Bool, +ps: PS) -> PK:
  match cs:
    case CS{items, rest, ok}:
      Bool.pick(PK, ok, PK{rest, push_atom(ps, XClass{neg, items})}, PFin{RxErr{"unterminated character class"}})

def Q_used(q: Q) -> Nat:
  match q:
    case Q{min, max, used}:
      used

# What the character starts: 0 a literal, 1 [, 2 (?:, 3 (? other, 4 (,
# 5 ), 6 |, 7 *, 8 +, 9 ?, 10 {n,m}, 11 ^, 12 $, 13 ., 14 a backreference,
# 15 another escape, 16 (?=, 17 (?!, 18 (?<=, 19 (?<!, 20 (?<name>.
def turn_code(+k: U32, +t: String) -> Nat:
  Bool.pick(Nat, U32.is_eq(k, 91), 1n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?:"), 2n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?="), 16n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?!"), 17n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?<="), 18n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?<!"), 19n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?<"), 20n,
  Bool.pick(Nat, U32.is_eq(k, 40) && String.starts_with(t, "?"), 3n,
  Bool.pick(Nat, U32.is_eq(k, 40), 4n,
  Bool.pick(Nat, U32.is_eq(k, 41), 5n,
  Bool.pick(Nat, U32.is_eq(k, 124), 6n,
  Bool.pick(Nat, U32.is_eq(k, 42), 7n,
  Bool.pick(Nat, U32.is_eq(k, 43), 8n,
  Bool.pick(Nat, U32.is_eq(k, 63), 9n,
  Bool.pick(Nat, U32.is_eq(k, 123) && Bool.not(U32.is_zero(U32.from_nat(Q_used(quant_of(t))))), 10n,
  Bool.pick(Nat, U32.is_eq(k, 94), 11n,
  Bool.pick(Nat, U32.is_eq(k, 36), 12n,
  Bool.pick(Nat, U32.is_eq(k, 46), 13n,
  Bool.pick(Nat, U32.is_eq(k, 92) && ((is_digit(code0(t)) && Bool.not(U32.is_eq(code0(t), 48))) || String.starts_with(t, "k<")), 14n,
  Bool.pick(Nat, U32.is_eq(k, 92), 15n, 0n))))))))))))))))))))

def lazy_rest(+t: String) -> String:
  Bool.pick(String, String.starts_with(t, "?"), String.drop(t, 1n), t)

def Q_min(q: Q) -> U32:
  match q:
    case Q{min, max, used}:
      min

def Q_max(q: Q) -> U32:
  match q:
    case Q{min, max, used}:
      max

def esc_atom(e: Esc) -> Rx:
  match e:
    case Esc{+short, +assert, +c, used}:
      Bool.pick(Rx, Bool.not(U32.is_zero(short)), XClass{False{}, [CShort{short}]}, Bool.pick(Rx, Bool.not(U32.is_zero(assert)), XAssert{assert}, XChar{c}))

# the decimal digits `s` starts with: how many, and their value
def dec_len(s: String, +n: Nat) -> Nat:
  match s:
    case SNil{}:
      n
    case SCon{c, t}:
      Bool.pick(Nat, is_digit(Char.to_u32(c)), dec_len(t, Nat.add(n, 1n)), n)

def dec_val(k: Nat, s: String, +acc: U32) -> U32:
  match k:
    case 0n:
      acc
    case 1n+r:
      match s:
        case SNil{}:
          acc
        case SCon{+c, t}:
          dec_val(r, t, ((acc * 10 : U32) + (Char.to_u32(c) - 48 : U32) : U32))

def back_turn(named: Bool, +t: String, +ps: PS) -> PK:
  match named:
    case True{}:
      PFin{RxErr{"not supported yet: \\k<name> backreferences"}}
    case False{}:
      +k = dec_len(t, 0n)
      PK{String.drop(t, k), push_atom(ps, XBack{dec_val(k, t, 0)})}

def turn_go(code: Nat, +k: U32, +t: String, +ps: PS, +dotall: Bool) -> PK:
  match code:
    case 0n:
      PK{t, push_atom(ps, XChar{k})}
    case 1n:
      class_turn(class_go(4096n, Bool.pick(String, String.starts_with(t, "^"), String.drop(t, 1n), t), Nil{}), String.starts_with(t, "^"), ps)
    case 2n:
      PK{String.drop(t, 2n), open_group(ps, False{})}
    case 3n:
      PFin{RxErr{"not supported yet: (? ... ) groups other than (?:"}}
    case 4n:
      PK{t, open_group(ps, True{})}
    case 5n:
      PK{t, close_group(ps)}
    case 6n:
      PK{t, bar(ps)}
    case 7n:
      PK{lazy_rest(t), repeat_last(ps, 0, unset(), Bool.not(String.starts_with(t, "?")))}
    case 8n:
      PK{lazy_rest(t), repeat_last(ps, 1, unset(), Bool.not(String.starts_with(t, "?")))}
    case 9n:
      PK{lazy_rest(t), repeat_last(ps, 0, 1, Bool.not(String.starts_with(t, "?")))}
    case 10n:
      +q = quant_of(t)
      +after = String.drop(t, Q_used(q))
      PK{lazy_rest(after), repeat_last(ps, Q_min(q), Q_max(q), Bool.not(String.starts_with(after, "?")))}
    case 11n:
      PK{t, push_atom(ps, XAssert{10})}
    case 12n:
      PK{t, push_atom(ps, XAssert{11})}
    case 13n:
      PK{t, push_atom(ps, Bool.pick(Rx, dotall, XClass{True{}, Nil{}}, XAny{}))}
    case 14n:
      back_turn(String.starts_with(t, "k<"), t, ps)
    case 15n:
      +e = esc_of(t)
      PK{String.drop(t, esc_used(e)), push_atom(ps, esc_atom(e))}
    case 16n:
      PK{String.drop(t, 2n), open_look(ps, 1)}
    case 17n:
      PK{String.drop(t, 2n), open_look(ps, 2)}
    case 18n:
      PK{String.drop(t, 3n), open_look(ps, 3)}
    case 19n:
      PK{String.drop(t, 3n), open_look(ps, 4)}
    case 20n+r:
      named_open(upto_gt(t, 0n), t, ps)

def next_turn(s: String, +ps: PS, +dotall: Bool) -> PK:
  match s:
    case SNil{}:
      PFin{finish(ps)}
    case SCon{+c, +t}:
      Bool.pick(PK, ps_err(ps), PFin{finish(ps)}, turn_go(turn_code(Char.to_u32(c), t), Char.to_u32(c), t, ps, dotall))

def parse_go(fuel: Nat, pk: PK, +dotall: Bool) -> RxRes:
  match fuel:
    case 0n:
      RxErr{"pattern too long"}
    case 1n+f:
      match pk:
        case PK{s, ps}:
          parse_go(f, next_turn(s, ps, dotall), dotall)
        case PFin{r}:
          r

# The highest group a backreference names (0: none); unset when one is
# inside a lookbehind.
def back_max(r: Rx, +behind: Bool) -> U32:
  match r:
    case XEmpty{}:
      0
    case XChar{c}:
      0
    case XAny{}:
      0
    case XClass{neg, items}:
      0
    case XAssert{kind}:
      0
    case XSeq{a, b}:
      +ma = back_max(a, behind)
      +mb = back_max(b, behind)
      Bool.pick(U32, U32.is_eq(ma, unset()) || U32.is_eq(mb, unset()), unset(), U32.max(ma, mb))
    case XAlt{a, b}:
      +ma = back_max(a, behind)
      +mb = back_max(b, behind)
      Bool.pick(U32, U32.is_eq(ma, unset()) || U32.is_eq(mb, unset()), unset(), U32.max(ma, mb))
    case XGroup{idx, r2}:
      back_max(r2, behind)
    case XRep{r2, min, max, greedy}:
      back_max(r2, behind)
    case XLook{+kind, r2}:
      back_max(r2, behind || (kind > 2 : U32))
    case XBack{+n}:
      Bool.pick(U32, behind, unset(), n)
    case XIter{r2}:
      back_max(r2, behind)
    case XOpt{a, b, greedy}:
      +ma = back_max(a, behind)
      +mb = back_max(b, behind)
      Bool.pick(U32, U32.is_eq(ma, unset()) || U32.is_eq(mb, unset()), unset(), U32.max(ma, mb))

def back_checked(+m: U32, r: RxRes) -> RxRes:
  match r:
    case RxErr{msg}:
      RxErr{msg}
    case RxOk{+r2, +groups}:
      Bool.pick(RxRes, U32.is_eq(m, unset()), RxErr{"not supported yet: a backreference inside a lookbehind"},
        Bool.pick(RxRes, (m > groups : U32), RxErr{"not supported yet: legacy octal escapes"}, RxOk{r2, groups}))

def rx_back_max(r: RxRes) -> U32:
  match r:
    case RxErr{msg}:
      0
    case RxOk{r2, groups}:
      back_max(r2, False{})

def parse(+src: String, +dotall: Bool) -> RxRes:
  +r = parse_go(Nat.add(String.length(src), 2n), PK{src, PS{Nil{}, Nil{}, Nil{}, 0, 0}}, dotall)
  back_checked(rx_back_max(r), r)

def code_cat(a: Code, b: Code) -> Code:
  match a:
    case Code{ai, an}:
      match b:
        case Code{bi, bn}:
          Code{List.append(&2, I, ai, bi), bn}

def code_next(c: Code) -> U32:
  match c:
    case Code{ins, next}:
      next

def code_ins(c: Code) -> List<&2, I>:
  match c:
    case Code{ins, next}:
      ins

# The program for r starting at pc. A simple repetition (min 0, max 1 or
# unbounded) is a split loop; anything else is first expanded.
# The program for r starting at pc (a repetition is ? or *: counted ones
# were expanded by the parser).
# The fewest and most characters a pattern can take (unset: no bound).
def len_lo(r: Rx) -> U32:
  match r:
    case XEmpty{}:
      0
    case XChar{c}:
      1
    case XAny{}:
      1
    case XClass{neg, items}:
      1
    case XAssert{kind}:
      0
    case XSeq{a, b}:
      +la = len_lo(a)
      +lb = len_lo(b)
      (la + lb : U32)
    case XAlt{a, b}:
      U32.min(len_lo(a), len_lo(b))
    case XGroup{idx, r2}:
      len_lo(r2)
    case XRep{r2, min, max, greedy}:
      0
    case XLook{kind, r2}:
      0
    case XBack{n}:
      0
    case XIter{r2}:
      len_lo(r2)
    case XOpt{a, b, greedy}:
      0

def hi_add(+a: U32, +b: U32) -> U32:
  Bool.pick(U32, U32.is_eq(a, unset()) || U32.is_eq(b, unset()), unset(), (a + b : U32))

def hi_max(+a: U32, +b: U32) -> U32:
  Bool.pick(U32, U32.is_eq(a, unset()) || U32.is_eq(b, unset()), unset(), U32.max(a, b))

def len_hi(r: Rx) -> U32:
  match r:
    case XEmpty{}:
      0
    case XChar{c}:
      1
    case XAny{}:
      1
    case XClass{neg, items}:
      1
    case XAssert{kind}:
      0
    case XSeq{a, b}:
      hi_add(len_hi(a), len_hi(b))
    case XAlt{a, b}:
      hi_max(len_hi(a), len_hi(b))
    case XGroup{idx, r2}:
      len_hi(r2)
    case XRep{r2, min, max, greedy}:
      +inner = len_hi(r2)
      Bool.pick(U32, U32.is_eq(max, unset()) && Bool.not(U32.is_zero(inner)), unset(), inner)
    case XLook{kind, r2}:
      0
    case XBack{n}:
      unset()
    case XIter{r2}:
      len_hi(r2)
    case XOpt{a, b, greedy}:
      hi_add(len_hi(a), len_hi(b))

# The capture groups inside r: the lowest index (unset: none) and the
# highest (0: none); a quantified atom's groups are lo..hi, in order.
def grp_lo(r: Rx) -> U32:
  match r:
    case XEmpty{}:
      unset()
    case XChar{c}:
      unset()
    case XAny{}:
      unset()
    case XClass{neg, items}:
      unset()
    case XAssert{kind}:
      unset()
    case XSeq{a, b}:
      U32.min(grp_lo(a), grp_lo(b))
    case XAlt{a, b}:
      U32.min(grp_lo(a), grp_lo(b))
    case XGroup{+idx, r2}:
      U32.min(idx, grp_lo(r2))
    case XRep{r2, min, max, greedy}:
      grp_lo(r2)
    case XLook{kind, r2}:
      grp_lo(r2)
    case XBack{n}:
      unset()
    case XIter{r2}:
      grp_lo(r2)
    case XOpt{a, b, greedy}:
      U32.min(grp_lo(a), grp_lo(b))

def grp_hi(r: Rx) -> U32:
  match r:
    case XEmpty{}:
      0
    case XChar{c}:
      0
    case XAny{}:
      0
    case XClass{neg, items}:
      0
    case XAssert{kind}:
      0
    case XSeq{a, b}:
      U32.max(grp_hi(a), grp_hi(b))
    case XAlt{a, b}:
      U32.max(grp_hi(a), grp_hi(b))
    case XGroup{+idx, r2}:
      U32.max(idx, grp_hi(r2))
    case XRep{r2, min, max, greedy}:
      grp_hi(r2)
    case XLook{kind, r2}:
      grp_hi(r2)
    case XBack{n}:
      0
    case XIter{r2}:
      grp_hi(r2)
    case XOpt{a, b, greedy}:
      U32.max(grp_hi(a), grp_hi(b))

# A class's property escapes become their member tests (built once per
# program, looked up in O(log ranges) per character).
def ci_resolve(big: Bool, +kind: U32) -> CI:
  match big:
    case False{}:
      CShort{kind}
    case True{}:
      +code = (kind - 1000 : U32)
      +k = (code / 4 : U32)
      +ib = U32.and(code, 2)
      +nb = U32.and(code, 1)
      CProp{Up.prop_of(U32.to_nat(k), Bool.not(U32.is_zero(nb)), Bool.not(U32.is_zero(ib)))}

def ci_fix(x: CI) -> CI:
  match x:
    case CRange{lo, hi}:
      CRange{lo, hi}
    case CShort{+kind}:
      ci_resolve((kind >= 1000 : U32), kind)
    case CProp{p}:
      CProp{p}

def items_fix(xs: List<&2, CI>) -> List<&2, CI>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{x, t}:
      ci_fix(x) <> items_fix(t)

# An iteration's head: its groups cleared (when it has any), then its start
# position marked in register d (when it can match empty: only then can it
# end where it began); its tail checks that mark.
def iter_pre(+clr: Bool, +lo: U32, +hi: U32, +emp: Bool, +d: U32) -> List<&2, I>:
  List.append(&2, I, Bool.pick(List<&2, I>, clr, [IClear{lo, hi}], Nil{}), Bool.pick(List<&2, I>, emp, [IMark{d}], Nil{}))

def iter_post(+emp: Bool, +d: U32) -> List<&2, I>:
  Bool.pick(List<&2, I>, emp, [ICheck{d}], Nil{})

# The program for r starting at pc; d is the first mark register free (an
# optional iteration that can match empty keeps its start in d, and the
# loops inside it use d + 1 and up; loops one after another share one).
def compile(r: Rx, +pc: U32, +d: U32) -> Code:
  match r:
    case XEmpty{}:
      Code{Nil{}, pc}
    case XChar{c}:
      Code{[IChar{c}], (pc + 1 : U32)}
    case XAny{}:
      Code{[IAny{}], (pc + 1 : U32)}
    case XClass{neg, items}:
      Code{[IClass{neg, items_fix(items)}], (pc + 1 : U32)}
    case XAssert{kind}:
      Code{[IAssert{kind}], (pc + 1 : U32)}
    case XSeq{a, b}:
      +ca = compile(a, pc, d)
      code_cat(ca, compile(b, code_next(ca), d))
    case XAlt{a, b}:
      +ca = compile(a, (pc + 1 : U32), d)
      +cb = compile(b, (code_next(ca) + 1 : U32), d)
      Code{List.concat(&2, I, [[ISplit{(pc + 1 : U32), (code_next(ca) + 1 : U32)}], code_ins(ca), [IJmp{code_next(cb)}], code_ins(cb)]), code_next(cb)}
    case XGroup{+idx, r2}:
      +cr = compile(r2, (pc + 1 : U32), d)
      Code{List.concat(&2, I, [[ISave{(idx * 2 : U32)}], code_ins(cr), [ISave{((idx * 2 : U32) + 1 : U32)}]]), (code_next(cr) + 1 : U32)}
    case XRep{+r2, min, +max, +greedy}:
      # split, [clear], [mark], body, [check], jump back (a * only)
      +lo = grp_lo(r2)
      +clr = Bool.not(U32.is_eq(lo, unset()))
      +emp = U32.is_zero(len_lo(r2))
      +m = Bool.pick(U32, emp, 1, 0)
      +head = (Bool.pick(U32, clr, 1, 0) + m : U32)
      +body = compile(r2, ((pc + 1 : U32) + head : U32), (d + m : U32))
      +loop = U32.is_eq(max, unset())
      +e = code_next(body)
      +after = ((e + m : U32) + Bool.pick(U32, loop, 1, 0) : U32)
      +split = Bool.pick(I, greedy, ISplit{(pc + 1 : U32), after}, ISplit{after, (pc + 1 : U32)})
      Code{List.concat(&2, I, [[split], iter_pre(clr, lo, grp_hi(r2), emp, d), code_ins(body), iter_post(emp, d), Bool.pick(List<&2, I>, loop, [IJmp{pc}], Nil{})]), after}
    case XLook{+kind, +r2}:
      +body = compile(r2, (pc + 1 : U32), d)
      +endb = code_next(body)
      Code{List.concat(&2, I, [[ILook{(endb + 1 : U32), (kind > 2 : U32), len_lo(r2), len_hi(r2)}], code_ins(body),
        [ILookEnd{kind, (endb + 2 : U32), (endb + 1 : U32)}, ILookFail{kind, (endb + 2 : U32)}]]), (endb + 2 : U32)}
    case XBack{n}:
      Code{[IBack{n}], (pc + 1 : U32)}
    case XIter{+r2}:
      # [clear], body
      +lo = grp_lo(r2)
      +clr = Bool.not(U32.is_eq(lo, unset()))
      +body = compile(r2, (pc + Bool.pick(U32, clr, 1, 0) : U32), d)
      Code{List.append(&2, I, iter_pre(clr, lo, grp_hi(r2), False{}, d), code_ins(body)), code_next(body)}
    case XOpt{+r2, rest, +greedy}:
      # split, [clear], [mark], body, [check], the copies after it
      +lo = grp_lo(r2)
      +clr = Bool.not(U32.is_eq(lo, unset()))
      +emp = U32.is_zero(len_lo(r2))
      +m = Bool.pick(U32, emp, 1, 0)
      +head = (Bool.pick(U32, clr, 1, 0) + m : U32)
      +body = compile(r2, ((pc + 1 : U32) + head : U32), (d + m : U32))
      +e = code_next(body)
      +tail = compile(rest, (e + m : U32), d)
      +after = code_next(tail)
      +split = Bool.pick(I, greedy, ISplit{(pc + 1 : U32), after}, ISplit{after, (pc + 1 : U32)})
      Code{List.concat(&2, I, [[split], iter_pre(clr, lo, grp_hi(r2), emp, d), code_ins(body), iter_post(emp, d), code_ins(tail)]), after}


# ---- the program by pc --------------------------------------------------------------------------

def bit(+k: U32, +d: U32) -> Bool:
  U32.is_eq(U32.and(U32.shrn(k, U32.to_nat(d)), 1), 1)

def pt_pair(lvl: Nat, +j: U32, +old: I, +k: U32, +v: I, +d: U32, same: Bool) -> PT:
  match lvl:
    case 0n:
      PLeaf{k, v}
    case 1n+l:
      match same:
        case True{}:
          +child = pt_pair(l, j, old, k, v, (d + 1 : U32), Bool.pick(Bool, bit(j, (d + 1 : U32)), bit(k, (d + 1 : U32)), Bool.not(bit(k, (d + 1 : U32)))))
          Bool.pick(PT, bit(k, d), PNode{PTip{}, child}, PNode{child, PTip{}})
        case False{}:
          Bool.pick(PT, bit(k, d), PNode{PLeaf{j, old}, PLeaf{k, v}}, PNode{PLeaf{k, v}, PLeaf{j, old}})

def pt_put(lvl: Nat, t: PT, +k: U32, +v: I, +d: U32, b: Bool) -> PT:
  match lvl:
    case 0n:
      PLeaf{k, v}
    case 1n+l:
      match t:
        case PTip{}:
          PLeaf{k, v}
        case PLeaf{+j, +old}:
          Bool.pick(PT, U32.is_eq(j, k), PLeaf{k, v}, pt_pair(l, j, old, k, v, d, Bool.pick(Bool, bit(j, d), bit(k, d), Bool.not(bit(k, d)))))
        case PNode{lo, hi}:
          match b:
            case True{}:
              PNode{lo, pt_put(l, hi, k, v, (d + 1 : U32), bit(k, (d + 1 : U32)))}
            case False{}:
              PNode{pt_put(l, lo, k, v, (d + 1 : U32), bit(k, (d + 1 : U32))), hi}

def pt_get(lvl: Nat, t: PT, +k: U32, +d: U32, b: Bool) -> I:
  match lvl:
    case 0n:
      IMatch{}
    case 1n+l:
      match t:
        case PTip{}:
          IMatch{}
        case PLeaf{j, v}:
          Bool.pick(I, U32.is_eq(j, k), v, IMatch{})
        case PNode{lo, hi}:
          match b:
            case True{}:
              pt_get(l, hi, k, (d + 1 : U32), bit(k, (d + 1 : U32)))
            case False{}:
              pt_get(l, lo, k, (d + 1 : U32), bit(k, (d + 1 : U32)))

def pt_of(xs: List<&2, I>, +k: U32, +t: PT) -> PT:
  match xs:
    case Nil{}:
      t
    case Con{x, rest}:
      pt_of(rest, (k + 1 : U32), pt_put(40n, t, k, x, 0, bit(k, 0)))

def at(+t: PT, +pc: U32) -> I:
  pt_get(40n, t, pc, 0, bit(pc, 0))

# ---- matching -------------------------------------------------------------------------------------

# Under i, a code point's canonical case: ASCII's lowercase, beyond it the
# simple uppercase V8 maps (ucase.bend: Greek, Cyrillic, Latin Extended, ...;
# it was ASCII and Latin-1 alone, /σ/i missed Σ). The other case is a
# range's second chance ([а-я] under i takes Ж).
def fold_k(ascii: Bool, +c: U32) -> U32:
  match ascii:
    case True{}:
      Bool.pick(U32, (c >= 65 : U32) && (c <= 90 : U32), (c + 32 : U32), c)
    case False{}:
      Uc.canon_wide(c)

def other_k(ascii: Bool, +c: U32) -> U32:
  match ascii:
    case True{}:
      Bool.pick(U32, (c >= 97 : U32) && (c <= 122 : U32), (c - 32 : U32), c)
    case False{}:
      Uc.lower_wide(c)

def fold(+c: U32) -> U32:
  fold_k((c < 128 : U32), c)

# x and y equal under i (the match keeps the lookup out of a regex without i)
def ieq(icase: Bool, +x: U32, +y: U32) -> Bool:
  match icase:
    case False{}:
      False{}
    case True{}:
      U32.is_eq(fold(x), fold(y))

def is_word(+c: U32) -> Bool:
  ((c >= 48 : U32) && (c <= 57 : U32)) || ((c >= 65 : U32) && (c <= 90 : U32)) || ((c >= 97 : U32) && (c <= 122 : U32)) || U32.is_eq(c, 95)

def is_space(+c: U32) -> Bool:
  U32.is_eq(c, 32) || ((c >= 9 : U32) && (c <= 13 : U32)) || U32.is_eq(c, 160) || U32.is_eq(c, 5760) || ((c >= 8192 : U32) && (c <= 8202 : U32)) ||
    U32.is_eq(c, 8232) || U32.is_eq(c, 8233) || U32.is_eq(c, 8239) || U32.is_eq(c, 8287) || U32.is_eq(c, 12288) || U32.is_eq(c, 65279)

# JS's trim (String.prototype.trim, ToNumber's blanks): the white space and
# line terminators \s matches, at either end; ASCII alone left U+00A0 (a
# page's &nbsp;), U+FEFF and U+2003 in. js_drop_ws: past the leading ones
# (h, whether s's head is one, so the walk stops at the first that is not).
def js_lead(s: String) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{+c, t}:
      is_space(Char.to_u32(c))

def js_drop_ws(s: String, h: Bool) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{+c, +t}:
      match h:
        case False{}:
          SCon{c, t}
        case True{}:
          js_drop_ws(t, js_lead(t))

def js_trim_start(+s: String) -> String:
  js_drop_ws(s, js_lead(s))

def js_trim_end(+s: String) -> String:
  +r = String.reverse(s)
  String.reverse(js_drop_ws(r, js_lead(r)))

def js_trim(+s: String) -> String:
  js_trim_end(js_trim_start(s))

def short_has(+kind: U32, +c: U32) -> Bool:
  Bool.pick(Bool, U32.is_eq(kind, 1), is_digit(c), Bool.pick(Bool, U32.is_eq(kind, 2), is_word(c), Bool.pick(Bool, U32.is_eq(kind, 3), is_space(c),
    Bool.pick(Bool, U32.is_eq(kind, 4), Bool.not(is_digit(c)), Bool.pick(Bool, U32.is_eq(kind, 5), Bool.not(is_word(c)), Bool.not(is_space(c)))))))

# Under i, c is in lo..hi when its canonical case or its other one is
# (comparing folded bounds took Ā into [à-ÿ] once the fold left Latin-1)
def case_in(icase: Bool, +c: U32, +lo: U32, +hi: U32) -> Bool:
  match icase:
    case False{}:
      False{}
    case True{}:
      +a = (c < 128 : U32)
      +f = fold_k(a, c)
      +o = other_k(a, c)
      ((f >= lo : U32) && (f <= hi : U32)) || ((o >= lo : U32) && (o <= hi : U32))

def in_items(xs: List<&2, CI>, +c: U32, +icase: Bool) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{x, t}:
      match x:
        case CRange{+lo, +hi}:
          ((c >= lo : U32) && (c <= hi : U32)) || case_in(icase, c, lo, hi) || in_items(t, c, icase)
        case CShort{+kind}:
          short_has(kind, c) || in_items(t, c, icase)
        case CProp{p}:
          Up.member(p, c) || in_items(t, c, icase)

def blanks(k: Nat) -> List<&2, U32>:
  match k:
    case 0n:
      Nil{}
    case 1n+r:
      unset() <> blanks(r)

# xs with element n set to v (unset elements added when xs is shorter).
def set_at(xs: List<&2, U32>, n: Nat, +v: U32) -> List<&2, U32>:
  match xs:
    case Nil{}:
      List.append(&2, U32, blanks(n), [v])
    case Con{+x, t}:
      match n:
        case 0n:
          v <> t
        case 1n+r:
          x <> set_at(t, r, v)

def head_code(s: String) -> U32:
  code0(s)

def is_nl(+c: U32) -> Bool:
  U32.is_eq(c, 10) || U32.is_eq(c, 13) || U32.is_eq(c, 8232) || U32.is_eq(c, 8233)

def bool_eq(+a: Bool, +b: Bool) -> Bool:
  Bool.pick(Bool, a, b, Bool.not(b))

def assert_ok(+kind: U32, +prev: U32, +rest: String, +pos: U32, +multi: Bool) -> Bool:
  +next = head_code(rest)
  +atend = String.is_empty(rest)
  Bool.pick(Bool, U32.is_eq(kind, 10), U32.is_zero(pos) || (multi && is_nl(prev)),
    Bool.pick(Bool, U32.is_eq(kind, 11), atend || (multi && is_nl(next)),
      Bool.pick(Bool, U32.is_eq(kind, 12), Bool.not(bool_eq(Bool.not(U32.is_zero(pos)) && is_word(prev), Bool.not(atend) && is_word(next))),
        bool_eq(Bool.not(U32.is_zero(pos)) && is_word(prev), Bool.not(atend) && is_word(next)))))

# One step of the current thread: advance it, fail it (the stack's next
# thread runs), fork it (the other branch waits on the stack), or match.

def fail_to(stack: List<&2, Thread>) -> St:
  match stack:
    case Nil{}:
      TDone{NoMatch{}}
    case Con{t, rest}:
      TRun{t, rest}

def advance(+t: Thread, +pc: U32) -> Thread:
  match t:
    case Thread{p, pos, prev, rest, saves, marks}:
      Thread{pc, pos, prev, rest, saves, marks}

def consume(ok: Bool, t: Thread, +stack: List<&2, Thread>) -> St:
  match ok:
    case False{}:
      fail_to(stack)
    case True{}:
      match t:
        case Thread{pc, +pos, prev, +rest, saves, marks}:
          TRun{Thread{(pc + 1 : U32), (pos + 1 : U32), head_code(rest), String.drop(rest, 1n), saves, marks}, stack}

def t_rest(t: Thread) -> String:
  match t:
    case Thread{pc, pos, prev, rest, saves, marks}:
      rest

def t_pos(t: Thread) -> U32:
  match t:
    case Thread{pc, pos, prev, rest, saves, marks}:
      pos

def t_prev(t: Thread) -> U32:
  match t:
    case Thread{pc, pos, prev, rest, saves, marks}:
      prev

def goto(t: Thread, +pc: U32) -> Thread:
  match t:
    case Thread{p, pos, prev, rest, saves, marks}:
      Thread{pc, pos, prev, rest, saves, marks}

def saved(t: Thread, +n: U32) -> Thread:
  match t:
    case Thread{+pc, +pos, prev, rest, saves, marks}:
      Thread{(pc + 1 : U32), pos, prev, rest, set_at(saves, U32.to_nat(n), pos), marks}

def t_saves(t: Thread) -> List<&2, U32>:
  match t:
    case Thread{pc, pos, prev, rest, saves, marks}:
      saves

def t_marks(t: Thread) -> List<&2, U32>:
  match t:
    case Thread{pc, pos, prev, rest, saves, marks}:
      marks

def t_pc(t: Thread) -> U32:
  match t:
    case Thread{pc, pos, prev, rest, saves, marks}:
      pc

# xs with elements lo..hi unset (`past`: i is beyond hi, the rest is kept)
def clear_go(xs: List<&2, U32>, past: Bool, +i: U32, +lo: U32, +hi: U32) -> List<&2, U32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+x, +t}:
      match past:
        case True{}:
          x <> t
        case False{}:
          +j = (i + 1 : U32)
          Bool.pick(U32, (i < lo : U32), x, unset()) <> clear_go(t, (j > hi : U32), j, lo, hi)

# an iteration's start: groups lo..hi cleared (their start and end slots)
def cleared(t: Thread, +lo: U32, +hi: U32) -> Thread:
  match t:
    case Thread{+pc, pos, prev, rest, saves, marks}:
      +a = (lo * 2 : U32)
      +b = ((hi * 2 : U32) + 1 : U32)
      Thread{(pc + 1 : U32), pos, prev, rest, clear_go(saves, False{}, 0, a, b), marks}

# an optional iteration's start, kept in mark k
def marked(t: Thread, +k: U32) -> Thread:
  match t:
    case Thread{+pc, +pos, prev, rest, saves, marks}:
      Thread{(pc + 1 : U32), pos, prev, rest, saves, set_at(marks, U32.to_nat(k), pos)}

# an optional iteration that ends where it began fails (RepeatMatcher's
# step 2.b); one that moved goes on
def checked(same: Bool, +t: Thread, +stack: List<&2, Thread>) -> St:
  match same:
    case True{}:
      fail_to(stack)
    case False{}:
      +pc = t_pc(t)
      TRun{goto(t, (pc + 1 : U32)), stack}

# ---- lookaround ------------------------------------------------------------------------------
def prev_at(k: Nat, +input: String) -> U32:
  match k:
    case 0n:
      0
    case 1n+r:
      head_code(String.drop(input, r))

# a lookbehind's starts, k up from `k`, pushed so the nearest runs first
def look_starts(n: Nat, +k: U32, +pc: U32, +saves: List<&2, U32>, +marks: List<&2, U32>, +input: String, +acc: List<&2, Thread>) -> List<&2, Thread>:
  match n:
    case 0n:
      acc
    case 1n+r:
      look_starts(r, (k + 1 : U32), pc, saves, marks, input, Thread{pc, k, prev_at(U32.to_nat(k), input), String.drop(input, U32.to_nat(k)), saves, marks} <> acc)

def look_start(behind: Bool, +fail: U32, +lo: U32, +hi: U32, +t: Thread, +stack: List<&2, Thread>, +input: String) -> St:
  match behind:
    case False{}:
      +pc = t_pc(t)
      TRun{goto(t, (pc + 1 : U32)), goto(t, fail) <> stack}
    case True{}:
      +pos = t_pos(t)
      +pc = t_pc(t)
      +from = Bool.pick(U32, U32.is_eq(hi, unset()) || (hi > pos : U32), 0, (pos - hi : U32))
      +n = Bool.pick(U32, (lo > pos : U32) || (from > (pos - lo : U32) : U32), 0, (((pos - lo : U32) - from : U32) + 1 : U32))
      fail_to(look_starts(U32.to_nat(n), from, (pc + 1 : U32), t_saves(t), t_marks(t), input, goto(t, fail) <> stack))

def find_bar(xs: List<&2, Thread>, +fail: U32) -> Thread:
  match xs:
    case Nil{}:
      Thread{0, 0, 0, "", Nil{}, Nil{}}
    case Con{+x, r}:
      Bool.pick(Thread, U32.is_eq(t_pc(x), fail), x, find_bar(r, fail))

def drop_bar(xs: List<&2, Thread>, +fail: U32) -> List<&2, Thread>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+x, +r}:
      Bool.pick(List<&2, Thread>, U32.is_eq(t_pc(x), fail), r, drop_bar(r, fail))

def look_end(+kind: U32, +end: U32, +fail: U32, +t: Thread, +stack: List<&2, Thread>) -> St:
  +b = find_bar(stack, fail)
  +below = drop_bar(stack, fail)
  Bool.pick(St, (kind > 2 : U32) && Bool.not(U32.is_eq(t_pos(t), t_pos(b))), fail_to(stack),
    Bool.pick(St, U32.is_eq(kind, 2) || U32.is_eq(kind, 4), fail_to(below), TRun{Thread{end, t_pos(b), t_prev(b), t_rest(b), t_saves(t), t_marks(b)}, below}))

def nth_u(xs: List<&2, U32>, n: Nat) -> U32:
  match xs:
    case Nil{}:
      unset()
    case Con{+x, t}:
      match n:
        case 0n:
          x
        case 1n+r:
          nth_u(t, r)

# `a` is a prefix of `b` (letters folded with i)
def prefix_eq(a: String, b: String, +icase: Bool) -> Bool:
  match a:
    case SNil{}:
      True{}
    case SCon{+c, t}:
      match b:
        case SNil{}:
          False{}
        case SCon{+d, u}:
          +x = Char.to_u32(c)
          +y = Char.to_u32(d)
          (U32.is_eq(x, y) || ieq(icase, x, y)) && prefix_eq(t, u, icase)

# group n's text [s, e) matched again at the thread (`some`: it has one)
def back_on(+len: Nat, +cap: String, +e: U32, t: Thread, +stack: List<&2, Thread>, +icase: Bool, +input: String) -> St:
  match t:
    case Thread{+pc, +pos, prev, +rest, saves, marks}:
      Bool.pick(St, prefix_eq(cap, rest, icase),
        TRun{Thread{(pc + 1 : U32), (U32.from_nat(len) + pos : U32), head_code(String.drop(input, U32.to_nat((e - 1 : U32)))), String.drop(rest, len), saves, marks}, stack},
        fail_to(stack))

def back_run(some: Bool, +s: U32, +e: U32, +t: Thread, +stack: List<&2, Thread>, +icase: Bool, +input: String) -> St:
  match some:
    case False{}:
      +pc = t_pc(t)
      TRun{goto(t, (pc + 1 : U32)), stack}
    case True{}:
      +len = U32.to_nat((e - s : U32))
      back_on(len, String.take(String.drop(input, U32.to_nat(s)), len), e, t, stack, icase, input)

def back_step(+n: U32, +t: Thread, +stack: List<&2, Thread>, +icase: Bool, +input: String) -> St:
  +s = nth_u(t_saves(t), U32.to_nat((n * 2 : U32)))
  +e = nth_u(t_saves(t), U32.to_nat(((n * 2 : U32) + 1 : U32)))
  back_run(Bool.not(U32.is_eq(s, unset()) || U32.is_eq(e, unset())) && (e > s : U32), s, e, t, stack, icase, input)

def step(ins: I, +t: Thread, +stack: List<&2, Thread>, +icase: Bool, +multi: Bool, +start: U32, +input: String) -> St:
  match ins:
    case IChar{+x}:
      +c = head_code(t_rest(t))
      consume(Bool.not(String.is_empty(t_rest(t))) && (U32.is_eq(c, x) || ieq(icase, c, x)), t, stack)
    case IAny{}:
      consume(Bool.not(String.is_empty(t_rest(t))) && Bool.not(is_nl(head_code(t_rest(t)))), t, stack)
    case IClass{+neg, items}:
      consume(Bool.not(String.is_empty(t_rest(t))) && bool_eq(in_items(items, head_code(t_rest(t)), icase), Bool.not(neg)), t, stack)
    case ISplit{a, b}:
      TRun{goto(t, a), goto(t, b) <> stack}
    case IJmp{a}:
      TRun{goto(t, a), stack}
    case ISave{n}:
      TRun{saved(t, n), stack}
    case IAssert{kind}:
      Bool.pick(St, assert_ok(kind, t_prev(t), t_rest(t), t_pos(t), multi), TRun{goto(t, (t_pc(t) + 1 : U32)), stack}, fail_to(stack))
    case IMatch{}:
      TDone{Matched{start, t_pos(t), t_saves(t)}}
    case ILook{fail, behind, lo, hi}:
      look_start(behind, fail, lo, hi, t, stack, input)
    case ILookEnd{kind, end, fail}:
      look_end(kind, end, fail, t, stack)
    case ILookFail{+kind, end}:
      Bool.pick(St, U32.is_eq(kind, 2) || U32.is_eq(kind, 4), TRun{goto(t, end), stack}, fail_to(stack))
    case IBack{n}:
      back_step(n, t, stack, icase, input)
    case IClear{+lo, +hi}:
      TRun{cleared(t, lo, hi), stack}
    case IMark{+k}:
      TRun{marked(t, k), stack}
    case ICheck{+k}:
      checked(U32.is_eq(nth_u(t_marks(t), U32.to_nat(k)), t_pos(t)), t, stack)

def run_go(fuel: Nat, st: St, +prog: PT, +icase: Bool, +multi: Bool, +start: U32, +input: String) -> Match:
  match fuel:
    case 0n:
      MErr{"the pattern took too many steps (backtracking)"}
    case 1n+f:
      match st:
        case TDone{m}:
          m
        case TRun{+t, stack}:
          run_go(f, step(at(prog, t_pc(t)), t, stack, icase, multi, start, input), prog, icase, multi, start, input)

def prog_of(r: RxRes) -> Prog:
  match r:
    case RxErr{msg}:
      PBad{msg}
    case RxOk{r, groups}:
      Prog{pt_of(List.append(&2, I, code_ins(compile(r, 0, 0)), [IMatch{}]), 0, PTip{}), groups}

# ---- u and v: property escapes and \u{H...} -----------------------------------------
# Under u or v a pre-pass rewrites \p{Name} and \P{Name} into a backslash and
# one private-use character, U+F0000 + id*4 + i*2 + negated (esc_of reads it
# back; under u a backslash before such a character is itself a syntax
# error, so no pattern means it), and \u{H...} into its character (as \uHHHH
# in the BMP, where a "]" or "-" must stay an escape). /\p{L}+/u was read as
# the letter p and "{L}" once, silently; a property uprops.bend does
# not list is refused, never guessed. (Without u or v, \p is the letter p,
# as JavaScript reads it.)

type US is Data:
  US{out: String, rest: String, ins: Bool, bad: String}

type UX is Data:
  UOk{s: String}
  UBad{msg: String}

# the index of the first `ch` in s (its length when there is none)
def upto_ch(s: String, +ch: U32, +n: Nat) -> Nat:
  match s:
    case SNil{}:
      n
    case SCon{c, t}:
      Bool.pick(Nat, U32.is_eq(Char.to_u32(c), ch), n, upto_ch(t, ch, Nat.add(n, 1n)))

def all_hex(s: String, n: Nat) -> Bool:
  match s:
    case SNil{}:
      U32.is_zero(U32.from_nat(n))
    case SCon{c, t}:
      match n:
        case 0n:
          True{}
        case 1n+r:
          +d = hexd(Char.to_u32(c))
          (d < 16 : U32) && all_hex(t, r)

def hexdig(+d: U32) -> Char:
  +lo = (d + 48 : U32)
  +hi = (d + 87 : U32)
  Char.from_u32(Bool.pick(U32, (d < 10 : U32), lo, hi))

def hex4(+v: U32) -> String:
  +a = (v / 4096 : U32)
  +b = (v / 256 : U32)
  +c = (v / 16 : U32)
  "\\u" ++ SCon{hexdig(U32.and(a, 15)), SCon{hexdig(U32.and(b, 15)), SCon{hexdig(U32.and(c, 15)), SCon{hexdig(U32.and(v, 15)), SNil{}}}}}

# t: after a backslash, at p or P
def ustep_prop(+t: String, +icase: Bool, +ins: Bool) -> US:
  +neg = String.starts_with(t, "P")
  +opened = String.starts_with(String.drop(t, 1n), "{")
  +body = String.drop(t, 2n)
  +n = upto_ch(body, 125, 0n)
  +closed = opened && String.starts_with(String.drop(body, n), "}")
  +name = String.take(body, n)
  +k = Up.id_of(name)
  +ib = Bool.pick(U32, icase, 2, 0)
  +nb = Bool.pick(U32, neg, 1, 0)
  +k4 = (k * 4 : U32)
  +kb = (k4 + ib : U32)
  +code = (kb + nb : U32)
  +ch = (code + 983040 : U32)
  +bad = Bool.pick(String, closed, Bool.pick(String, U32.is_zero(k), "not supported yet: \\p{" ++ name ++ "}", ""), "Invalid property name")
  US{"\\" ++ SCon{Char.from_u32(ch), SNil{}}, String.drop(body, Nat.add(n, 1n)), ins, bad}

# t: after a backslash, at u{
def ustep_cp(+t: String, +ins: Bool) -> US:
  +body = String.drop(t, 2n)
  +n = upto_ch(body, 125, 0n)
  +closed = String.starts_with(String.drop(body, n), "}")
  +v = hex_n(body, n, 0)
  +digits = U32.from_nat(n)
  +ok = closed && Bool.not(U32.is_zero(digits)) && (digits <= 8 : U32) && all_hex(body, n) && (v <= 1114111 : U32)
  +astral = (v > 65535 : U32)
  # (Char.from_u32 aborts the process past U+10FFFF: only a scalar reaches it)
  +scalar = astral && (v <= 1114111 : U32)
  +out = Bool.pick(String, astral, SCon{Char.from_u32(Bool.pick(U32, scalar, v, 65)), SNil{}}, hex4(v))
  +bad = Bool.pick(String, ok, "", Bool.pick(String, closed && (digits > 8 : U32), "not supported yet: \\u{...} with more than 8 digits", "Invalid Unicode escape"))
  US{out, String.drop(body, Nat.add(n, 1n)), ins, bad}

# Under u an escape is one of these (an identity escape of anything else is
# a syntax error: so is a backslash before a private-use character, which
# would otherwise read as a property); "-" only in a class, and the v
# flag's class punctuators there too.
def one_char(+n: U32) -> String:
  SCon{Char.from_u32(n), SNil{}}

def u_escape_ok(+n: U32, +ins: Bool) -> Bool:
  +ch = one_char(n)
  Bool.not(U32.is_zero(n)) && (String.contains("dDwWsSbBfnrtvcxuk0123456789^$\\.*+?()[]{}|/", ch) || (ins && String.contains("-&!#%,:;<=>@`~", ch)))

# Anything else: an escape is copied whole; under u a "{" outside a class
# must open a quantifier (copied whole, so its "}" is not lone) and a lone
# "}" or "]" is a syntax error, as V8 reads them; "[" and "]" track the class.
def ustep_plain(+c: Char, +t: String, +ins: Bool) -> US:
  +k = Char.to_u32(c)
  +bs = U32.is_eq(k, 92)
  +n = code0(t)
  +qn = Q_used(quant_of(t))
  +qok = Bool.not(U32.is_zero(U32.from_nat(qn)))
  +brace = U32.is_eq(k, 123) && Bool.not(ins)
  +lone = (brace && Bool.not(qok)) || (Bool.not(ins) && (U32.is_eq(k, 125) || U32.is_eq(k, 93)))
  +open_c = Bool.not(bs) && U32.is_eq(k, 91) && Bool.not(ins)
  +close_c = Bool.not(bs) && U32.is_eq(k, 93) && ins
  +ins2 = Bool.pick(Bool, open_c, True{}, Bool.pick(Bool, close_c, False{}, ins))
  +whole = brace && qok
  +out = Bool.pick(String, bs, "\\" ++ String.take(t, 1n), Bool.pick(String, whole, "{" ++ String.take(t, qn), SCon{c, SNil{}}))
  +rest = Bool.pick(String, bs, String.drop(t, 1n), Bool.pick(String, whole, String.drop(t, qn), t))
  +bad = Bool.pick(String, bs && Bool.not(u_escape_ok(n, ins)), "Invalid escape", Bool.pick(String, Bool.not(bs) && lone, "Lone quantifier brackets", ""))
  US{out, rest, ins2, bad}

def ustep_k(prop: Bool, cp: Bool, +c: Char, +t: String, +icase: Bool, +ins: Bool) -> US:
  match prop:
    case True{}:
      ustep_prop(t, icase, ins)
    case False{}:
      match cp:
        case True{}:
          ustep_cp(t, ins)
        case False{}:
          ustep_plain(c, t, ins)

def us_rest(st: US) -> String:
  match st:
    case US{out, rest, ins, bad}:
      rest

def us_ins(st: US) -> Bool:
  match st:
    case US{out, rest, ins, bad}:
      ins

def ux_cat(+p: String, r: UX) -> UX:
  match r:
    case UOk{s}:
      UOk{p ++ s}
    case UBad{msg}:
      UBad{msg}

def ux_join(st: US, +r: UX) -> UX:
  match st:
    case US{+out, rest, ins, +bad}:
      Bool.pick(UX, String.is_empty(bad), ux_cat(out, r), UBad{bad})

def uexp(fuel: Nat, s: String, +icase: Bool, +ins: Bool) -> UX:
  match fuel:
    case 0n:
      UOk{""}
    case 1n+f:
      match s:
        case SNil{}:
          UOk{""}
        case SCon{+c, +t}:
          +k = Char.to_u32(c)
          +p = code0(t)
          +bs = U32.is_eq(k, 92)
          +prop = bs && (U32.is_eq(p, 112) || U32.is_eq(p, 80))
          +cp = bs && U32.is_eq(p, 117) && String.starts_with(String.drop(t, 1n), "{")
          +st = ustep_k(prop, cp, c, t, icase, ins)
          ux_join(st, uexp(f, us_rest(st), icase, us_ins(st)))

def ux_parse(r: UX, +flags: String) -> RxRes:
  match r:
    case UOk{s}:
      parse(s, String.contains(flags, "s"))
    case UBad{msg}:
      RxErr{msg}

# Under v a class may nest ([[a-z]--[aeiou]]) and take set operations (--
# and &&) and \q{...}: read as a u class, [\p{L}--\p{Lu}] matched "A".
# Until they are in, such a pattern is refused. (`esc`: the char before was
# an unescaped backslash; `ins`: inside a class.)
def v_sets_go(s: String, +esc: Bool, +ins: Bool) -> Bool:
  match s:
    case SNil{}:
      False{}
    case SCon{+c, +t}:
      +k = Char.to_u32(c)
      +n = code0(t)
      +plain = Bool.not(esc)
      +nested = plain && ins && U32.is_eq(k, 91)
      +op = plain && ins && ((U32.is_eq(k, 45) && U32.is_eq(n, 45)) || (U32.is_eq(k, 38) && U32.is_eq(n, 38)))
      +q = esc && U32.is_eq(k, 113) && U32.is_eq(n, 123)
      +ins2 = Bool.pick(Bool, plain && U32.is_eq(k, 91), True{}, Bool.pick(Bool, plain && U32.is_eq(k, 93), False{}, ins))
      nested || op || q || v_sets_go(t, plain && U32.is_eq(k, 92), ins2)

def uni_go(sets: Bool, +src: String, +flags: String) -> RxRes:
  match sets:
    case True{}:
      RxErr{"not supported yet: the v flag's nested classes, set operations (-- &&) and \\q{...}"}
    case False{}:
      ux_parse(uexp(Nat.add(String.length(src), 1n), src, String.contains(flags, "i"), False{}), flags)

def uni_parse(uni: Bool, +src: String, +flags: String) -> RxRes:
  match uni:
    case False{}:
      parse(src, String.contains(flags, "s"))
    case True{}:
      uni_go(String.contains(flags, "v") && v_sets_go(src, False{}, False{}), src, flags)

# Compile once, match many times.
def program(+src: String, +flags: String) -> Prog:
  +uni = String.contains(flags, "u") || String.contains(flags, "v")
  prog_of(uni_parse(uni, src, flags))

def is_found(m: Match) -> Bool:
  match m:
    case NoMatch{}:
      False{}
    case Matched{a, b, caps}:
      True{}
    case MErr{msg}:
      True{}

# The first match at or after `from` (only at `from` when `sticky`). `done`:
# the last attempt was the last one (sticky, or at the end of the input),
# and `found` is the answer (a match, not a pick: the pick tried on past the
# end until the fuel ran out).
def search_go(fuel: Nat, done: Bool, found: Match, +pt: PT, +groups: U32, +s: String, +pos: U32, +prev: U32, +icase: Bool, +multi: Bool, +sticky: Bool, +budget: U32, +input: String) -> Match:
  match fuel:
    case 0n:
      NoMatch{}
    case 1n+f:
      match done:
        case True{}:
          found
        case False{}:
          match found:
            case NoMatch{}:
              +next = run_go(U32.to_nat(budget), TRun{Thread{0, pos, prev, s, blanks(U32.to_nat(((groups + 1 : U32) * 2 : U32))), Nil{}}, Nil{}}, pt, icase, multi, pos, input)
              +last = (sticky || String.is_empty(s)) && Bool.not(is_found(next))
              search_go(f, last, next, pt, groups, String.drop(s, 1n), (pos + 1 : U32), head_code(s), icase, multi, sticky, budget, input)
            case Matched{a, b, caps}:
              Matched{a, b, caps}
            case MErr{msg}:
              MErr{msg}

def search_prog(p: Prog, +input: String, +from: U32, +flags: String) -> Match:
  match p:
    case PBad{msg}:
      MErr{"Invalid regular expression: " ++ msg}
    case Prog{+pt, +groups}:
      +s = String.drop(input, U32.to_nat(from))
      +prev = Bool.pick(U32, U32.is_zero(from), 0, head_code(String.drop(input, U32.to_nat((from - 1 : U32)))))
      # (fuel: more than any string's length; the search ends at its end, and
      # sizing it first walked the whole string on every search)
      search_go(2000000000n, False{}, NoMatch{}, pt, groups, s, from, prev, String.contains(flags, "i"), String.contains(flags, "m"), String.contains(flags, "y"), 1000000, input)

# The step bound's refusal names its pattern and the input's length: run 10's
# census had it on 5 sites (techcrunch, dev.to...) and nothing said which
# pattern, so the next fix could not be chosen (a parse error names its fault)
def ctx_msg(steps: Bool, +msg: String, +src: String, +input: String) -> Match:
  match steps:
    case True{}:
      +n = U32.from_nat(String.length(input))
      MErr{"the pattern /" ++ String.take(src, 160n) ++ "/ on " ++ U32.show(n) ++ " characters took too many steps (backtracking)"}
    case False{}:
      MErr{msg}

def with_ctx(m: Match, +src: String, +input: String) -> Match:
  match m:
    case MErr{+msg}:
      ctx_msg(String.starts_with(msg, "the pattern took"), msg, src, input)
    case _:
      m

# The first match of the pattern (src, flags) in input at or after `from`: its span and
# the capture positions (start, end per group; unset for a group that did
# not take part).
def search(+src: String, +flags: String, +input: String, +from: U32) -> Match:
  with_ctx(search_prog(program(src, flags), input, from, flags), src, input)

# ---- every match in one walk (the global loops of replace and match, and split) ---------------
# A loop of exec or search from offsets over the whole string walks the string
# from its start at each search and each slice (Bend's strings are lists): a
# global replace, match or split over 49 KB took 22-29 s, quadratic in the
# input (a real page's deferred tasks ran such loops). Here
# the program is compiled once and each search starts at the suffix the last
# one ended at, dropped from it: one walk of the input.

# A part of the answer: a text, a number (a match's index, a position), or a
# group that took no part.
type Part is Data:
  PText{s: String}
  PNum{n: U32}
  PUnset{}

type Parts is Data:
  PartsOk{xs: List<&2, Part>}
  PartsErr{msg: String}

# A place in the input: the suffix that starts there, its position, and the
# code before it (0 at the start, as search_prog reads it).
type At is Data:
  At{s: String, pos: U32, prev: U32}

def at_s(a: At) -> String:
  match a:
    case At{s, pos, prev}:
      s

def at_pos(a: At) -> U32:
  match a:
    case At{s, pos, prev}:
      pos

def at_prev(a: At) -> U32:
  match a:
    case At{s, pos, prev}:
      prev

# n characters further (at most to the end).
def at_go(n: Nat, a: At) -> At:
  match n:
    case 0n:
      a
    case 1n+k:
      match a:
        case At{s, +pos, prev}:
          match s:
            case SNil{}:
              At{SNil{}, pos, prev}
            case SCon{+c, t}:
              at_go(k, At{t, (pos + 1 : U32), Char.to_u32(c)})

# The text from a's place to position b (b at or after it).
def text_to(+a: At, +b: U32) -> String:
  +ap = at_pos(a)
  String.take(at_s(a), U32.to_nat((b - ap : U32)))

def group_at(after: Bool, +p: At, +gs: U32, +ge: U32, +input: String) -> Part:
  match after:
    case True{}:
      +pp = at_pos(p)
      PText{text_to(at_go(U32.to_nat((gs - pp : U32)), p), ge)}
    case False{}:
      PText{String.take(String.drop(input, U32.to_nat(gs)), U32.to_nat((ge - gs : U32)))}

def group_if(none: Bool, +p: At, +gs: U32, +ge: U32, +input: String) -> Part:
  match none:
    case True{}:
      PUnset{}
    case False{}:
      +pp = at_pos(p)
      +after = (gs >= pp : U32)
      group_at(after, p, gs, ge, input)

# A group's text: from the piece's start when it lies after it, else (a
# group in a lookbehind, before the last match's end) from the input.
def group_text(+p: At, +gs: U32, +ge: U32, +input: String) -> Part:
  +u = unset()
  group_if(U32.is_eq(gs, u), p, gs, ge, input)

# the groups' parts, newest first onto acc (caps: start, end per group)
def groups_onto(caps: List<&2, U32>, +p: At, +input: String, acc: List<&2, Part>) -> List<&2, Part>:
  match caps:
    case Nil{}:
      acc
    case Con{+gs, t}:
      match t:
        case Nil{}:
          acc
        case Con{+ge, t2}:
          groups_onto(t2, p, input, group_text(p, gs, ge, input) <> acc)

# The answer once the walk ends: the parts, then the text after the last
# match, then the last match's positions (as rx_search answers them; none
# when there was no match).
def nums_of(xs: List<&2, U32>) -> List<&2, Part>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+x, t}:
      Bool.pick(Part, U32.is_eq(x, unset()), PUnset{}, PNum{x}) <> nums_of(t)

def parts_end(+p: At, +last: List<&2, U32>, acc: List<&2, Part>) -> Parts:
  PartsOk{List.append(&2, Part, List.reverse(&2, Part, PText{at_s(p)} <> acc), nums_of(last))}

# One match found (a, b, caps) with the piece from p: its parts, newest first.
def match_onto(+p: At, +a: U32, +b: U32, +caps: List<&2, U32>, +input: String, acc: List<&2, Part>) -> List<&2, Part>:
  +pp = at_pos(p)
  +start = at_go(U32.to_nat((a - pp : U32)), p)
  groups_onto(List.drop(&2, U32, caps, 2n), p, input, PNum{a} <> (PText{text_to(start, b)} <> (PText{text_to(p, a)} <> acc)))

# The walk's next state: the answer, or where it goes on.
type Step is Data:
  SDone{r: Parts}
  SNext{p: At, q: At, count: U32, last: List<&2, U32>, acc: List<&2, Part>}

def step_after(done: Bool, +p2: At, +step: Nat, +n: U32, +caps: List<&2, U32>, acc: List<&2, Part>) -> Step:
  match done:
    case True{}:
      SDone{parts_end(p2, caps, acc)}
    case False{}:
      SNext{p2, at_go(step, p2), n, caps, acc}

def step_kept(skip: Bool, +split: Bool, +size: U32, +max: U32, +p: At, +q: At, +count: U32, +last: List<&2, U32>, acc: List<&2, Part>, +input: String, +a: U32, +b: U32, +caps: List<&2, U32>) -> Step:
  match skip:
    case True{}:
      # (an empty separator where the piece began: the search goes on from one
      # further; it is still the last match the legacy RegExp.$1 reads, as
      # the loop this replaces set it before the test)
      +qp = at_pos(q)
      +a1 = (a + 1 : U32)
      SNext{p, at_go(U32.to_nat((a1 - qp : U32)), q), count, a <> (b <> List.drop(&2, U32, caps, 2n)), acc}
    case False{}:
      +acc2 = match_onto(p, a, b, caps, input, acc)
      +n = (count + 1 : U32)
      +pp = at_pos(p)
      +p2 = at_go(U32.to_nat((b - pp : U32)), p)
      +empty = U32.is_eq(a, b)
      +done = U32.is_eq(n, max) || (empty && (b >= size : U32) && Bool.not(split))
      # (the last match's positions as rx_search's: its start and end, then its
      # groups'; caps holds no start and end of its own in its first two)
      step_after(done, p2, Bool.pick(Nat, empty && Bool.not(split), 1n, 0n), n, a <> (b <> List.drop(&2, U32, caps, 2n)), acc2)

def step_found(past: Bool, +skip: Bool, +split: Bool, +size: U32, +max: U32, +p: At, +q: At, +count: U32, +last: List<&2, U32>, acc: List<&2, Part>, +input: String, +a: U32, +b: U32, +caps: List<&2, U32>) -> Step:
  match past:
    case True{}:
      SDone{parts_end(p, last, acc)}
    case False{}:
      step_kept(skip, split, size, max, p, q, count, last, acc, input, a, b, caps)

# What a search's answer makes of the walk. split: a split's rule (a
# separator that ends where the piece began is no separator there, the search
# goes on one further; one that starts at the end is none), else a global
# search's (an empty match moves the next search one further, and the walk
# ends after one at the end).
def parts_step(m: Match, +split: Bool, +size: U32, +max: U32, +p: At, +q: At, +count: U32, +last: List<&2, U32>, acc: List<&2, Part>, +input: String) -> Step:
  match m:
    case NoMatch{}:
      SDone{parts_end(p, last, acc)}
    case MErr{+msg}:
      SDone{PartsErr{msg}}
    case Matched{+a, +b, +caps}:
      +past = split && (a >= size : U32)
      +skip = split && U32.is_eq(b, at_pos(p))
      step_found(past, skip, split, size, max, p, q, count, last, acc, input, a, b, caps)

# (out of fuel: the answer as the walk stands)
def step_end(st: Step) -> Parts:
  match st:
    case SDone{r}:
      r
    case SNext{+p, q, count, +last, acc}:
      parts_end(p, last, acc)

# The walk: from each state one search from q, the piece from p (fuel: two
# searches a position at most, a split's skipped empty separator and the one
# that cuts).
def parts_go(fuel: Nat, st: Step, +pt: PT, +groups: U32, +icase: Bool, +multi: Bool, +sticky: Bool, +input: String, +split: Bool, +size: U32, +max: U32) -> Parts:
  match fuel:
    case 0n:
      step_end(st)
    case 1n+f:
      match st:
        case SDone{r}:
          r
        case SNext{+p, +q, +count, +last, acc}:
          +m = search_go(2000000000n, False{}, NoMatch{}, pt, groups, at_s(q), at_pos(q), at_prev(q), icase, multi, sticky, 1000000, input)
          parts_go(f, parts_step(m, split, size, max, p, q, count, last, acc, input), pt, groups, icase, multi, sticky, input, split, size, max)

def err_msg(m: Match) -> String:
  match m:
    case MErr{+msg}:
      msg
    case _:
      ""

# (the answer led by the pattern's number of groups, so its reader can cut it)
def parts_lead(+g: U32, r: Parts) -> Parts:
  match r:
    case PartsOk{xs}:
      PartsOk{PNum{g} <> xs}
    case PartsErr{msg}:
      PartsErr{msg}

# (a refusal by the step bound names its pattern and the input's length, as search's)
def parts_ctx(r: Parts, +src: String, +input: String) -> Parts:
  match r:
    case PartsErr{+msg}:
      PartsErr{err_msg(with_ctx(MErr{msg}, src, input))}
    case PartsOk{xs}:
      PartsOk{xs}

def parts_prog(p: Prog, +src: String, +flags: String, +input: String, +split: Bool, +size: U32, +max: U32) -> Parts:
  match p:
    case PBad{msg}:
      PartsErr{"Invalid regular expression: " ++ msg}
    case Prog{+pt, +groups}:
      +start : At = At{input, 0, 0}
      parts_ctx(parts_lead(groups, parts_go(Nat.add(Nat.mul(U32.to_nat(size), 2n), 4n), SNext{start, start, 0, Nil{}, Nil{}}, pt, groups, String.contains(flags, "i"), String.contains(flags, "m"), String.contains(flags, "y"), input, split, size, max)), src, input)

# Every match of the pattern (src, flags) in input, by one walk (split: a split's rule);
# at most `max` matches. The parts: for each match the text before it, its
# text, its index and each group's text; then the text after the last; then
# the last match's positions.
def parts(+src: String, +flags: String, +input: String, +split: Bool, +max: U32) -> Parts:
  +size = U32.from_nat(String.length(input))
  parts_prog(program(src, flags), src, flags, input, split, size, max)
