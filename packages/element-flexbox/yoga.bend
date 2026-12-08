import Base
import ./flex.bend as Flex

# A flexbox layout API shaped like Yoga's (github.com/facebook/yoga, MIT):
# YGNodeStyleSet* setters, a tree of nodes, YGNodeCalculateLayout and
# YGNodeLayoutGet*, in a functional style. Nodes are values: a style is
# built by setters, a node holds a style and its children, and
# `calculate_layout` answers a layout tree read by child paths.
#
#   +s = style_set_flex_direction(style_set_width(style(), 100.0), flex_direction_row())
#   +root = node(s, [node(style_set_flex_grow(style(), 1.0), [])])
#   +l = calculate_layout(root, undefined(), undefined())
#   layout_width(l, [0])                       # the first child's width: 100
#
# The arithmetic of CSS Flexbox 1 section 9 (lines, flexible lengths,
# alignment) is flex.bend's; this file is the recursive driver around it:
# for each container it measures the children, builds flex.bend's items and
# container, plans the lines, lays each child out again at its planned
# size, arranges them, and places the absolutely positioned children.
#
# Defaults are a browser's under Yoga's own test page (what Yoga's tests
# were generated from): every node is a flex container, flex-direction
# column, align-items stretch, align-content and justify-content
# flex-start, flex-shrink 0, box-sizing border-box, position relative.
# Sizes are CSS px as F32. Positions are relative to the parent's border
# box, and rounded as a browser reports them at a scale of 1: a left or top
# is the unrounded offset from the parent rounded, a width or height is the
# rounded right (bottom) edge minus the rounded left (top) edge, both on
# the page.
#
# Not modelled (a style that uses them is laid out without them):
# direction rtl, margin auto, aspect-ratio, display contents, grid, the
# order property, measure functions (leaf content such as text), the
# flex-basis keywords, position static's skipping of containing blocks (an
# absolutely positioned child of a static node is placed against that
# node), Yoga's errata and experimental features (Yoga's own switches),
# and the baseline of a second flex line. Min-content sizes are
# approximated from the items' own (a node with no children has none).
# A row's intrinsic width takes each item's content size, except that an
# item that cannot grow (or shrink, on a single line) to it keeps its flex
# base size; one Chrome result for a wrapping row with a percentage
# min-width differs from that rule.

# ---- values ---------------------------------------------------------------------

type Len is Data:
  LenAuto{}
  LenPt{v: F32}
  LenPct{v: F32}
  LenKw{k: U32}

type Prop is Data:
  Prop{k: U32, v: Len}

type YNode is Data:
  YNode{style: +List<Prop>, kids: +List<YNode>}

# The answer: a node's left, top, width and height, then its children's.
type YLayout is Data:
  YLayout{left: F32, top: F32, width: F32, height: F32, kids: +List<YLayout>}

# What a parent asks of a child: go (False: skip it), an imposed border-box
# width and height (negative: none), whether that height is definite for
# the child's own children's percentages (CSS Flexbox 1, 9.8), the
# containing block's inner width and height for percentages (negative:
# indefinite), and the space available.
type Req is Data:
  Req{go: Bool, w: F32, h: F32, dh: Bool, cbw: F32, cbh: F32, aw: F32, ah: F32}

# A laid-out node before rounding: position in its parent's border box,
# size, first baseline from its top, its content's size (for the automatic
# minimum size), and its children.
type YBox is Data:
  YBox{x: F32, y: F32, w: F32, h: F32, bl: F32, cw: F32, ch: F32, kids: +List<YBox>}

def neg1() -> F32:
  (0.0 - 1.0 : F32)

def undefined() -> F32:
  (0.0 - 1.0 : F32)

def no_bl() -> F32:
  (0.0 - 1000000000.0 : F32)

# ---- enums (the values Yoga's enums name) ------------------------------------------

def flex_direction_column() -> U32:
  0

def flex_direction_column_reverse() -> U32:
  1

def flex_direction_row() -> U32:
  2

def flex_direction_row_reverse() -> U32:
  3

# Alignment, for justify-content, align-items, align-self, align-content.
def align_stretch() -> U32:
  0

def align_flex_start() -> U32:
  1

def align_flex_end() -> U32:
  2

def align_center() -> U32:
  3

def align_baseline() -> U32:
  4

def align_space_between() -> U32:
  5

def align_space_around() -> U32:
  6

def align_space_evenly() -> U32:
  7

def align_auto() -> U32:
  8

def align_start() -> U32:
  9

def align_end() -> U32:
  10

def justify_flex_start() -> U32:
  1

def justify_flex_end() -> U32:
  2

def justify_center() -> U32:
  3

def justify_space_between() -> U32:
  5

def justify_space_around() -> U32:
  6

def justify_space_evenly() -> U32:
  7

def justify_start() -> U32:
  9

def justify_end() -> U32:
  10

def wrap_no_wrap() -> U32:
  0

def wrap_wrap() -> U32:
  1

def wrap_wrap_reverse() -> U32:
  2

def edge_left() -> U32:
  0

def edge_top() -> U32:
  1

def edge_right() -> U32:
  2

def edge_bottom() -> U32:
  3

def edge_start() -> U32:
  4

def edge_end() -> U32:
  5

def edge_horizontal() -> U32:
  6

def edge_vertical() -> U32:
  7

def edge_all() -> U32:
  8

def gutter_column() -> U32:
  0

def gutter_row() -> U32:
  1

def gutter_all() -> U32:
  2

def position_type_static() -> U32:
  0

def position_type_relative() -> U32:
  1

def position_type_absolute() -> U32:
  2

def display_flex() -> U32:
  0

def display_none() -> U32:
  1

def overflow_visible() -> U32:
  0

def overflow_hidden() -> U32:
  1

def overflow_scroll() -> U32:
  2

def box_sizing_border_box() -> U32:
  0

def box_sizing_content_box() -> U32:
  1

# ---- style --------------------------------------------------------------------------

# A style is a list of properties, the newest first. Keys: 1 flex-direction,
# 2 justify-content, 3 align-items, 4 align-self, 5 align-content,
# 6 flex-wrap, 7 flex-grow, 8 flex-shrink, 9 flex-basis, 10 width,
# 11 height, 12 min-width, 13 min-height, 14 max-width, 15 max-height,
# 16 position type, 17 display, 18 overflow, 19 box-sizing; per edge
# (+ edge): 32 margin, 48 padding, 64 border, 80 position (insets); per
# gutter: 96 gap.
def style() -> List<&2, Prop>:
  Nil{}

def put(s: List<&2, Prop>, +k: U32, v: Len) -> List<&2, Prop>:
  Prop{k, v} <> s

def node(style: List<&2, Prop>, kids: List<&2, YNode>) -> YNode:
  YNode{style, kids}

def style_set_flex_direction(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 1, LenKw{v})

def style_set_justify_content(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 2, LenKw{v})

def style_set_align_items(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 3, LenKw{v})

def style_set_align_self(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 4, LenKw{v})

def style_set_align_content(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 5, LenKw{v})

def style_set_flex_wrap(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 6, LenKw{v})

def style_set_flex_grow(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 7, LenPt{v})

def style_set_flex_shrink(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 8, LenPt{v})

def style_set_flex_basis(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 9, LenPt{v})

def style_set_flex_basis_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 9, LenPct{v})

def style_set_flex_basis_auto(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 9, LenAuto{})

def style_set_width(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 10, LenPt{v})

def style_set_width_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 10, LenPct{v})

def style_set_width_auto(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 10, LenAuto{})

def style_set_height(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 11, LenPt{v})

def style_set_height_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 11, LenPct{v})

def style_set_height_auto(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 11, LenAuto{})

def style_set_min_width(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 12, LenPt{v})

def style_set_min_width_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 12, LenPct{v})

def style_set_min_height(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 13, LenPt{v})

def style_set_min_height_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 13, LenPct{v})

def style_set_max_width(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 14, LenPt{v})

def style_set_max_width_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 14, LenPct{v})

def style_set_max_height(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 15, LenPt{v})

def style_set_max_height_percent(s: List<&2, Prop>, +v: F32) -> List<&2, Prop>:
  put(s, 15, LenPct{v})

def style_set_position_type(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 16, LenKw{v})

def style_set_display(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 17, LenKw{v})

def style_set_overflow(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 18, LenKw{v})

def style_set_box_sizing(s: List<&2, Prop>, +v: U32) -> List<&2, Prop>:
  put(s, 19, LenKw{v})

def style_set_margin(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (32 + e : U32), LenPt{v})

def style_set_margin_percent(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (32 + e : U32), LenPct{v})

def style_set_padding(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (48 + e : U32), LenPt{v})

def style_set_padding_percent(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (48 + e : U32), LenPct{v})

def style_set_border(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (64 + e : U32), LenPt{v})

def style_set_position(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (80 + e : U32), LenPt{v})

def style_set_position_percent(s: List<&2, Prop>, +e: U32, +v: F32) -> List<&2, Prop>:
  put(s, (80 + e : U32), LenPct{v})

# An inset set to auto on one edge: it stops the less specific edges
# (horizontal, all) from applying there.
def style_set_position_auto(s: List<&2, Prop>, +e: U32) -> List<&2, Prop>:
  put(s, (80 + e : U32), LenKw{0})

# width/height: max-content, fit-content and stretch (CSS Sizing 3, 4).
def style_set_width_max_content(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 10, LenKw{1})

def style_set_width_fit_content(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 10, LenKw{2})

def style_set_width_stretch(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 10, LenKw{3})

def style_set_height_max_content(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 11, LenKw{1})

def style_set_height_fit_content(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 11, LenKw{2})

def style_set_height_stretch(s: List<&2, Prop>) -> List<&2, Prop>:
  put(s, 11, LenKw{3})

def style_set_gap(s: List<&2, Prop>, +g: U32, +v: F32) -> List<&2, Prop>:
  put(s, (96 + g : U32), LenPt{v})

def style_set_gap_percent(s: List<&2, Prop>, +g: U32, +v: F32) -> List<&2, Prop>:
  put(s, (96 + g : U32), LenPct{v})

# ---- reading a style -------------------------------------------------------------------

# The newest value of property k: `acc` holds the first one met (found).
def seek(s: List<&2, Prop>, +k: U32, +acc: Len, +found: Bool) -> Len:
  match s:
    case Nil{}:
      acc
    case Con{p, t}:
      match p:
        case Prop{+pk, +v}:
          +hit = Bool.not(found) && U32.is_eq(pk, k)
          seek(t, k, Bool.pick(Len, hit, v, acc), found || hit)

def get(s: List<&2, Prop>, +k: U32) -> Len:
  seek(s, k, LenAuto{}, False{})

def kw_of(l: Len, +d: U32) -> U32:
  match l:
    case LenAuto{}:
      d
    case LenPt{v}:
      d
    case LenPct{v}:
      d
    case LenKw{k}:
      k

def kw(+s: List<&2, Prop>, +k: U32, +d: U32) -> U32:
  kw_of(get(s, k), d)

def num_of(l: Len, +d: F32) -> F32:
  match l:
    case LenAuto{}:
      d
    case LenPt{v}:
      v
    case LenPct{v}:
      d
    case LenKw{k}:
      d

def num(+s: List<&2, Prop>, +k: U32, +d: F32) -> F32:
  num_of(get(s, k), d)

def is_set(l: Len) -> Bool:
  match l:
    case LenAuto{}:
      False{}
    case LenPt{v}:
      True{}
    case LenPct{v}:
      True{}
    case LenKw{k}:
      True{}

# A length or a percentage (an inset that applies; auto does not).
def is_len(l: Len) -> Bool:
  match l:
    case LenAuto{}:
      False{}
    case LenPt{v}:
      True{}
    case LenPct{v}:
      True{}
    case LenKw{k}:
      False{}

def or_len(a: Len, +b: Len) -> Len:
  match a:
    case LenAuto{}:
      b
    case LenPt{v}:
      LenPt{v}
    case LenPct{v}:
      LenPct{v}
    case LenKw{k}:
      LenKw{k}

# A length in px: a percentage of `basis` (d when the basis is indefinite).
def res(l: Len, +basis: F32, +d: F32) -> F32:
  match l:
    case LenAuto{}:
      d
    case LenPt{v}:
      v
    case LenPct{+v}:
      Bool.pick(F32, (basis >= 0.0 : F32), ((v * basis : F32) / 100.0 : F32), d)
    case LenKw{k}:
      d

# One physical side (0 left, 1 top, 2 right, 3 bottom) of an edge property:
# start/end first (left to right: start is left), then the side, then
# horizontal/vertical, then all.
def edge(+s: List<&2, Prop>, +base: U32, +side: U32) -> Len:
  +hv = Bool.pick(U32, U32.is_eq(side, 0) || U32.is_eq(side, 2), 6, 7)
  +first = Bool.pick(U32, U32.is_eq(side, 0), 4, Bool.pick(U32, U32.is_eq(side, 2), 5, side))
  or_len(get(s, (base + first : U32)), or_len(get(s, (base + side : U32)), or_len(get(s, (base + hv : U32)), get(s, (base + 8 : U32)))))

def edge_px(+s: List<&2, Prop>, +base: U32, +side: U32, +basis: F32) -> F32:
  res(edge(s, base, side), basis, 0.0)

# Padding and border on one side (padding percentages: of the containing
# block's width).
def pb_side(+s: List<&2, Prop>, +side: U32, +cbw: F32) -> F32:
  (edge_px(s, 48, side, cbw) + edge_px(s, 64, side, neg1()) : F32)

def pb_x(+s: List<&2, Prop>, +cbw: F32) -> F32:
  (pb_side(s, 0, cbw) + pb_side(s, 2, cbw) : F32)

def pb_y(+s: List<&2, Prop>, +cbw: F32) -> F32:
  (pb_side(s, 1, cbw) + pb_side(s, 3, cbw) : F32)

def margin_x(+s: List<&2, Prop>, +cbw: F32) -> F32:
  (edge_px(s, 32, 0, cbw) + edge_px(s, 32, 2, cbw) : F32)

def margin_y(+s: List<&2, Prop>, +cbw: F32) -> F32:
  (edge_px(s, 32, 1, cbw) + edge_px(s, 32, 3, cbw) : F32)

def content_box(+s: List<&2, Prop>) -> Bool:
  U32.is_eq(kw(s, 19, 0), 1)

# A size property as a border-box size, or -1 when it is auto or a
# percentage of an indefinite size.
def spec(+s: List<&2, Prop>, +k: U32, +basis: F32, +pb: F32) -> F32:
  +v = res(get(s, k), basis, neg1())
  Bool.pick(F32, (v < 0.0 : F32), neg1(), Bool.pick(F32, content_box(s), (v + pb : F32), v))

def spec_min(+s: List<&2, Prop>, +k: U32, +basis: F32, +pb: F32) -> F32:
  Flex.fmax(0.0, spec(s, k, basis, pb))

def spec_max(+s: List<&2, Prop>, +k: U32, +basis: F32, +pb: F32) -> F32:
  +v = spec(s, k, basis, pb)
  Bool.pick(F32, (v < 0.0 : F32), Flex.inf(), v)

# 0 in flow, 1 absolutely positioned, 2 display none.
def kind(+s: List<&2, Prop>) -> U32:
  Bool.pick(U32, U32.is_eq(kw(s, 17, 0), 1), 2, Bool.pick(U32, U32.is_eq(kw(s, 16, 1), 2), 1, 0))

def self_align(+s: List<&2, Prop>, +ai: U32) -> U32:
  +a = kw(s, 4, 8)
  Bool.pick(U32, U32.is_eq(a, 8), ai, a)

def gap_of(+s: List<&2, Prop>, +g: U32, +basis: F32) -> F32:
  Flex.fmax(0.0, res(or_len(get(s, (96 + g : U32)), get(s, 98)), basis, 0.0))

# ---- boxes ----------------------------------------------------------------------------

def zeros(ns: List<&2, YNode>) -> List<&2, YBox>:
  match ns:
    case Nil{}:
      Nil{}
    case Con{n, t}:
      match n:
        case YNode{st, kids}:
          YBox{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, zeros(kids)} <> zeros(t)

def box_y(b: YBox) -> F32:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      y

def box_w(b: YBox) -> F32:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      w

def box_h(b: YBox) -> F32:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      h

def box_bl(b: YBox) -> F32:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      bl

def box_cw(b: YBox) -> F32:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      cw

def box_ch(b: YBox) -> F32:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      ch

def moved(b: YBox, +nx: F32, +ny: F32) -> YBox:
  match b:
    case YBox{x, y, w, h, bl, cw, ch, kids}:
      YBox{nx, ny, w, h, bl, cw, ch, kids}

def zero_box() -> YBox:
  YBox{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, Nil{}}

# ---- what a container asks of its children ----------------------------------------------

# Pass 1, measuring: each in-flow child at its own size, except that a
# single-line column stretches an auto-width child to its width (its
# content's height can depend on it). A row's children are measured at
# their max-content width (their flex base size), a column's fit the room.
def mreqs(ks: List<&2, YNode>, +col_str: Bool, +row: Bool, +iw: F32, +ih: F32, +aw: F32, +ah: F32, +ai: U32) -> List<&2, Req>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          +mx = margin_x(st, iw)
          +my = margin_y(st, iw)
          +str = U32.is_zero(self_align(st, ai))
          +sw = Bool.pick(F32, col_str && (iw >= 0.0 : F32) && str && Bool.not(is_set(get(st, 10))), (iw - mx : F32), neg1())
          +avw = Bool.pick(F32, row, Flex.inf(), Bool.pick(F32, (iw >= 0.0 : F32), (iw - mx : F32), (aw - mx : F32)))
          +avh = Bool.pick(F32, (ih >= 0.0 : F32), (ih - my : F32), ah)
          Req{U32.is_zero(kind(st)), sw, neg1(), False{}, iw, ih, avw, avh} <> mreqs(t, col_str, row, iw, ih, aw, ah, ai)

# One in-flow child as a flex item (CSS Flexbox 1, 9.2 step 3, 4.5): its
# flex base size, used min and max main sizes, margins, and cross facts.
# `m`: its measured box. iw/ih: the container's inner size (or -1).
def fi_of(+st: List<&2, Prop>, m: YBox, +col: Bool, +rev: Bool, +wrev: Bool, +iw: F32, +ih: F32, +ai: U32) -> Flex.FI:
  +m2 = m
  +pbx = pb_x(st, iw)
  +pby = pb_y(st, iw)
  +pmain = Bool.pick(F32, col, pby, pbx)
  +pcross = Bool.pick(F32, col, pbx, pby)
  +imain = Bool.pick(F32, col, ih, iw)
  +icross = Bool.pick(F32, col, iw, ih)
  +kmain = Bool.pick(U32, col, 11, 10)
  +kcross = Bool.pick(U32, col, 10, 11)
  +mspec = spec(st, kmain, imain, pmain)
  +cspec = spec(st, kcross, icross, pcross)
  +bv = res(get(st, 9), imain, neg1())
  +bval = Bool.pick(F32, content_box(st), (bv + pmain : F32), bv)
  +meas_main = Bool.pick(F32, col, box_h(m2), box_w(m2))
  +meas_cross = Bool.pick(F32, col, box_w(m2), box_h(m2))
  +content_main = Bool.pick(F32, col, box_ch(m2), box_cw(m2))
  +base = Bool.pick(F32, (bv >= 0.0 : F32), bval, Bool.pick(F32, (mspec >= 0.0 : F32), mspec, meas_main))
  +maxm = spec_max(st, Bool.pick(U32, col, 15, 14), imain, pmain)
  +minspec = spec(st, Bool.pick(U32, col, 13, 12), imain, pmain)
  +clip = Bool.not(U32.is_zero(kw(st, 18, 0)))
  +auto_min = Bool.pick(F32, clip, 0.0, Flex.fmin(Bool.pick(F32, (mspec >= 0.0 : F32), Flex.fmin(mspec, content_main), content_main), maxm))
  +minm = Flex.fmax(pmain, Bool.pick(F32, is_set(get(st, Bool.pick(U32, col, 13, 12))), Flex.fmax(0.0, minspec), auto_min))
  +ml = edge_px(st, 32, 0, iw)
  +mr = edge_px(st, 32, 2, iw)
  +mt = edge_px(st, 32, 1, iw)
  +mb = edge_px(st, 32, 3, iw)
  Flex.FI{
    False{}, base, minm, maxm, num(st, 7, 0.0), num(st, 8, 0.0), pmain,
    Bool.pick(F32, rev, Bool.pick(F32, col, mb, mr), Bool.pick(F32, col, mt, ml)), Bool.pick(F32, rev, Bool.pick(F32, col, mt, ml), Bool.pick(F32, col, mb, mr)),
    meas_cross, is_set(get(st, kcross)),
    Flex.fmax(pcross, spec_min(st, Bool.pick(U32, col, 12, 13), icross, pcross)),
    spec_max(st, Bool.pick(U32, col, 14, 15), icross, pcross),
    Bool.pick(F32, wrev, Bool.pick(F32, col, mr, mb), Bool.pick(F32, col, ml, mt)), Bool.pick(F32, wrev, Bool.pick(F32, col, ml, mt), Bool.pick(F32, col, mr, mb)),
    self_align(st, ai)
  }

def fis(ks: List<&2, YNode>, ms: List<&2, YBox>, +col: Bool, +rev: Bool, +wrev: Bool, +iw: F32, +ih: F32, +ai: U32) -> List<&2, Flex.FI>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ms:
            case Nil{}:
              Nil{}
            case Con{m, mt}:
              +rest = fis(t, mt, col, rev, wrev, iw, ih, ai)
              Bool.pick(List<&2, Flex.FI>, U32.is_zero(kind(st)), fi_of(st, m, col, rev, wrev, iw, ih, ai) <> rest, rest)

def fi_dummy() -> Flex.FI:
  Flex.FI{False{}, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, True{}, 0.0, 0.0, 0.0, 0.0, 1}

def fi_head(xs: List<&2, Flex.FI>) -> Flex.FI:
  match xs:
    case Nil{}:
      fi_dummy()
    case Con{x, t}:
      x

def fi_tail(xs: List<&2, Flex.FI>) -> List<&2, Flex.FI>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{x, t}:
      t

# Pass 2: each in-flow child at its planned main size; a stretched child of
# a single line with a definite cross size at its stretched size.
def p2reqs(ks: List<&2, YNode>, +xs: List<&2, Flex.FI>, +mains: List<&2, F32>, +col: Bool, +lc: F32, +iw: F32, +ih: F32, +aw: F32, +ah: F32) -> List<&2, Req>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          +flow = U32.is_zero(kind(st))
          +fi = fi_head(xs)
          +m = Flex.f_head(mains)
          +cr = Bool.pick(F32, (lc >= 0.0 : F32) && Flex.stretches(fi), Flex.stretched(fi, lc), neg1())
          Req{flow, Bool.pick(F32, col, cr, m), Bool.pick(F32, col, m, cr), Bool.pick(Bool, col, (ih >= 0.0 : F32), True{}), iw, ih, aw, ah} <>
            p2reqs(t, Bool.pick(List<&2, Flex.FI>, flow, fi_tail(xs), xs), Bool.pick(List<&2, F32>, flow, Flex.f_tail(mains), mains), col, lc, iw, ih, aw, ah)

def crosses(ks: List<&2, YNode>, ps: List<&2, YBox>, +col: Bool) -> List<&2, F32>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ps:
            case Nil{}:
              Nil{}
            case Con{+p, pt}:
              +rest = crosses(t, pt, col)
              Bool.pick(List<&2, F32>, U32.is_zero(kind(st)), Bool.pick(F32, col, box_w(p), box_h(p)) <> rest, rest)

def baselines(ks: List<&2, YNode>, ps: List<&2, YBox>) -> List<&2, F32>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ps:
            case Nil{}:
              Nil{}
            case Con{+p, pt}:
              +rest = baselines(t, pt)
              Bool.pick(List<&2, F32>, U32.is_zero(kind(st)), box_bl(p) <> rest, rest)

# Pass 3: each in-flow child at its arranged size; each absolutely
# positioned one against the padding box (pw x ph): its size, or the room
# between two opposite insets, or its content's. An in-flow child's height
# is definite in a column whose height is (9.8 rule 2), and when it is
# stretched in a row (rules 1 and 3). ih: the inner height for percentages.
def p3reqs(ks: List<&2, YNode>, +xs: List<&2, Flex.FI>, +bx: List<&2, F32>, +col: Bool, +iwf: F32, +ih: F32, +pw: F32, +ph: F32) -> List<&2, Req>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          +kd = kind(st)
          +flow = U32.is_zero(kd)
          +l = edge(st, 80, 0)
          +r = edge(st, 80, 2)
          +tp = edge(st, 80, 1)
          +bt = edge(st, 80, 3)
          +mx = margin_x(st, pw)
          +my = margin_y(st, pw)
          +sw = spec(st, 10, pw, pb_x(st, pw))
          +sh = spec(st, 11, ph, pb_y(st, pw))
          +roomw = Flex.fmax(0.0, (((pw - res(l, pw, 0.0) : F32) - res(r, pw, 0.0) : F32) - mx : F32))
          +roomh = Flex.fmax(0.0, (((ph - res(tp, ph, 0.0) : F32) - res(bt, ph, 0.0) : F32) - my : F32))
          +aw_ = Bool.pick(F32, (sw >= 0.0 : F32), sw, Bool.pick(F32, is_len(l) && is_len(r), roomw, neg1()))
          +ah_ = Bool.pick(F32, (sh >= 0.0 : F32), sh, Bool.pick(F32, is_len(tp) && is_len(bt), roomh, neg1()))
          +fw = Flex.f_at(bx, 2n)
          +fh = Flex.f_at(bx, 3n)
          +dh = Bool.pick(Bool, col, (ih >= 0.0 : F32), Flex.stretches(fi_head(xs)))
          +rq = Bool.pick(Req, flow, Req{True{}, fw, fh, dh, iwf, ih, fw, fh}, Req{U32.is_eq(kd, 1), aw_, ah_, True{}, pw, ph, roomw, roomh})
          rq <> p3reqs(t, Bool.pick(List<&2, Flex.FI>, flow, fi_tail(xs), xs), Bool.pick(List<&2, F32>, flow, Flex.drop_f(4n, bx), bx), col, iwf, ih, pw, ph)

# Where an absolutely positioned child with no inset on an axis sits (CSS
# Flexbox 1, 4.1: as if it were the sole item): `c` the alignment code,
# `flip` the axis reversed, `free` the room left.
def static_off(+c: U32, +flip: Bool, +free: F32) -> F32:
  +center = U32.is_eq(c, 3) || U32.is_eq(c, 6) || U32.is_eq(c, 7)
  +startish = U32.is_eq(c, 0) || U32.is_eq(c, 1) || U32.is_eq(c, 4) || U32.is_eq(c, 5) || U32.is_eq(c, 8)
  +endish = U32.is_eq(c, 10) || (U32.is_eq(c, 2) && Bool.not(flip)) || (startish && flip)
  Bool.pick(F32, center, (free / 2.0 : F32), Bool.pick(F32, endish, free, 0.0))

# One side's position for an absolutely positioned child: from the start
# inset, else from the end inset, else its static position.
def abs_at(+lo: Len, +hi: Len, +basis: F32, +b0: F32, +outer: F32, +m0: F32, +m1: F32, +size: F32, +stat: F32) -> F32:
  Bool.pick(F32, is_len(lo), ((b0 + res(lo, basis, 0.0) : F32) + m0 : F32),
    Bool.pick(F32, is_len(hi), ((((outer - res(hi, basis, 0.0) : F32) - m1 : F32) - size : F32)), stat))

# A relative offset: the start inset, else minus the end inset.
def rel(+lo: Len, +hi: Len, +basis: F32) -> F32:
  Bool.pick(F32, is_len(lo), res(lo, basis, 0.0), Bool.pick(F32, is_len(hi), (0.0 - res(hi, basis, 0.0) : F32), 0.0))

# Every child at its place: in-flow ones where the arrangement put them,
# moved by their relative offsets; absolutely positioned ones by their
# insets or static position. g: ox oy (content box origin), iw ih (inner
# size), w h (border box), b0 b1 (left and right border), t0 t1 (top and
# bottom border).
def place(ks: List<&2, YNode>, ps: List<&2, YBox>, +bx: List<&2, F32>, +ox: F32, +oy: F32, +iw: F32, +ih: F32, +w: F32, +h: F32, +b0: F32, +b1: F32, +t0: F32, +t1: F32, +col: Bool, +rev: Bool, +wrev: Bool, +jc: U32, +ai: U32) -> List<&2, YBox>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ps:
            case Nil{}:
              Nil{}
            case Con{+p, pt}:
              +kd = kind(st)
              +flow = U32.is_zero(kd)
              +pw = ((w - b0 : F32) - b1 : F32)
              +ph = ((h - t0 : F32) - t1 : F32)
              +l = edge(st, 80, 0)
              +r = edge(st, 80, 2)
              +tp = edge(st, 80, 1)
              +bt = edge(st, 80, 3)
              +fx = F32.add((ox + Flex.f_at(bx, 0n) : F32), Bool.pick(F32, U32.is_zero(kw(st, 16, 1)), 0.0, rel(l, r, iw)))
              +fy = F32.add((oy + Flex.f_at(bx, 1n) : F32), Bool.pick(F32, U32.is_zero(kw(st, 16, 1)), 0.0, rel(tp, bt, ih)))
              +cwid = box_w(p)
              +chgt = box_h(p)
              +ml = edge_px(st, 32, 0, pw)
              +mr = edge_px(st, 32, 2, pw)
              +mt = edge_px(st, 32, 1, pw)
              +mb = edge_px(st, 32, 3, pw)
              +freew = (((iw - cwid : F32) - ml : F32) - mr : F32)
              +freeh = (((ih - chgt : F32) - mt : F32) - mb : F32)
              +al = self_align(st, ai)
              +sx = F32.add((ox + Bool.pick(F32, col, static_off(al, wrev, freew), static_off(jc, rev, freew)) : F32), ml)
              +sy = F32.add((oy + Bool.pick(F32, col, static_off(jc, rev, freeh), static_off(al, wrev, freeh)) : F32), mt)
              +ax = abs_at(l, r, pw, b0, (w - b1 : F32), ml, mr, cwid, sx)
              +ay = abs_at(tp, bt, ph, t0, (h - t1 : F32), mt, mb, chgt, sy)
              +x = Bool.pick(F32, flow, fx, Bool.pick(F32, U32.is_eq(kd, 1), ax, 0.0))
              +y = Bool.pick(F32, flow, fy, Bool.pick(F32, U32.is_eq(kd, 1), ay, 0.0))
              moved(p, x, y) <> place(t, pt, Bool.pick(List<&2, F32>, flow, Flex.drop_f(4n, bx), bx), ox, oy, iw, ih, w, h, b0, b1, t0, t1, col, rev, wrev, jc, ai)

# The first baseline among the first n in-flow children: of one aligned by
# baseline (only_base), else of any; no_bl() when there is none.
def first_bl(ks: List<&2, YNode>, ps: List<&2, YBox>, +n: U32, +only_base: Bool, +ai: U32) -> F32:
  match ks:
    case Nil{}:
      no_bl()
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ps:
            case Nil{}:
              no_bl()
            case Con{+p, pt}:
              +flow = U32.is_zero(kind(st))
              +hit = flow && (n > 0 : U32) && (Bool.not(only_base) || U32.is_eq(self_align(st, ai), 4))
              +rest = first_bl(t, pt, Bool.pick(U32, flow && (n > 0 : U32), (n - 1 : U32), n), only_base, ai)
              Bool.pick(F32, hit, (box_y(p) + box_bl(p) : F32), rest)

# Each in-flow child's content size on the main axis: its min-content
# size (want_min; its size when one is specified), or its max-content size
# (as measured).
def intrinsic(ks: List<&2, YNode>, ps: List<&2, YBox>, +col: Bool, +iw: F32, +ih: F32, +want_min: Bool) -> List<&2, F32>:
  match ks:
    case Nil{}:
      Nil{}
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ps:
            case Nil{}:
              Nil{}
            case Con{+p, pt}:
              +rest = intrinsic(t, pt, col, iw, ih, want_min)
              +ms = Bool.pick(F32, col, spec(st, 11, ih, pb_y(st, iw)), spec(st, 10, iw, pb_x(st, iw)))
              +mn = Bool.pick(F32, (ms >= 0.0 : F32), ms, Bool.pick(F32, col, box_ch(p), box_cw(p)))
              +v = Bool.pick(F32, want_min, mn, Bool.pick(F32, col, box_h(p), box_w(p)))
              Bool.pick(List<&2, F32>, U32.is_zero(kind(st)), v <> rest, rest)

# A column's min-content width: its widest in-flow child's min-content
# width (its width when one is specified), with margins.
def cross_min(ks: List<&2, YNode>, ps: List<&2, YBox>, +iw: F32) -> F32:
  match ks:
    case Nil{}:
      0.0
    case Con{k, t}:
      match k:
        case YNode{+st, kids}:
          match ps:
            case Nil{}:
              0.0
            case Con{+p, pt}:
              +rest = cross_min(t, pt, iw)
              +sw = spec(st, 10, iw, pb_x(st, iw))
              +v = (Bool.pick(F32, (sw >= 0.0 : F32), sw, box_cw(p)) + margin_x(st, iw) : F32)
              Bool.pick(F32, U32.is_zero(kind(st)), Flex.fmax(v, rest), rest)

# An item's contribution to its row's intrinsic width, as Chrome takes it:
# its content size `c`, except that an item that cannot grow (or shrink)
# to it stays at its flex base size (none shrinks on a multi-line row);
# then clamped, with its margins.
def contrib(i: Flex.FI, +c: F32, +multi: Bool) -> F32:
  match i:
    case Flex.FI{abs, +base, +minm, +maxm, +grow, +shrink, pmain, +ms, +me, cross, cfixed, minc, maxc, cs, ce, align}:
      +v = Bool.pick(F32, (c > base : F32), Bool.pick(F32, (grow > 0.0 : F32), c, base), Bool.pick(F32, (shrink > 0.0 : F32) && Bool.not(multi), c, base))
      ((Flex.clamp(v, minm, maxm) + ms : F32) + me : F32)

def sum_contrib(xs: List<&2, Flex.FI>, +cs: List<&2, F32>, +multi: Bool) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      F32.add(contrib(i, Flex.f_head(cs), multi), sum_contrib(t, Flex.f_tail(cs), multi))

def max_contrib(xs: List<&2, Flex.FI>, +cs: List<&2, F32>, +multi: Bool) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+i, t}:
      Flex.fmax(contrib(i, Flex.f_head(cs), multi), max_contrib(t, Flex.f_tail(cs), multi))

def plan_mains(p: Flex.Plan) -> List<&2, F32>:
  match p:
    case Flex.Plan{slots, lines, main}:
      Flex.all_mains(lines)

def first_line_n(ls: List<&2, Flex.Line>) -> U32:
  match ls:
    case Nil{}:
      0
    case Con{l, t}:
      Flex.line_n(l)

def plan_first_n(p: Flex.Plan) -> U32:
  match p:
    case Flex.Plan{slots, lines, main}:
      first_line_n(lines)

def af_boxes(a: Flex.ArrangedF) -> List<&2, F32>:
  match a:
    case Flex.ArrangedF{boxes, main, cross}:
      boxes

def af_cross(a: Flex.ArrangedF) -> F32:
  match a:
    case Flex.ArrangedF{boxes, main, cross}:
      cross

def mk_fc(+col: Bool, +rev: Bool, +wrap: U32, +jc: U32, +ac: U32, +main: F32, +cross: F32, +limit: F32, +mgap: F32, +cgap: F32, +mmin: F32, +cmin: F32, +cmax: F32) -> Flex.FC:
  Flex.FC{col, rev, wrap, jc, ac, main, cross, limit, mgap, cgap, mmin, cmin, cmax}

# ---- the driver ---------------------------------------------------------------------------

# Lays out each node at what its request asks. The one recursive layout
# def: a container lays its children out three times (measure, at the
# planned sizes, at the arranged sizes), each a call on its children list.
def lay(ns: List<&2, YNode>, rs: List<&2, Req>) -> List<&2, YBox>:
  match ns:
    case Nil{}:
      Nil{}
    case Con{n, nt}:
      match n:
        case YNode{+st, +kids}:
          match rs:
            case Nil{}:
              Nil{}
            case Con{r, rt}:
              match r:
                case Req{go, +rw, +rh, +dh, +cbw, +cbh, +aw, +ah}:
                  match go:
                    case False{}:
                      YBox{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, zeros(kids)} <> lay(nt, rt)
                    case True{}:
                      +dir = kw(st, 1, 0)
                      +col = (dir < 2 : U32)
                      +rev = U32.is_eq(dir, 1) || U32.is_eq(dir, 3)
                      +wrap = kw(st, 6, 0)
                      +jc = kw(st, 2, 1)
                      +ai = kw(st, 3, 0)
                      +ac = kw(st, 5, 1)
                      +b0 = edge_px(st, 64, 0, neg1())
                      +t0 = edge_px(st, 64, 1, neg1())
                      +b1 = edge_px(st, 64, 2, neg1())
                      +t1 = edge_px(st, 64, 3, neg1())
                      +pl = edge_px(st, 48, 0, cbw)
                      +pt = edge_px(st, 48, 1, cbw)
                      +pbx = pb_x(st, cbw)
                      +pby = pb_y(st, cbw)
                      +minw = spec_min(st, 12, cbw, pbx)
                      +maxw = spec_max(st, 14, cbw, pbx)
                      +minh = spec_min(st, 13, cbh, pby)
                      +maxh = spec_max(st, 15, cbh, pby)
                      +hown = (spec(st, 11, cbh, pby) >= 0.0 : F32)
                      # width/height keywords: 1 max-content, 2 fit-content, 3 stretch
                      +wk = kw(st, 10, 0)
                      +hk = kw(st, 11, 0)
                      +w0 = Bool.pick(F32, (rw >= 0.0 : F32), rw, Bool.pick(F32, U32.is_eq(wk, 3) && (aw < 100000000.0 : F32), aw, spec(st, 10, cbw, pbx)))
                      +h0 = Bool.pick(F32, (rh >= 0.0 : F32), rh, Bool.pick(F32, U32.is_eq(hk, 3) && (ah < 100000000.0 : F32), ah, spec(st, 11, cbh, pby)))
                      +wdef = (w0 >= 0.0 : F32)
                      +hdef = (h0 >= 0.0 : F32)
                      +hpct = Bool.pick(Bool, (rh >= 0.0 : F32), dh || hown, hown)
                      +w1 = Flex.fmax(Flex.clamp(w0, minw, maxw), pbx)
                      +h1 = Flex.fmax(Flex.clamp(h0, minh, maxh), pby)
                      +iw0 = Bool.pick(F32, wdef, (w1 - pbx : F32), neg1())
                      +ihp = Bool.pick(F32, hpct, (h1 - pby : F32), neg1())
                      +aiw = Bool.pick(F32, wdef, iw0, (aw - pbx : F32))
                      +aih = Bool.pick(F32, hdef, (h1 - pby : F32), (ah - pby : F32))
                      # pass 1: measure (at the width given, or as content)
                      +ms = lay(kids, mreqs(kids, col && U32.is_zero(wrap), Bool.not(col), iw0, ihp, aiw, aih, ai))
                      +xs0 = fis(kids, ms, col, rev, U32.is_eq(wrap, 2), iw0, ihp, ai)
                      +rgap = gap_of(st, 1, ihp)
                      +g0 = Flex.gaps(Flex.count(xs0), gap_of(st, 0, iw0))
                      +sum0 = F32.add(sum_contrib(xs0, intrinsic(kids, ms, col, iw0, ihp, False{}), Bool.not(U32.is_zero(wrap))), g0)
                      +cmn = intrinsic(kids, ms, col, iw0, ihp, True{})
                      +min0 = Bool.pick(F32, U32.is_zero(wrap), F32.add(sum_contrib(xs0, cmn, False{}), g0), max_contrib(xs0, cmn, True{}))
                      +cross0 = Flex.line_cross(xs0, Flex.measured_crosses(xs0))
                      # an auto width: fit-content (CSS Sizing 3), between the
                      # content's min-content and max-content, in the room
                      +wmaxc = Bool.pick(F32, col, cross0, sum0)
                      +wminc = Bool.pick(F32, col, cross_min(kids, ms, iw0), min0)
                      +wf = Bool.pick(F32, wdef, w1, Flex.fmax(Flex.clamp((Flex.fmax(wminc, Flex.fmin(wmaxc, Bool.pick(F32, U32.is_eq(wk, 1), Flex.inf(), aiw))) + pbx : F32), minw, maxw), pbx))
                      +iw = (wf - pbx : F32)
                      # the items again, their percentages against that width
                      +xs = fis(kids, ms, col, rev, U32.is_eq(wrap, 2), iw, ihp, ai)
                      +cgap = gap_of(st, 0, iw)
                      +mgap = Bool.pick(F32, col, rgap, cgap)
                      +sum = F32.add(Flex.sum_outer_hypo(xs), Flex.gaps(Flex.count(xs), mgap))
                      # an auto height of a column: its items' (9.2 step 4)
                      +hm = Bool.pick(F32, hdef, h1, Bool.pick(F32, col, Flex.fmax(Flex.clamp((sum + pby : F32), minh, maxh), pby), neg1()))
                      +ihm = Bool.pick(F32, (hm >= 0.0 : F32), (hm - pby : F32), neg1())
                      +imain = Bool.pick(F32, col, ihm, iw)
                      +icross = Bool.pick(F32, col, iw, ihm)
                      +mmin = Flex.fmax(0.0, Bool.pick(F32, col, (minh - pby : F32), (minw - pbx : F32)))
                      +cmin = Flex.fmax(0.0, Bool.pick(F32, col, (minw - pbx : F32), (minh - pby : F32)))
                      +cmax = Bool.pick(F32, col, (maxw - pbx : F32), (maxh - pby : F32))
                      +fc = mk_fc(col, rev, wrap, jc, ac, imain, icross, imain, mgap, Bool.pick(F32, col, cgap, rgap), mmin, cmin, cmax)
                      +plan = Flex.plan(xs, fc)
                      +lc = Bool.pick(F32, U32.is_zero(wrap) && (icross >= 0.0 : F32), icross, neg1())
                      # pass 2: at the planned main sizes
                      +p2 = lay(kids, p2reqs(kids, xs, plan_mains(plan), col, lc, iw, ihp, iw, aih))
                      +af = Flex.arrange_f(xs, crosses(kids, p2, col), baselines(kids, p2), plan, fc)
                      +cc = af_cross(af)
                      +bx = af_boxes(af)
                      +hf = Bool.pick(F32, (hm >= 0.0 : F32), hm, Flex.fmax(Flex.clamp((cc + pby : F32), minh, maxh), pby))
                      +iwf = iw
                      +ihf = (hf - pby : F32)
                      # pass 3: at the arranged sizes, then placed
                      +p3 = lay(kids, p3reqs(kids, xs, bx, col, iwf, ihp, ((wf - b0 : F32) - b1 : F32), ((hf - t0 : F32) - t1 : F32)))
                      +placed = place(kids, p3, bx, (b0 + pl : F32), (t0 + pt : F32), iwf, ihf, wf, hf, b0, b1, t0, t1, col, rev, U32.is_eq(wrap, 2), jc, ai)
                      +ccross = Flex.line_cross(xs, Flex.measured_crosses(xs))
                      +n1 = plan_first_n(plan)
                      +blb = first_bl(kids, placed, n1, Bool.not(col), ai)
                      +bla = first_bl(kids, placed, n1, False{}, ai)
                      +bl = Bool.pick(F32, (blb > (0.0 - 100000000.0 : F32) : F32), blb, Bool.pick(F32, (bla > (0.0 - 100000000.0 : F32) : F32), bla, hf))
                      YBox{0.0, 0.0, wf, hf, bl, (wminc + pbx : F32), (Bool.pick(F32, col, sum, ccross) + pby : F32), placed} <> lay(nt, rt)

# ---- rounding and reading ------------------------------------------------------------------

def rnd(+f: F32) -> F32:
  F32.floor((f + 0.5 : F32))

# px, py: the parent's position on the page, unrounded.
def round_list(ls: List<&2, YBox>, +px: F32, +py: F32) -> List<&2, YLayout>:
  match ls:
    case Nil{}:
      Nil{}
    case Con{l, t}:
      match l:
        case YBox{+x, +y, +w, +h, bl, cw, ch, kids}:
          +ax = (px + x : F32)
          +ay = (py + y : F32)
          YLayout{rnd(x), rnd(y), (rnd((ax + w : F32)) - rnd(ax) : F32), (rnd((ay + h : F32)) - rnd(ay) : F32), round_list(kids, ax, ay)} <> round_list(t, px, py)

def first_layout(ls: List<&2, YLayout>) -> YLayout:
  match ls:
    case Nil{}:
      YLayout{0.0, 0.0, 0.0, 0.0, Nil{}}
    case Con{l, t}:
      l

def first_box(ls: List<&2, YBox>) -> YBox:
  match ls:
    case Nil{}:
      zero_box()
    case Con{b, t}:
      b

# YGNodeCalculateLayout: the root laid out in the space given (undefined():
# none; given, an auto size fills it), at its margins and insets.
def calculate_layout(root: YNode, +aw: F32, +ah: F32) -> YLayout:
  match root:
    case YNode{+st, kids}:
      +ml = edge_px(st, 32, 0, aw)
      +mr = edge_px(st, 32, 2, aw)
      +mt = edge_px(st, 32, 1, aw)
      +mb = edge_px(st, 32, 3, aw)
      +rw = Bool.pick(F32, (aw >= 0.0 : F32) && Bool.not(is_set(get(st, 10))), ((aw - ml : F32) - mr : F32), neg1())
      +rh = Bool.pick(F32, (ah >= 0.0 : F32) && Bool.not(is_set(get(st, 11))), ((ah - mt : F32) - mb : F32), neg1())
      +avw = Bool.pick(F32, (aw >= 0.0 : F32), ((aw - ml : F32) - mr : F32), Flex.inf())
      +avh = Bool.pick(F32, (ah >= 0.0 : F32), ((ah - mt : F32) - mb : F32), Flex.inf())
      +b = first_box(lay([YNode{st, kids}], [Req{True{}, rw, rh, True{}, aw, ah, avw, avh}]))
      +x = F32.add(res(edge(st, 80, 0), aw, 0.0), ml)
      +y = F32.add(res(edge(st, 80, 1), ah, 0.0), mt)
      first_layout(round_list([moved(b, x, y)], 0.0, 0.0))

def nth_layout(n: Nat, xs: List<&2, YLayout>) -> YLayout:
  match n:
    case 0n:
      first_layout(xs)
    case 1n+k:
      match xs:
        case Nil{}:
          YLayout{0.0, 0.0, 0.0, 0.0, Nil{}}
        case Con{x, t}:
          nth_layout(k, t)

def layout_kids(l: YLayout) -> List<&2, YLayout>:
  match l:
    case YLayout{left, top, width, height, kids}:
      kids

# The layout of the node at `path` (child indices from the root).
def layout_at(path: List<&2, U32>, l: YLayout) -> YLayout:
  match path:
    case Nil{}:
      l
    case Con{i, t}:
      layout_at(t, nth_layout(U32.to_nat(i), layout_kids(l)))

def left_of(l: YLayout) -> F32:
  match l:
    case YLayout{left, top, width, height, kids}:
      left

def top_of(l: YLayout) -> F32:
  match l:
    case YLayout{left, top, width, height, kids}:
      top

def width_of(l: YLayout) -> F32:
  match l:
    case YLayout{left, top, width, height, kids}:
      width

def height_of(l: YLayout) -> F32:
  match l:
    case YLayout{left, top, width, height, kids}:
      height

# YNodeLayoutGetLeft and the others, for the node at `path`.
def layout_left(l: YLayout, path: List<&2, U32>) -> F32:
  left_of(layout_at(path, l))

def layout_top(l: YLayout, path: List<&2, U32>) -> F32:
  top_of(layout_at(path, l))

def layout_width(l: YLayout, path: List<&2, U32>) -> F32:
  width_of(layout_at(path, l))

def layout_height(l: YLayout, path: List<&2, U32>) -> F32:
  height_of(layout_at(path, l))

# A whole px value as text ("-3", "102").
def show_px(+f: F32) -> String:
  +r = rnd(f)
  Bool.pick(String, (r < 0.0 : F32), "-" ++ U32.show(F32.to_u32((0.0 - r : F32))), U32.show(F32.to_u32(r)))

def show_list(ls: List<&2, YLayout>) -> String:
  match ls:
    case Nil{}:
      ""
    case Con{l, t}:
      match l:
        case YLayout{+left, +top, +width, +height, kids}:
          " " ++ show_px(left) ++ "," ++ show_px(top) ++ "," ++ show_px(width) ++ "," ++ show_px(height) ++ show_list(kids) ++ show_list(t)

# Every node's left,top,width,height in tree order (the root first), one
# space-separated group each.
def layout_show(l: YLayout) -> String:
  String.drop(show_list([l]), 1n)
