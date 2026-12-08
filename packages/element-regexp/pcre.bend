import Base
import ./regex.bend as R

# An API shaped like PCRE2's (pcre2_compile, pcre2_match, the ovector,
# pcre2_substring_get_bynumber, pcre2_substitute), over ECMAScript regular
# expressions (ECMA-262 22.2: what JavaScript's RegExp matches, lookbehind,
# backreferences, named groups, \p{...} under u and v, as V8 answers them).
#
# Options are JavaScript's flag letters, one string:
#   i  caseless (PCRE2_CASELESS)       m  multiline (PCRE2_MULTILINE)
#   s  dot matches newlines (DOTALL)   u  Unicode (PCRE2_UTF | PCRE2_UCP)
#   v  Unicode sets                    y  sticky: a match must start at the offset
#                                         (PCRE2_ANCHORED at that offset)
# Positions are in UTF-16 code units, as JavaScript counts them.
#
# A pattern that does not compile is a code whose error compile_error says.
# A match that runs past its step budget (a pathological pattern) is an error
# too, never a silent "no match".

type Code is Data:
  Code{prog: R.Prog, options: String, pattern: String}

type Subst is Data:
  SubstOk{text: String, count: U32}
  SubstErr{msg: String}

# pcre2_compile: the pattern compiled once, to match many times.
def compile(+pattern: String, +options: String) -> Code:
  Code{R.program(pattern, options), options, pattern}

# The compile error, None when the pattern compiled: the pattern, then what
# is wrong in this engine's words ("/a(/: unterminated group"; V8 words its
# messages its own way, the fault is the same).
def compile_error(c: Code) -> Maybe<&2, String>:
  match c:
    case Code{prog, options, pattern}:
      match prog:
        case R.PBad{msg}:
          Some{"Invalid regular expression: /" ++ pattern ++ "/: " ++ msg}
        case R.Prog{pt, groups}:
          None{}

# The number of capture groups (pcre2_pattern_info CAPTURECOUNT); 0 for a
# pattern that did not compile.
def capture_count(c: Code) -> U32:
  match c:
    case Code{prog, options, pattern}:
      match prog:
        case R.PBad{msg}:
          0
        case R.Prog{pt, groups}:
          groups

# pcre2_match: the first match at or after `offset`.
def match_at(c: Code, +subject: String, +offset: U32) -> R.Match:
  match c:
    case Code{prog, options, pattern}:
      R.search_prog(prog, subject, offset, options)

def is_match(m: R.Match) -> Bool:
  R.is_found(m)

# The error of a match that could not finish, None otherwise.
def match_error(m: R.Match) -> Maybe<&2, String>:
  match m:
    case R.MErr{msg}:
      Some{msg}
    case _:
      None{}

# The ovector: [start, end] of the whole match, then each group's pair;
# R.unset() for a group that took no part. Empty without a match.
def ovector(m: R.Match) -> List<&2, U32>:
  match m:
    case R.Matched{start, end, caps}:
      # (the engine's saves begin with group 0's pair, which it leaves unset:
      # the match itself is start and end)
      List.append(&2, U32, [start, end], List.drop(&2, U32, caps, 2n))
    case _:
      Nil{}

def nth(n: Nat, xs: List<&2, U32>) -> U32:
  match n:
    case 0n:
      match xs:
        case Nil{}:
          R.unset()
        case Con{x, t}:
          x
    case 1n+k:
      match xs:
        case Nil{}:
          R.unset()
        case Con{x, t}:
          nth(k, t)

# pcre2_substring_get_bynumber: group n's text (0: the whole match); None
# when there is no match or the group took no part.
def substring(m: R.Match, +subject: String, +n: U32) -> Maybe<&2, String>:
  +ov = ovector(m)
  +a = nth(U32.to_nat((n + n : U32)), ov)
  +b = nth(U32.to_nat(((n + n : U32) + 1 : U32)), ov)
  Bool.pick(Maybe<&2, String>, U32.is_eq(a, R.unset()) || U32.is_eq(b, R.unset()), None{}, Some{String.take(String.drop(subject, U32.to_nat(a)), U32.to_nat((b - a : U32)))})

# ---- substitute ---------------------------------------------------------------------------------

def part_text(p: R.Part) -> String:
  match p:
    case R.PText{s}:
      s
    case _:
      ""

def part_num(p: R.Part) -> U32:
  match p:
    case R.PNum{n}:
      n
    case _:
      0

def skip(n: Nat, xs: List<&2, R.Part>) -> List<&2, R.Part>:
  match n:
    case 0n:
      xs
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{x, t}:
          skip(k, t)

def head_text(xs: List<&2, R.Part>) -> String:
  match xs:
    case Nil{}:
      ""
    case Con{x, t}:
      part_text(x)

# k matches, each: the text before it, its text, its index, g groups; then
# the text after the last (R.parts' layout)
def joined(k: Nat, +g: Nat, +xs: List<&2, R.Part>, +rep: String) -> String:
  match k:
    case 0n:
      head_text(xs)
    case 1n+r:
      head_text(xs) ++ rep ++ joined(r, g, skip(Nat.add(3n, g), xs), rep)

def subst_of(p: R.Parts, +rep: String) -> Subst:
  match p:
    case R.PartsErr{msg}:
      SubstErr{msg}
    case R.PartsOk{+xs}:
      match xs:
        case Nil{}:
          SubstOk{"", 0}
        case Con{+x, +t}:
          +g = part_num(x)
          +len = U32.from_nat(List.length(&2, R.Part, xs))
          # (no match: [g, the subject]; else the last match's positions,
          # 2 + 2g of them, end the list)
          +k = Bool.pick(U32, (len <= 2 : U32), 0, ((len - (4 + (g + g : U32) : U32) : U32) / (3 + g : U32) : U32))
          SubstOk{joined(U32.to_nat(k), U32.to_nat(g), t, rep), k}

# pcre2_substitute with PCRE2_SUBSTITUTE_LITERAL: every match (all with
# `global`, else the first) replaced by `replacement` as it is written.
# One walk of the subject, whatever the number of matches.
def substitute(+pattern: String, +options: String, +subject: String, +replacement: String, +global: Bool) -> Subst:
  subst_of(R.parts(pattern, options, subject, False{}, Bool.pick(U32, global, 4294967295, 1)), replacement)

def subst_text(s: Subst) -> String:
  match s:
    case SubstOk{text, count}:
      text
    case SubstErr{msg}:
      ""

def subst_count(s: Subst) -> U32:
  match s:
    case SubstOk{text, count}:
      count
    case SubstErr{msg}:
      0
