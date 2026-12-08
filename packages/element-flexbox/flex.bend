import Base

# Flexbox (CSS Flexible Box Layout 1, section 9), the part that is pure
# arithmetic: which line each item goes on, how free space is shared out
# (9.7, "resolving flexible lengths"), and where each item then sits on the
# main and cross axes (9.5, 9.6, 9.8, 9.9, 8).
#
# Study reference: Taffy (MIT, github.com/DioxusLabs/taffy, commit e661b35),
# its compute/flexbox.rs, `resolve_flexible_lengths` (line 1658) and the
# steps around it. The algorithm is ported, not the code; Taffy computes in
# f32, as here, and matches Chrome on its fixtures.
#
# Not yet (a flex container that uses them is still laid out, and those
# boxes are not Chrome's):
#   - min-content. An item's automatic minimum size uses its max-content
#     size, so an item with text refuses to shrink past its longest line
#     instead of its longest word.
#   - `flex-wrap: balance` (the Taffy `balance_*` fixtures): taken as
#     nowrap.
#   - `margin: auto` on an item does not absorb free space.
#   - baseline alignment through an auto margin, or of a second line
#     (`align_baseline_child_auto_margin_*`, `_multiline_override`).
#   - `direction: rtl`.
#
# This file never lays anything out. The caller measures the items (one
# layout pass), hands the sizes here as `FI`s, lays the items out again at
# the sizes `plan` returns, and asks `arrange` where each one goes. Keeping
# the arithmetic out of the layout pass is what lets that pass stay the
# only recursive layout def (no mutual recursion). yoga.bend is such a
# caller, with an API shaped like Yoga's.

# One flex item, all sizes border-box CSS px on the container's axes.
# base: flex base size. minm/maxm: used min/max main size (min already
# includes the automatic minimum and the item's padding and border).
# pmain: padding + border on the main axis. ms/me, cs/ce: margins at the
# main start/end and cross start/end. cross: the cross size the item had
# when measured; cfixed: the cross size was specified, so it never
# stretches. align: the item's used align-self (1 start, 2 end, 3 center,
# 4 baseline, else stretch). abs: out of flow, not an item at all.
#
# Alignment codes (CSS Box Alignment 3), for jc, ac and align: 0 normal or
# stretch, 1 flex-start, 2 flex-end, 3 center, 4 baseline, 5 space-between,
# 6 space-around, 7 space-evenly, 8 auto (align-self: the container's
# align-items), 9 start and 10 end of the writing mode (start, end, self-*,
# left, right), which a reversed flex axis does not flip, where 1 and 2 flip
# with it. flex-wrap: 0 nowrap, 1 wrap, 2 wrap-reverse.
type FI is Data:
  FI{
    abs: Bool, base: F32, minm: F32, maxm: F32, grow: F32, shrink: F32, pmain: F32,
    ms: F32, me: F32, cross: F32, cfixed: Bool, minc: F32, maxc: F32, cs: F32, ce: F32, align: U32
  }

# The container. main/cross: inner sizes, or a negative number when
# indefinite. limit: the space an indefinite main size may grow to (the
# containing block, or max-width/max-height). mmin, cmin/cmax: the
# container's min main size and min/max cross size (inner). jc/ac:
# justify-content/align-content codes, the alignment codes below.
type FC is Data:
  FC{col: Bool, rev: Bool, wrap: U32, jc: U32, ac: U32, main: F32, cross: F32, limit: F32, mgap: F32, cgap: F32, mmin: F32, cmin: F32, cmax: F32}

# What `flow` needs to lay an item out a second time: a border-box width and
# height, or none() for "as usual".
type Slot is Data:
  Slot{w: U32, h: U32}

# Where an item ends up: border-box position, relative to the container's
# content box, and its final cross size (a stretch changes it).
type Pos is Data:
  Pos{x: U32, y: U32, w: U32, h: U32}

# One line after flexing: its items' target main sizes and how many.
type Line is Data:
  Line{n: U32, mains: +List<F32>}

type Plan is Data:
  Plan{slots: +List<Slot>, lines: +List<Line>, main: F32}

# Per item, during the loop of 9.7 step 4.
type St is Data:
  St{target: F32, frozen: Bool, viol: F32}

def none() -> U32:
  4294967295

def inf() -> F32:
  1000000000.0

# ---- numbers -----------------------------------------------------------------

# A layout length (two's complement U32) as F32, and back, rounded.
def f_of(+x: U32) -> F32:
  Bool.pick(F32, (x >= 2147483648 : U32), (0.0 - U32.to_f32((0 - x : U32)) : F32), U32.to_f32(x))

def px_of(+f: F32) -> U32:
  +r = F32.floor((f + 0.5 : F32))
  +neg = (r < 0.0 : F32)
  +m = F32.to_u32(Bool.pick(F32, neg, (0.0 - r : F32), r))
  Bool.pick(U32, neg, (0 - m : U32), m)

def fmax(+a: F32, +b: F32) -> F32:
  Bool.pick(F32, (a > b : F32), a, b)

def fmin(+a: F32, +b: F32) -> F32:
  Bool.pick(F32, (a < b : F32), a, b)

def fabs(+a: F32) -> F32:
  Bool.pick(F32, (a < 0.0 : F32), (0.0 - a : F32), a)

# max(lo, min(hi, x)): a min beats a max (CSS 2.2 10.4).
def clamp(+x: F32, +lo: F32, +hi: F32) -> F32:
  fmax(lo, fmin(hi, x))

# ---- accessors -----------------------------------------------------------------

def line_n(l: Line) -> U32:
  match l:
    case Line{n, mains}:
      n


def line_mains(l: Line) -> List<&2, F32>:
  match l:
    case Line{n, mains}:
      mains


def item_ms(i: FI) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      ms


def item_me(i: FI) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      me


def item_cs(i: FI) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      cs


def item_align(i: FI) -> U32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      align


def c_mgap(c: FC) -> F32:
  match c:
    case FC{col, rev, wrap, jc, ac, main, cross, limit, mgap, cgap, mmin, cmin, cmax}:
      mgap


def c_single(c: FC) -> Bool:
  match c:
    case FC{col, rev, wrap, jc, ac, main, +cross, limit, mgap, cgap, mmin, cmin, cmax}:
      U32.is_zero(wrap) && (cross >= 0.0 : F32)


def c_cross(c: FC) -> F32:
  match c:
    case FC{col, rev, wrap, jc, ac, main, cross, limit, mgap, cgap, mmin, cmin, cmax}:
      cross


def c_col(c: FC) -> Bool:
  match c:
    case FC{col, rev, wrap, jc, ac, main, cross, limit, mgap, cgap, mmin, cmin, cmax}:
      col


def f_head(xs: List<&2, F32>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{x, t}:
      x

def f_tail(xs: List<&2, F32>) -> List<&2, F32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{x, t}:
      t

def f_at(xs: List<&2, F32>, n: Nat) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{x, t}:
      match n:
        case 0n:
          x
        case 1n+k:
          f_at(t, k)


def stretches(i: FI) -> Bool:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, +cfixed, minc, maxc, cs, ce, +align}:
      Bool.not(cfixed) && (U32.is_zero(align) || U32.is_eq(align, 8))


def outer_cross(i: FI, +cross: F32) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, c0, cfixed, minc, maxc, +cs, +ce, align}:
      ((cross + cs : F32) + ce : F32)


def stretched(i: FI, +line: F32) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, +minc, +maxc, +cs, +ce, align}:
      clamp(((line - cs : F32) - ce : F32), minc, maxc)


def measured_cross(i: FI) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, +cross, cfixed, minc, maxc, cs, ce, align}:
      cross

# start/end of the writing mode (9, 10) as flex-start/flex-end (1, 2), on
# an axis laid out forwards and mirrored after (`flip`: it is reversed).
def phys(+al: U32, +flip: Bool) -> U32:
  Bool.pick(U32, U32.is_eq(al, 9), Bool.pick(U32, flip, 2, 1), Bool.pick(U32, U32.is_eq(al, 10), Bool.pick(U32, flip, 1, 2), al))

# ---- items -------------------------------------------------------------------

def is_abs(i: FI) -> Bool:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      abs

def hypo(i: FI) -> F32:
  match i:
    case FI{abs, +base, +minm, +maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      clamp(base, minm, maxm)

def margins_main(i: FI) -> F32:
  match i:
    case FI{abs, base, minm, maxm, grow, shrink, pmain, +ms, +me, cross, cfixed, minc, maxc, cs, ce, align}:
      (ms + me : F32)

def outer_hypo(+i: FI) -> F32:
  F32.add(hypo(i), margins_main(i))

def base_of(i: FI) -> F32:
  match i:
    case FI{abs, +base, minm, maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      base

def factor(i: FI, +growing: Bool) -> F32:
  match i:
    case FI{abs, base, minm, maxm, +grow, +shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      Bool.pick(F32, growing, grow, shrink)

# Scaled flex shrink factor: shrink times the inner (content-box) base size.
def scaled(i: FI) -> F32:
  match i:
    case FI{abs, +base, minm, maxm, grow, +shrink, +pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      F32.mul(shrink, fmax(0.0, (base - pmain : F32)))

def in_flow(xs: List<&2, FI>) -> List<&2, FI>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      +r = in_flow(t)
      Bool.pick(List<&2, FI>, is_abs(i), r, i <> r)

def count(xs: List<&2, FI>) -> U32:
  match xs:
    case Nil{}:
      0
    case Con{i, t}:
      U32.add(count(t), 1)

def take(+n: Nat, xs: List<&2, FI>) -> List<&2, FI>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{i, t}:
          i <> take(k, t)

def drop(+n: Nat, xs: List<&2, FI>) -> List<&2, FI>:
  match n:
    case 0n:
      xs
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{i, t}:
          drop(k, t)

def gaps(+n: U32, +gap: F32) -> F32:
  Bool.pick(F32, (n > 1 : U32), (U32.to_f32((n - 1 : U32)) * gap : F32), 0.0)

def sum_outer_hypo(xs: List<&2, FI>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      F32.add(outer_hypo(i), sum_outer_hypo(t))

# ---- 9.3: lines ----------------------------------------------------------------

# How many items each line takes. A single-line container takes them all; a
# multi-line one starts a new line when the next item's outer hypothetical
# main size would overflow, but never leaves a line empty.
def line_counts(xs: List<&2, FI>, +limit: F32, +gap: F32, +wrap: Bool, +n: U32, +used: F32) -> List<&2, U32>:
  match xs:
    case Nil{}:
      Bool.pick(List<&2, U32>, (n > 0 : U32), [n], Nil{})
    case Con{+i, t}:
      +o = outer_hypo(i)
      +brk = wrap && (n > 0 : U32) && (((used + gap : F32) + o : F32) > limit : F32)
      +rest = line_counts(t, limit, gap, wrap, Bool.pick(U32, brk, 1, (n + 1 : U32)),
        Bool.pick(F32, brk || U32.is_zero(n), o, ((used + gap : F32) + o : F32)))
      Bool.pick(List<&2, U32>, brk, n <> rest, rest)

# ---- 9.7: resolving flexible lengths ---------------------------------------------

def init_st(xs: List<&2, FI>, +growing: Bool, +exact: Bool) -> List<&2, St>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      +h = hypo(i)
      +b = base_of(i)
      +fz = exact || U32.is_eq(F32.to_u32(F32.mul(factor(i, growing), 100.0)), 0) ||
        (growing && (b > h : F32)) || (Bool.not(growing) && (b < h : F32))
      St{Bool.pick(F32, fz, h, b), fz, 0.0} <> init_st(t, growing, exact)

# Outer sizes in use: a frozen item's target, else its base.
def used_space(xs: List<&2, FI>, ss: List<&2, St>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match ss:
        case Nil{}:
          0.0
        case Con{s, st}:
          match s:
            case St{+target, +frozen, viol}:
              F32.add(F32.add(Bool.pick(F32, frozen, target, base_of(i)), margins_main(i)), used_space(t, st))

def all_frozen(ss: List<&2, St>) -> Bool:
  match ss:
    case Nil{}:
      True{}
    case Con{s, t}:
      match s:
        case St{target, frozen, viol}:
          frozen && all_frozen(t)

def sum_factor(xs: List<&2, FI>, ss: List<&2, St>, +growing: Bool) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match ss:
        case Nil{}:
          0.0
        case Con{s, st}:
          match s:
            case St{target, +frozen, viol}:
              F32.add(Bool.pick(F32, frozen, 0.0, factor(i, growing)), sum_factor(t, st, growing))

def sum_scaled(xs: List<&2, FI>, ss: List<&2, St>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match ss:
        case Nil{}:
          0.0
        case Con{s, st}:
          match s:
            case St{target, +frozen, viol}:
              F32.add(Bool.pick(F32, frozen, 0.0, scaled(i)), sum_scaled(t, st))

def clamp_main(i: FI, +x: F32) -> F32:
  match i:
    case FI{abs, base, +minm, +maxm, grow, shrink, pmain, ms, me, cross, cfixed, minc, maxc, cs, ce, align}:
      clamp(x, minm, maxm)

# Steps c and d: share `free` out, clamp, and note each violation.
def distribute(xs: List<&2, FI>, ss: List<&2, St>, +growing: Bool, +free: F32, +sumf: F32, +sums: F32) -> List<&2, St>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      match ss:
        case Nil{}:
          Nil{}
        case Con{s, st}:
          match s:
            case St{+target, +frozen, +viol}:
              +b = base_of(i)
              +g = Bool.pick(F32, (sumf > 0.0 : F32), ((b + F32.div(F32.mul(free, factor(i, True{})), sumf)) : F32), b)
              +k = Bool.pick(F32, (sums > 0.0 : F32), ((b + F32.div(F32.mul(free, scaled(i)), sums)) : F32), b)
              +t0 = Bool.pick(F32, growing, g, k)
              +c = clamp_main(i, t0)
              Bool.pick(St, frozen, St{target, frozen, 0.0}, St{c, False{}, (c - t0 : F32)}) <> distribute(t, st, growing, free, sumf, sums)

def total_viol(ss: List<&2, St>) -> F32:
  match ss:
    case Nil{}:
      0.0
    case Con{s, t}:
      match s:
        case St{target, +frozen, +viol}:
          F32.add(Bool.pick(F32, frozen, 0.0, viol), total_viol(t))

# Step e: freeze all (no violation), the min violators, or the max ones.
def freeze(ss: List<&2, St>, +total: F32) -> List<&2, St>:
  match ss:
    case Nil{}:
      Nil{}
    case Con{s, t}:
      match s:
        case St{+target, +frozen, +viol}:
          +pos = (total > 0.0 : F32)
          +neg = (total < 0.0 : F32)
          +now = frozen || (Bool.not(pos) && Bool.not(neg)) || (pos && (viol > 0.0 : F32)) || (neg && (viol < 0.0 : F32))
          St{target, now, viol} <> freeze(t, total)

# Step 4, at most once per item (each pass freezes at least one).
def flex_loop(fuel: Nat, done: Bool, xs: List<&2, FI>, ss: List<&2, St>, +growing: Bool, +space: F32, +free0: F32) -> List<&2, St>:
  match fuel:
    case 0n:
      ss
    case 1n+k:
      match done:
        case True{}:
          ss
        case False{}:
          +xs1 = xs
          +ss1 = ss
          +free = F32.sub(space, used_space(xs1, ss1))
          +sumf = sum_factor(xs1, ss1, growing)
          +part = (free0 * sumf : F32)
          +free2 = Bool.pick(F32, (sumf < 1.0 : F32) && F32.is_lt(fabs(part), fabs(free)), part, free)
          +ss2 = distribute(xs1, ss1, growing, free2, sumf, sum_scaled(xs1, ss1))
          +ss3 = freeze(ss2, total_viol(ss2))
          flex_loop(k, all_frozen(ss3), xs1, ss3, growing, space, free0)

def targets(ss: List<&2, St>) -> List<&2, F32>:
  match ss:
    case Nil{}:
      Nil{}
    case Con{s, t}:
      match s:
        case St{target, frozen, viol}:
          target <> targets(t)

# One line's target main sizes. `space`: the container's inner main size.
def resolve(+xs: List<&2, FI>, +space: F32, +gap: F32) -> List<&2, F32>:
  +g = gaps(count(xs), gap)
  +sum = F32.add(sum_outer_hypo(xs), g)
  +growing = (sum < space : F32)
  +exact = Bool.not(growing) && Bool.not((sum > space : F32))
  +ss = init_st(xs, growing, exact)
  +free0 = F32.sub((space - g : F32), used_space(xs, ss))
  targets(flex_loop(U32.to_nat(U32.add(count(xs), 1)), all_frozen(ss), xs, ss, growing, (space - g : F32), free0))

# ---- the plan ------------------------------------------------------------------

def sum_f(xs: List<&2, F32>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{x, t}:
      F32.add(x, sum_f(t))

def sum_margins(xs: List<&2, FI>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      F32.add(margins_main(i), sum_margins(t))

# The main size an indefinite container takes: its max-content (the items'
# outer hypothetical sizes), but no more than the space it has.
def line_space(+c: FC, +xs: List<&2, FI>) -> F32:
  match c:
    case FC{col, rev, wrap, jc, ac, +main, cross, +limit, +mgap, cgap, +mmin, cmin, cmax}:
      Bool.pick(F32, (main < 0.0 : F32), clamp(F32.add(sum_outer_hypo(xs), gaps(count(xs), mgap)), mmin, limit), main)

def make_lines(counts: List<&2, U32>, +xs: List<&2, FI>, +c: FC) -> List<&2, Line>:
  match counts:
    case Nil{}:
      Nil{}
    case Con{+n, t}:
      +mine = take(U32.to_nat(n), xs)
      Line{n, resolve(mine, line_space(c, mine), c_mgap(c))} <> make_lines(t, drop(U32.to_nat(n), xs), c)

def line_used(l: Line, +gap: F32, +xs: List<&2, FI>) -> F32:
  match l:
    case Line{+n, +mains}:
      F32.add(F32.add(sum_f(mains), sum_margins(take(U32.to_nat(n), xs))), gaps(n, gap))

def max_used(ls: List<&2, Line>, +xs: List<&2, FI>, +gap: F32) -> F32:
  match ls:
    case Nil{}:
      0.0
    case Con{+l, t}:
      +n = line_n(l)
      fmax(line_used(l, gap, xs), max_used(t, drop(U32.to_nat(n), xs), gap))

def all_mains(ls: List<&2, Line>) -> List<&2, F32>:
  match ls:
    case Nil{}:
      Nil{}
    case Con{l, t}:
      List.append(&2, F32, line_mains(l), all_mains(t))

# The item's own cross size, clamped, and whether it stretches.

# The widest outer cross size on a line (9.4 step 8).
def line_cross(xs: List<&2, FI>, crosses: List<&2, F32>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match crosses:
        case Nil{}:
          0.0
        case Con{c, ct}:
          fmax(outer_cross(i, c), line_cross(t, ct))

def measured_crosses(xs: List<&2, FI>) -> List<&2, F32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      measured_cross(i) <> measured_crosses(t)

# Slots for the second layout. Row: the width is the target. Column: the
# height is the target, and a stretched item's width is its line's.
def slots_line(xs: List<&2, FI>, mains: List<&2, F32>, +col: Bool, +lc: F32) -> List<&2, Slot>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      match mains:
        case Nil{}:
          Nil{}
        case Con{+m, mt}:
          +cw = Bool.pick(U32, stretches(i), px_of(stretched(i, lc)), none())
          Bool.pick(Slot, col, Slot{cw, px_of(m)}, Slot{px_of(m), none()}) <> slots_line(t, mt, col, lc)

def slots_lines(ls: List<&2, Line>, +xs: List<&2, FI>, +c: FC) -> List<&2, Slot>:
  match ls:
    case Nil{}:
      Nil{}
    case Con{+l, t}:
      +n = U32.to_nat(line_n(l))
      +mine = take(n, xs)
      +lc = Bool.pick(F32, c_single(c), c_cross(c), line_cross(mine, measured_crosses(mine)))
      List.append(&2, Slot, slots_line(mine, line_mains(l), c_col(c), lc), slots_lines(t, drop(n, xs), c))

# Every box gets a slot, abs ones none/none, in document order.
def with_abs(all: List<&2, FI>, flowing: List<&2, Slot>) -> List<&2, Slot>:
  match all:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      match flowing:
        case Nil{}:
          Slot{none(), none()} <> with_abs(t, Nil{})
        case Con{+s, +st}:
          +a = is_abs(i)
          Bool.pick(Slot, a, Slot{none(), none()}, s) <> with_abs(t, Bool.pick(List<&2, Slot>, a, s <> st, st))

def counts_of(+xs: List<&2, FI>, c: FC) -> List<&2, U32>:
  match c:
    case FC{col, rev, +wrap, jc, ac, +main, cross, +limit, +mgap, cgap, mmin, cmin, cmax}:
      line_counts(xs, Bool.pick(F32, (main < 0.0 : F32), limit, main), mgap, Bool.not(U32.is_zero(wrap)), 0, 0.0)

def plan(+all: List<&2, FI>, +c: FC) -> Plan:
  +xs = in_flow(all)
  +ls = make_lines(counts_of(xs, c), xs, c)
  Plan{with_abs(all, slots_lines(ls, xs, c)), ls, max_used(ls, xs, c_mgap(c))}

# ---- 9.5 to 9.9 and 8: where each item goes -----------------------------------------

# Distribution of `free` over n things (justify-content, align-content):
# where the first starts, and the extra space between two. A negative free
# space turns space-between into start and space-around/evenly into center.
def lead(+al: U32, +free: F32, +n: U32) -> F32:
  +fn = U32.to_f32(n)
  +neg = (free < 0.0 : F32)
  Bool.pick(F32, U32.is_eq(al, 2), free,
    Bool.pick(F32, U32.is_eq(al, 3) || (neg && (U32.is_eq(al, 6) || U32.is_eq(al, 7))), (free / 2.0 : F32),
      Bool.pick(F32, U32.is_eq(al, 6), (free / (fn * 2.0 : F32) : F32),
        Bool.pick(F32, U32.is_eq(al, 7), (free / (fn + 1.0 : F32) : F32), 0.0))))

def between(+al: U32, +free: F32, +n: U32) -> F32:
  +fn = U32.to_f32(n)
  +neg = (free < 0.0 : F32)
  Bool.pick(F32, neg, 0.0,
    Bool.pick(F32, U32.is_eq(al, 5) && (n > 1 : U32), (free / (fn - 1.0 : F32) : F32),
      Bool.pick(F32, U32.is_eq(al, 6), (free / fn : F32),
        Bool.pick(F32, U32.is_eq(al, 7), (free / (fn + 1.0 : F32) : F32), 0.0))))

type LinePos is Data:
  LinePos{start: F32, size: F32}

def in_flow_f(all: List<&2, FI>, xs: List<&2, F32>) -> List<&2, F32>:
  match all:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      match xs:
        case Nil{}:
          Nil{}
        case Con{+x, xt}:
          +r = in_flow_f(t, xt)
          Bool.pick(List<&2, F32>, is_abs(i), r, x <> r)

def drop_f(+n: Nat, xs: List<&2, F32>) -> List<&2, F32>:
  match n:
    case 0n:
      xs
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{x, t}:
          drop_f(k, t)

def take_f(+n: Nat, xs: List<&2, F32>) -> List<&2, F32>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{x, t}:
          x <> take_f(k, t)

# Baseline alignment (9.4 step 8, 8.3): among a line's baseline items the
# one with the most room above its baseline sets where every baseline
# sits. `bls`: each item's first baseline from its border-box top. Only on
# a row; a column's baseline items align at the start.
def is_base(+i: FI, +ok: Bool) -> Bool:
  ok && U32.is_eq(item_align(i), 4)

def line_asc(xs: List<&2, FI>, bls: List<&2, F32>, +ok: Bool) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match bls:
        case Nil{}:
          0.0
        case Con{+b, bt}:
          fmax(Bool.pick(F32, is_base(i, ok), F32.add(b, item_cs(i)), 0.0), line_asc(t, bt, ok))

def line_desc(xs: List<&2, FI>, crosses: List<&2, F32>, bls: List<&2, F32>, +ok: Bool) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match crosses:
        case Nil{}:
          0.0
        case Con{+c, ct}:
          match bls:
            case Nil{}:
              0.0
            case Con{+b, bt}:
              fmax(Bool.pick(F32, is_base(i, ok), F32.sub(F32.sub(outer_cross(i, c), b), item_cs(i)), 0.0), line_desc(t, ct, bt, ok))

def line_plain(xs: List<&2, FI>, crosses: List<&2, F32>, +ok: Bool) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      match crosses:
        case Nil{}:
          0.0
        case Con{+c, ct}:
          fmax(Bool.pick(F32, is_base(i, ok), 0.0, outer_cross(i, c)), line_plain(t, ct, ok))

def line_cross_bl(+xs: List<&2, FI>, +crosses: List<&2, F32>, +bls: List<&2, F32>, +ok: Bool) -> F32:
  fmax(line_plain(xs, crosses, ok), F32.add(line_asc(xs, bls, ok), line_desc(xs, crosses, bls, ok)))

# Each line's cross size (9.4 steps 8 and 15).
def line_sizes(ls: List<&2, Line>, +xs: List<&2, FI>, +crosses: List<&2, F32>, +bls: List<&2, F32>, +ok: Bool, +single: Bool, +cross: F32) -> List<&2, F32>:
  match ls:
    case Nil{}:
      Nil{}
    case Con{+l, t}:
      +n = U32.to_nat(line_n(l))
      Bool.pick(F32, single, cross, line_cross_bl(take(n, xs), take_f(n, crosses), take_f(n, bls), ok)) <> line_sizes(t, drop(n, xs), drop_f(n, crosses), drop_f(n, bls), ok, single, cross)

def lines_n(ls: List<&2, F32>) -> U32:
  match ls:
    case Nil{}:
      0
    case Con{x, t}:
      U32.add(lines_n(t), 1)

# align-content (9.4 step 15, 9.6): where each line starts and its size.
def place_lines(ls: List<&2, F32>, +at: F32, +grow: F32, +gap: F32) -> List<&2, LinePos>:
  match ls:
    case Nil{}:
      Nil{}
    case Con{+x, t}:
      +size = (x + grow : F32)
      LinePos{at, size} <> place_lines(t, (((at + size : F32) + gap : F32)), grow, gap)

# The items of one line: main positions from justify-content, cross ones from
# align-self. Answers (main pos, main size, cross pos, cross size) per item,
# as four F32s in a row.
def place_items(xs: List<&2, FI>, mains: List<&2, F32>, crosses: List<&2, F32>, +bls: List<&2, F32>, +at: F32, +gap: F32, +ls: F32, +lc: F32, +wrev: Bool, +asc: F32, +ok: Bool) -> List<&2, F32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      match mains:
        case Nil{}:
          Nil{}
        case Con{+m, mt}:
          match crosses:
            case Nil{}:
              Nil{}
            case Con{+c0, ct}:
              +ms = item_ms(i)
              +size = Bool.pick(F32, stretches(i), stretched(i, lc), c0)
              +outer = outer_cross(i, size)
              +al = phys(item_align(i), wrev)
              +bl = f_head(bls)
              +off = Bool.pick(F32, is_base(i, ok), F32.sub((asc - bl : F32), item_cs(i)),
                Bool.pick(F32, U32.is_eq(al, 2), (lc - outer : F32), Bool.pick(F32, U32.is_eq(al, 3), ((lc - outer : F32) / 2.0 : F32), 0.0)))
              +next = F32.add(F32.add(((at + ms : F32) + m : F32), item_me(i)), gap)
              List.append(&2, F32, [(at + ms : F32), m, F32.add((ls + off : F32), item_cs(i)), size], place_items(t, mt, ct, f_tail(bls), next, gap, ls, lc, wrev, asc, ok))

def lines_place(ls: List<&2, Line>, lps: List<&2, LinePos>, +xs: List<&2, FI>, +crosses: List<&2, F32>, +bls: List<&2, F32>, +ok: Bool, +jc0: U32, +mgap: F32, +mm: F32, +rev: Bool, +wrev: Bool) -> List<&2, F32>:
  match ls:
    case Nil{}:
      Nil{}
    case Con{+l, t}:
      match lps:
        case Nil{}:
          Nil{}
        case Con{lp, lt}:
          match lp:
            case LinePos{+start, +size}:
              +n = U32.to_nat(line_n(l))
              +mine = take(n, xs)
              +free = F32.sub(mm, line_used(l, mgap, mine))
              # space-around and space-evenly fall back to safe center (CSS
              # Box Alignment 3, 5.3): items that overflow align at the start
              # of the writing mode, as Chrome does.
              +jc = phys(Bool.pick(U32, (free < 0.0 : F32) && (U32.is_eq(jc0, 6) || U32.is_eq(jc0, 7)), 9, jc0), rev)
              +cnt = line_n(l)
              List.append(&2, F32,
                place_items(mine, line_mains(l), take_f(n, crosses), take_f(n, bls), lead(jc, free, cnt), F32.add(mgap, between(jc, free, cnt)), start, size, wrev, line_asc(mine, take_f(n, bls), ok), ok),
                lines_place(t, lt, drop(n, xs), drop_f(n, crosses), drop_f(n, bls), ok, jc0, mgap, mm, rev, wrev))

# Four F32s per item -> one Pos, in page axes, mirrored for the reverse
# directions. `abs` items keep none(): their box is not moved.
def to_pos(all: List<&2, FI>, +fs: List<&2, F32>, +col: Bool, +rev: Bool, +wrev: Bool, +mm: F32, +cc: F32) -> List<&2, Pos>:
  match all:
    case Nil{}:
      Nil{}
    case Con{+i, t}:
      +mp = f_at(fs, 0n)
      +msz = f_at(fs, 1n)
      +cp = f_at(fs, 2n)
      +csz = f_at(fs, 3n)
      +mp2 = Bool.pick(F32, rev, ((mm - mp : F32) - msz : F32), mp)
      +cp2 = Bool.pick(F32, wrev, ((cc - cp : F32) - csz : F32), cp)
      +flowing = Bool.not(is_abs(i))
      +here = Bool.pick(Pos, col, Pos{px_of(cp2), px_of(mp2), px_of(csz), none()}, Pos{px_of(mp2), px_of(cp2), none(), px_of(csz)})
      Bool.pick(Pos, flowing, here, Pos{none(), none(), none(), none()}) <> to_pos(t, Bool.pick(List<&2, F32>, flowing, drop_f(4n, fs), fs), col, rev, wrev, mm, cc)


# The container's content size after layout, main then cross.
type Arranged is Data:
  Arranged{pos: +List<Pos>, main: F32, cross: F32}

# The arrangement before it is turned into boxes: four F32s per in-flow
# item (main pos, main size, cross pos, cross size), the content size, and
# the axes.
type Raw is Data:
  Raw{fs: +List<F32>, main: F32, cross: F32, col: Bool, rev: Bool, wrev: Bool}

# `crosses`: each box's cross size after the second layout (none for abs).
def arrange_raw(p: Plan, c: FC, +all: List<&2, FI>, +xs: List<&2, FI>, +crosses: List<&2, F32>, +bls: List<&2, F32>) -> Raw:
  match p:
    case Plan{slots, +ls, +used}:
      match c:
        case FC{+col, +rev, +wrap, +jc, +ac, +main, +cross, +limit, +mgap, +cgap, +mmin, +cmin, +cmax}:
          +definite = (cross >= 0.0 : F32)
          +multi = Bool.not(U32.is_zero(wrap))
          +single = Bool.not(multi)
          # 9.4 step 8 and 15: a single line is as tall as a definite
          # container, else its tallest item clamped by min/max cross size.
          +ok = Bool.not(col)
          +sizes0 = line_sizes(ls, xs, crosses, bls, ok, False{}, 0.0)
          +sizes = Bool.pick(List<&2, F32>, single, [Bool.pick(F32, definite, cross, clamp(sum_f(sizes0), cmin, cmax))], sizes0)
          +nl = lines_n(sizes)
          +total = F32.add(sum_f(sizes), gaps(nl, cgap))
          +cused = Bool.pick(F32, definite, cross, clamp(total, cmin, cmax))
          +cfree = Bool.pick(F32, multi, (cused - total : F32), 0.0)
          +ac1 = phys(ac, U32.is_eq(wrap, 2))
          +stretch = U32.is_zero(ac1) && (cfree > 0.0 : F32)
          +grow = Bool.pick(F32, stretch, (cfree / U32.to_f32(nl) : F32), 0.0)
          # align-content with less room than lines: space-* fall back to start.
          +ac2 = Bool.pick(U32, (cfree < 0.0 : F32) && (ac1 >= 5 : U32) && (ac1 <= 7 : U32), 1, ac1)
          +lps = place_lines(sizes, Bool.pick(F32, stretch, 0.0, lead(ac2, cfree, nl)), grow,
            F32.add(cgap, Bool.pick(F32, stretch, 0.0, between(ac2, cfree, nl))))
          +cc = cused
          +mm = Bool.pick(F32, (main < 0.0 : F32), fmax(used, mmin), main)
          Raw{lines_place(ls, lps, xs, crosses, bls, ok, jc, mgap, mm, rev, U32.is_eq(wrap, 2)), mm, cc, col, rev, U32.is_eq(wrap, 2)}

def arranged_of(+all: List<&2, FI>, r: Raw) -> Arranged:
  match r:
    case Raw{+fs, +mm, +cc, +col, +rev, +wrev}:
      Arranged{to_pos(all, fs, col, rev, wrev, mm, cc), mm, cc}

def arrange(+all: List<&2, FI>, +crosses0: List<&2, F32>, +bls0: List<&2, F32>, +p: Plan, +c: FC) -> Arranged:
  arranged_of(all, arrange_raw(p, c, all, in_flow(all), in_flow_f(all, crosses0), in_flow_f(all, bls0)))

# Four F32s per item (main pos, main size, cross pos, cross size) -> four
# in page axes (x, y, width, height), mirrored for the reverse directions,
# unrounded. Only in-flow items have them.
def boxes_f(n: Nat, +fs: List<&2, F32>, +col: Bool, +rev: Bool, +wrev: Bool, +mm: F32, +cc: F32) -> List<&2, F32>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      +mp = f_at(fs, 0n)
      +msz = f_at(fs, 1n)
      +cp = f_at(fs, 2n)
      +csz = f_at(fs, 3n)
      +mp2 = Bool.pick(F32, rev, ((mm - mp : F32) - msz : F32), mp)
      +cp2 = Bool.pick(F32, wrev, ((cc - cp : F32) - csz : F32), cp)
      +here = Bool.pick(List<&2, F32>, col, [cp2, mp2, csz, msz], [mp2, cp2, msz, csz])
      List.append(&2, F32, here, boxes_f(k, drop_f(4n, fs), col, rev, wrev, mm, cc))

# The arrangement in floating point: four F32s per in-flow item, its
# border box (x, y, width, height) relative to the container's content
# box, unrounded; then the container's content size, main and cross.
type ArrangedF is Data:
  ArrangedF{boxes: +List<F32>, main: F32, cross: F32}

def arranged_f_of(+n: Nat, r: Raw) -> ArrangedF:
  match r:
    case Raw{+fs, +mm, +cc, +col, +rev, +wrev}:
      ArrangedF{boxes_f(n, fs, col, rev, wrev, mm, cc), mm, cc}

# `arrange`, with every position and size kept as F32 (a caller that
# rounds the way a browser does, once, at the end).
def arrange_f(+all: List<&2, FI>, +crosses0: List<&2, F32>, +bls0: List<&2, F32>, +p: Plan, +c: FC) -> ArrangedF:
  +xs = in_flow(all)
  arranged_f_of(U32.to_nat(count(xs)), arrange_raw(p, c, all, xs, in_flow_f(all, crosses0), in_flow_f(all, bls0)))

def width_go(p: Plan, c: FC, +xs: List<&2, FI>) -> F32:
  match p:
    case Plan{slots, +ls, +used}:
      match c:
        case FC{+col, rev, wrap, jc, ac, main, cross, limit, mgap, +cgap, mmin, +cmin, +cmax}:
          +sizes = line_sizes(ls, xs, measured_crosses(xs), Nil{}, False{}, False{}, 0.0)
          Bool.pick(F32, col, clamp(F32.add(sum_f(sizes), gaps(lines_n(sizes), cgap)), cmin, cmax), used)

# The container's inner width when only its width is asked for (an item
# being measured): a row's longest line, a column's lines side by side.
# The items are not laid out a second time for it.
def width_only(+all: List<&2, FI>, +p: Plan, +c: FC) -> F32:
  width_go(p, c, in_flow(all))
