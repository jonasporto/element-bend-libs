import Base
import ./canvas.bend as Canvas

# A 2D drawing API shaped like Cairo's (cairo_set_source_rgba, cairo_move_to,
# cairo_fill, cairo_clip...) and tiny-skia's (fill_rect, push_circle), in a
# functional style, over canvas.bend's rasterizer. A surface is a value: each
# call returns the next one, holding the display list drawn so far, the
# current path, the drawing state and the clip.
#
#   +s = set_source_rgba8(surface(8, 8), 255, 0, 0, 255)
#   +s = fill(rectangle(s, 1.0, 1.0, 4.0, 3.0))
#   +s = stroke(line_to(move_to(set_line_width(s, 1.0), 0.5, 6.5), 7.5, 6.5))
#   pixels(s)                    # r, g, b, a for each pixel, rows top to bottom
#
# Coordinates are pixels as F32, from the surface's top left corner, y down;
# there is no transform (identity only). Colours are composited source-over in
# straight alpha over transparent black; coverage follows Chrome's canvas 2D
# antialiasing rules, as canvas.bend's header lists them.
#
# Each call puts down the item the page's 2D context (HTML's canvas 2D) puts
# down for the same drawing, so a surface draws what Chrome draws for it:
# - fill: a whole circle alone is a circle; one convex polygon is filled by its
#   edges' distances; any other path by winding (even-odd or nonzero); a long
#   path (over 192 numbers) or a curve goes to the rasterizer as its commands;
# - stroke: a whole circle alone is a ring; one open segment is a quad (with
#   square caps, three); any other path is built in the rasterizer with its
#   caps (butt, round, square) and joins (miter within the miter limit, bevel,
#   round);
# - clip: an axis-aligned rectangle clips by its coverage, any other path by
#   winding; clips intersect until reset_clip;
# - text: the Spleen 8x16 bitmap font, each glyph 8 x 16 pixels times a whole
#   scale, its cell's top left at a whole pixel (x, y rounded).
#
# Defaults, as Cairo's: opaque black, fill rule winding (nonzero), line width
# 2, butt caps, miter joins, miter limit 10, no clip.
#
# Not covered: transforms (scale, rotate, translate), dashes, gradients and
# patterns as sources (the rasterizer has them: kinds 13 and 14 of its
# display list), images, operators other than source-over (clear_rect
# excepted), ellipses, text in another font, measured or shaped text.

type Bx is Data:
  Bx{x0: F32, y0: F32, x1: F32, y1: F32}

# A subpath.
# SPath: closed, holds a curve, its point count (a line's end that moves one,
# a curve two: what decides whether it draws), its start and current point,
# its commands after the start, newest first (1 x y a line, 2 cx cy x y a
# quadratic, 3 c1x c1y c2x c2y x y a cubic, each read backwards), and its
# points newest first (the start and each line's end; read only when it holds
# no curve).
# SOval: a whole circle that began its subpath: centre, radius, start angle and
# sweep (a turn either way).
type Sub is Data:
  SPath{closed: Bool, curved: Bool, np: U32, sx: F32, sy: F32, cx: F32, cy: F32, rc: List<&2, F32>, rp: List<&2, Canvas.Pt>}
  SOval{ox: F32, oy: F32, r: F32, a0: F32, sw: F32}

# The source colour (0..255 each), the fill rule (even-odd or not), the line
# width, cap, join and miter limit.
type Style is Data:
  Style{r: U32, g: U32, b: U32, a: U32, odd: Bool, lw: F32, cap: U32, join: U32, miter: F32}

# The clip: a rectangle in quarter pixels, and the clips by path (items of
# kind 16, newest first).
type Clip is Data:
  Clip{x0: U32, y0: U32, x1: U32, y1: U32, shapes: List<&2, List<&2, U32>>}

# The display list's items newest first, each its length then its numbers.
type Surface is Data:
  Surface{w: U32, h: U32, items: List<&2, List<&2, U32>>, st: Style, path: List<&2, Sub>, clip: Clip}

# ---- enums (Cairo's names; the values are the rasterizer's) ------------------------

def fill_rule_winding() -> U32:
  0

def fill_rule_even_odd() -> U32:
  1

def line_cap_butt() -> U32:
  0

def line_cap_round() -> U32:
  1

def line_cap_square() -> U32:
  2

def line_join_miter() -> U32:
  0

def line_join_bevel() -> U32:
  1

def line_join_round() -> U32:
  2

def tau() -> F32:
  6.2831855

# ---- numbers ---------------------------------------------------------------------

def fmax(+a: F32, +b: F32) -> F32:
  Bool.pick(F32, (a > b : F32), a, b)

def fmin(+a: F32, +b: F32) -> F32:
  Bool.pick(F32, (a < b : F32), a, b)

def neg(+a: F32) -> F32:
  (0.0 - a : F32)

# (round half up, as JavaScript's Math.round)
def fround(+v: F32) -> F32:
  F32.floor((v + 0.5 : F32))

# (a whole F32 at least 0 as a U32)
def to_u(+v: F32) -> U32:
  F32.to_u32(fmax(0.0, v))

# a pixel coordinate as the items carry it: 1/256 px, biased by 4194304, kept
# within 16,000 px of the surface
def fxe(+v: F32) -> U32:
  +q = fmin(fmax(v, neg(16000.0)), 16000.0)
  F32.to_u32((fround((q * 256.0 : F32)) + 4194304.0 : F32))

# a unit normal's component as the items carry it: scaled by 16384, biased by 32768
def enc_n(+v: F32) -> U32:
  F32.to_u32((fround((v * 16384.0 : F32)) + 32768.0 : F32))

# a channel 0..1 as 0..255
def chan(+v: F32) -> U32:
  to_u(fmin(fround((v * 255.0 : F32)), 255.0))

def u32_len(xs: List<&2, U32>) -> U32:
  U32.from_nat(List.length(&2, U32, xs))

# (an item: its length, then its numbers)
def item(+body: List<&2, U32>) -> List<&2, U32>:
  u32_len(body) <> body

# ---- the surface -------------------------------------------------------------------

# A w x h surface, transparent black, with the default state.
def surface(+w: U32, +h: U32) -> Surface:
  Surface{w, h, Nil{}, Style{0, 0, 0, 255, False{}, 2.0, 0, 0, 10.0}, Nil{}, Clip{0, 0, (w * 4 : U32), (h * 4 : U32), Nil{}}}

def width(s: Surface) -> U32:
  match s:
    case Surface{w, h, items, st, path, clip}:
      w

def height(s: Surface) -> U32:
  match s:
    case Surface{w, h, items, st, path, clip}:
      h

# (the width and height in quarter pixels)
def w4(s: Surface) -> U32:
  match s:
    case Surface{w, h, items, st, path, clip}:
      (w * 4 : U32)

def h4(s: Surface) -> U32:
  match s:
    case Surface{w, h, items, st, path, clip}:
      (h * 4 : U32)

def st_of(s: Surface) -> Style:
  match s:
    case Surface{w, h, items, st, path, clip}:
      st

def path_of(s: Surface) -> List<&2, Sub>:
  match s:
    case Surface{w, h, items, st, path, clip}:
      path

def clip_of(s: Surface) -> Clip:
  match s:
    case Surface{w, h, items, st, path, clip}:
      clip

def with_st(s: Surface, +st2: Style) -> Surface:
  match s:
    case Surface{w, h, items, st, path, clip}:
      Surface{w, h, items, st2, path, clip}

def with_path(s: Surface, +p2: List<&2, Sub>) -> Surface:
  match s:
    case Surface{w, h, items, st, path, clip}:
      Surface{w, h, items, st, p2, clip}

def with_clip(s: Surface, +c2: Clip) -> Surface:
  match s:
    case Surface{w, h, items, st, path, clip}:
      Surface{w, h, items, st, path, c2}

# (an item put down)
def put(s: Surface, +it: List<&2, U32>) -> Surface:
  match s:
    case Surface{w, h, items, st, path, clip}:
      Surface{w, h, it <> items, st, path, clip}

def put_if(yes: Bool, s: Surface, +it: List<&2, U32>) -> Surface:
  match yes:
    case True{}:
      put(s, it)
    case False{}:
      s

# The display list drawn so far: what canvas.bend's pixels reads.
def display_list(s: Surface) -> List<&2, U32>:
  match s:
    case Surface{w, h, items, st, path, clip}:
      List.concat(&2, U32, List.reverse(&2, List<&2, U32>, items))

# ---- the state ---------------------------------------------------------------------

def style_rgba(st: Style, +r: U32, +g: U32, +b: U32, +a: U32) -> Style:
  match st:
    case Style{r0, g0, b0, a0, odd, lw, cap, join, miter}:
      Style{r, g, b, a, odd, lw, cap, join, miter}

def style_odd(st: Style, +odd2: Bool) -> Style:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      Style{r, g, b, a, odd2, lw, cap, join, miter}

def style_lw(st: Style, +lw2: F32) -> Style:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      Style{r, g, b, a, odd, lw2, cap, join, miter}

def style_cap(st: Style, +cap2: U32) -> Style:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      Style{r, g, b, a, odd, lw, cap2, join, miter}

def style_join(st: Style, +join2: U32) -> Style:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      Style{r, g, b, a, odd, lw, cap, join2, miter}

def style_miter(st: Style, +m2: F32) -> Style:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      Style{r, g, b, a, odd, lw, cap, join, m2}

# The source colour, each channel 0..255 (tiny-skia's Color::from_rgba8).
def set_source_rgba8(+s: Surface, +r: U32, +g: U32, +b: U32, +a: U32) -> Surface:
  with_st(s, style_rgba(st_of(s), U32.min(r, 255), U32.min(g, 255), U32.min(b, 255), U32.min(a, 255)))

# The source colour, each channel 0..1 (cairo_set_source_rgba).
def set_source_rgba(+s: Surface, +r: F32, +g: F32, +b: F32, +a: F32) -> Surface:
  set_source_rgba8(s, chan(r), chan(g), chan(b), chan(a))

def set_source_rgb(+s: Surface, +r: F32, +g: F32, +b: F32) -> Surface:
  set_source_rgba8(s, chan(r), chan(g), chan(b), 255)

# fill_rule_winding() (nonzero) or fill_rule_even_odd(); fill and clip read it.
def set_fill_rule(+s: Surface, +rule: U32) -> Surface:
  with_st(s, style_odd(st_of(s), U32.is_eq(rule, 1)))

def set_line_width(+s: Surface, +lw: F32) -> Surface:
  with_st(s, style_lw(st_of(s), fmax(lw, 0.0)))

def set_line_cap(+s: Surface, +cap: U32) -> Surface:
  with_st(s, style_cap(st_of(s), U32.min(cap, 2)))

def set_line_join(+s: Surface, +join: U32) -> Surface:
  with_st(s, style_join(st_of(s), U32.min(join, 2)))

def set_miter_limit(+s: Surface, +m: F32) -> Surface:
  with_st(s, style_miter(st_of(s), fmax(m, 1.0)))

def st_rgba(st: Style) -> List<&2, U32>:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      [r, g, b, a]

def st_odd(st: Style) -> Bool:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      odd

def st_lw(st: Style) -> F32:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      lw

def st_cap(st: Style) -> U32:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      cap

def st_join(st: Style) -> U32:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      join

def st_miter(st: Style) -> F32:
  match st:
    case Style{r, g, b, a, odd, lw, cap, join, miter}:
      miter

# ---- the path ----------------------------------------------------------------------

def fresh_sub(+x: F32, +y: F32) -> Sub:
  SPath{False{}, False{}, 1, x, y, x, y, Nil{}, [Canvas.Pt{x, y}]}

# (a line added to an open SPath)
def open_line(sp: Sub, +x: F32, +y: F32) -> Sub:
  match sp:
    case SPath{closed, curved, +np, sx, sy, +cx, +cy, rc, rp}:
      +same = Bool.and(F32.is_eq(x, cx), F32.is_eq(y, cy))
      SPath{closed, curved, (np + Bool.pick(U32, same, 0, 1) : U32), sx, sy, x, y, y <> (x <> (1.0 <> rc)), Canvas.Pt{x, y} <> rp}
    case SOval{ox, oy, r, a0, sw}:
      SOval{ox, oy, r, a0, sw}

# (a curve added to an open SPath: its numbers in order, code first; k the points it counts)
def open_curve(sp: Sub, +nums: List<&2, F32>, +x: F32, +y: F32) -> Sub:
  match sp:
    case SPath{closed, curved, +np, sx, sy, cx, cy, rc, rp}:
      SPath{closed, True{}, (np + 2 : U32), sx, sy, x, y, List.append(&2, F32, List.reverse(&2, F32, nums), rc), rp}
    case SOval{ox, oy, r, a0, sw}:
      SOval{ox, oy, r, a0, sw}

# the segments an arc of radius r needs for its chords to stay within 0.02 px
def arc_n_go(big: Bool, +r: F32, +sw: F32) -> U32:
  match big:
    case False{}:
      1
    case True{}:
      +v = F32.ceil((F32.abs(sw) / (2.0 * F32.acos((1.0 - (0.02 / r : F32) : F32)) : F32) : F32))
      U32.max(1, to_u(fmin(v, 4096.0)))

def arc_n(+r: F32, +sw: F32) -> U32:
  arc_n_go((r > 0.02 : F32), r, sw)

def arc_go(k: Nat, +i: U32, +n: U32, +ox: F32, +oy: F32, +r: F32, +a0: F32, +sw: F32) -> List<&2, Canvas.Pt>:
  match k:
    case 0n:
      Nil{}
    case 1n+m:
      +a = (a0 + ((sw * U32.to_f32(i) : F32) / U32.to_f32(n) : F32) : F32)
      Canvas.Pt{(ox + (r * F32.cos(a) : F32) : F32), (oy + (r * F32.sin(a) : F32) : F32)} <> arc_go(m, (i + 1 : U32), n, ox, oy, r, a0, sw)

# an arc's points, its start and its end included
def arc_pts(+ox: F32, +oy: F32, +r: F32, +a0: F32, +sw: F32) -> List<&2, Canvas.Pt>:
  +n = arc_n(r, sw)
  arc_go(U32.to_nat((n + 1 : U32)), 0, n, ox, oy, r, a0, sw)

# (points added as lines to a subpath)
def lines_go(ps: List<&2, Canvas.Pt>, sp: Sub) -> Sub:
  match ps:
    case Nil{}:
      sp
    case Con{p, t}:
      match p:
        case Canvas.Pt{x, y}:
          lines_go(t, open_line(sp, x, y))

def close_if(yes: Bool, sp: Sub) -> Sub:
  match yes:
    case False{}:
      sp
    case True{}:
      match sp:
        case SPath{closed, curved, np, +sx, +sy, cx, cy, rc, rp}:
          SPath{True{}, curved, np, sx, sy, sx, sy, rc, rp}
        case SOval{ox, oy, r, a0, sw}:
          SOval{ox, oy, r, a0, sw}

# a whole circle as a subpath of lines (when something is added to it)
def oval_go(ps: List<&2, Canvas.Pt>, closed: Bool) -> Sub:
  match ps:
    case Nil{}:
      fresh_sub(0.0, 0.0)
    case Con{p, t}:
      match p:
        case Canvas.Pt{x, y}:
          close_if(closed, lines_go(t, fresh_sub(x, y)))

def oval_path(+ox: F32, +oy: F32, +r: F32, +a0: F32, +sw: F32, closed: Bool) -> Sub:
  oval_go(arc_pts(ox, oy, r, a0, sw), closed)

def line_after(closed: Bool, sp: Sub, +sx: F32, +sy: F32, +x: F32, +y: F32, t: List<&2, Sub>) -> List<&2, Sub>:
  match closed:
    case True{}:
      open_line(fresh_sub(sx, sy), x, y) <> (sp <> t)
    case False{}:
      open_line(sp, x, y) <> t

def sub_line(sp: Sub, +x: F32, +y: F32, t: List<&2, Sub>) -> List<&2, Sub>:
  match sp:
    case SPath{+closed, curved, np, +sx, +sy, cx, cy, rc, rp}:
      line_after(closed, SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}, sx, sy, x, y, t)
    case SOval{ox, oy, r, a0, sw}:
      open_line(oval_path(ox, oy, r, a0, sw, False{}), x, y) <> t

# (a line to (x, y) on a path, newest subpath first; no current point: a move)
def line_on(p: List<&2, Sub>, +x: F32, +y: F32) -> List<&2, Sub>:
  match p:
    case Nil{}:
      [fresh_sub(x, y)]
    case Con{sp, t}:
      sub_line(sp, x, y, t)

# (the open subpath a curve extends: the current one, a new one at a closed
# one's start, or a new one at (x, y) when there is no current point)
def curve_after(closed: Bool, sp: Sub, +sx: F32, +sy: F32, t: List<&2, Sub>) -> List<&2, Sub>:
  match closed:
    case True{}:
      fresh_sub(sx, sy) <> (sp <> t)
    case False{}:
      sp <> t

def sub_open(sp: Sub, t: List<&2, Sub>) -> List<&2, Sub>:
  match sp:
    case SPath{+closed, curved, np, +sx, +sy, cx, cy, rc, rp}:
      curve_after(closed, SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}, sx, sy, t)
    case SOval{ox, oy, r, a0, sw}:
      oval_path(ox, oy, r, a0, sw, False{}) <> t

def open_on(p: List<&2, Sub>, +x: F32, +y: F32) -> List<&2, Sub>:
  match p:
    case Nil{}:
      [fresh_sub(x, y)]
    case Con{sp, t}:
      sub_open(sp, t)

def curve_on(p: List<&2, Sub>, +nums: List<&2, F32>, +x: F32, +y: F32) -> List<&2, Sub>:
  match p:
    case Nil{}:
      Nil{}
    case Con{sp, t}:
      open_curve(sp, nums, x, y) <> t

def close_on(p: List<&2, Sub>) -> List<&2, Sub>:
  match p:
    case Nil{}:
      Nil{}
    case Con{sp, t}:
      match sp:
        case SPath{closed, curved, np, +sx, +sy, cx, cy, rc, rp}:
          SPath{True{}, curved, np, sx, sy, sx, sy, rc, rp} <> t
        case SOval{ox, oy, r, a0, sw}:
          oval_path(ox, oy, r, a0, sw, True{}) <> t

# The path cleared (cairo_new_path).
def new_path(+s: Surface) -> Surface:
  with_path(s, Nil{})

# A new subpath at (x, y).
def move_to(+s: Surface, +x: F32, +y: F32) -> Surface:
  with_path(s, fresh_sub(x, y) <> path_of(s))

# A line from the current point to (x, y); with no current point, a move.
def line_to(+s: Surface, +x: F32, +y: F32) -> Surface:
  with_path(s, line_on(path_of(s), x, y))

# A cubic Bézier from the current point (with none, from (x1, y1)).
def curve_to(+s: Surface, +x1: F32, +y1: F32, +x2: F32, +y2: F32, +x3: F32, +y3: F32) -> Surface:
  with_path(s, curve_on(open_on(path_of(s), x1, y1), [3.0, x1, y1, x2, y2, x3, y3], x3, y3))

# A quadratic Bézier from the current point (with none, from (x1, y1)).
def quad_to(+s: Surface, +x1: F32, +y1: F32, +x2: F32, +y2: F32) -> Surface:
  with_path(s, curve_on(open_on(path_of(s), x1, y1), [2.0, x1, y1, x2, y2], x2, y2))

# The current subpath closed; a line after it starts at its start.
def close_path(+s: Surface) -> Surface:
  with_path(s, close_on(path_of(s)))

# A closed rectangle subpath (cairo_rectangle).
def rectangle(+s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  +x1 = (x + w : F32)
  +y1 = (y + h : F32)
  close_path(line_to(line_to(line_to(move_to(s, x, y), x1, y), x1, y1), x, y1))

# A whole circle as its own subpath (tiny-skia's push_circle).
def circle(+s: Surface, +cx: F32, +cy: F32, +r: F32) -> Surface:
  with_path(s, SOval{cx, cy, fmax(r, 0.0), 0.0, tau()} <> path_of(s))

# (0 no path, 1 a lone point at (x, y), 2 anything else)
def lone_at(p: List<&2, Sub>, +x: F32, +y: F32) -> U32:
  match p:
    case Nil{}:
      0
    case Con{sp, t}:
      match sp:
        case SPath{closed, curved, +np, sx, sy, +cx, +cy, rc, rp}:
          +near = Bool.and(F32.is_lt(F32.abs((cx - x : F32)), 0.0001), F32.is_lt(F32.abs((cy - y : F32)), 0.0001))
          Bool.pick(U32, Bool.and(U32.is_eq(np, 1), Bool.and(List.is_empty(&2, F32, rc), near)), 1, 2)
        case SOval{ox, oy, r, a0, sw}:
          2

def drop_head(p: List<&2, Sub>) -> List<&2, Sub>:
  match p:
    case Nil{}:
      Nil{}
    case Con{sp, t}:
      t

def lines_on(ps: List<&2, Canvas.Pt>, p: List<&2, Sub>) -> List<&2, Sub>:
  match ps:
    case Nil{}:
      p
    case Con{q, t}:
      match q:
        case Canvas.Pt{x, y}:
          lines_on(t, line_on(p, x, y))

# (a whole turn at the start of a subpath is kept as a circle, which Chrome
# draws by its circle rule; any other arc is its points, joined by a line to
# the current point)
def arc_put(oval: Bool, +lone: U32, +p: List<&2, Sub>, +ox: F32, +oy: F32, +r: F32, +a0: F32, +sw: F32) -> List<&2, Sub>:
  match oval:
    case True{}:
      SOval{ox, oy, r, a0, sw} <> Bool.pick(List<&2, Sub>, U32.is_eq(lone, 1), drop_head(p), p)
    case False{}:
      lines_on(arc_pts(ox, oy, r, a0, sw), p)

def arc_sweep(+sw: F32, +s: Surface, +xc: F32, +yc: F32, +r: F32, +a0: F32) -> Surface:
  +p = path_of(s)
  +lone = lone_at(p, (xc + (r * F32.cos(a0) : F32) : F32), (yc + (r * F32.sin(a0) : F32) : F32))
  +whole = F32.is_eq(F32.abs(sw), tau())
  with_path(s, arc_put(Bool.and(whole, Bool.not(U32.is_eq(lone, 2))), lone, p, xc, yc, r, a0, sw))

# An arc of the circle (xc, yc, r) from angle a1 to a2, increasing (cairo_arc):
# a2 below a1 goes round to it; a sweep of a turn or more is the whole circle.
def arc(+s: Surface, +xc: F32, +yc: F32, +r: F32, +a1: F32, +a2: F32) -> Surface:
  +d = (a2 - a1 : F32)
  +back = (tau() - F32.mod((a1 - a2 : F32), tau()) : F32)
  +sw = Bool.pick(F32, (d >= tau() : F32), tau(), Bool.pick(F32, (a1 > a2 : F32), back, d))
  arc_sweep(sw, s, xc, yc, fmax(r, 0.0), a1)

# An arc from a1 to a2, decreasing (cairo_arc_negative).
def arc_negative(+s: Surface, +xc: F32, +yc: F32, +r: F32, +a1: F32, +a2: F32) -> Surface:
  +d = (a2 - a1 : F32)
  +fwd = neg((tau() - F32.mod((a2 - a1 : F32), tau()) : F32))
  +sw = Bool.pick(F32, ((a1 - a2 : F32) >= tau() : F32), neg(tau()), Bool.pick(F32, (a1 < a2 : F32), fwd, d))
  arc_sweep(sw, s, xc, yc, fmax(r, 0.0), a1)

# ---- a subpath's points and commands ----------------------------------------------

def sub_has(sp: Sub, +n: U32) -> Bool:
  match sp:
    case SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}:
      (np >= n : U32)
    case SOval{ox, oy, r, a0, sw}:
      True{}

def filter_has(xs: List<&2, Sub>, +n: U32) -> List<&2, Sub>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+sp, t}:
      +rest = filter_has(t, n)
      Bool.pick(List<&2, Sub>, sub_has(sp, n), sp <> rest, rest)

# (a list of points as a stream: the first, then a line to each)
def pts_cmds(ps: List<&2, Canvas.Pt>) -> List<&2, F32>:
  match ps:
    case Nil{}:
      Nil{}
    case Con{p, t}:
      match p:
        case Canvas.Pt{x, y}:
          1.0 <> (x <> (y <> pts_cmds(t)))

def pts_stream(ps: List<&2, Canvas.Pt>) -> List<&2, F32>:
  match ps:
    case Nil{}:
      Nil{}
    case Con{p, t}:
      match p:
        case Canvas.Pt{x, y}:
          x <> (y <> pts_cmds(t))

# a subpath as the rasterizer's commands (as F32, codes included): its start,
# then its commands; a circle as its points joined by lines
def sub_stream(sp: Sub) -> List<&2, F32>:
  match sp:
    case SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}:
      sx <> (sy <> List.reverse(&2, F32, rc))
    case SOval{ox, oy, r, a0, sw}:
      pts_stream(arc_pts(ox, oy, r, a0, sw))

def sub_closed(sp: Sub) -> Bool:
  match sp:
    case SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}:
      closed
    case SOval{ox, oy, r, a0, sw}:
      False{}

def cmd_n(+c: F32) -> U32:
  Bool.pick(U32, (c < 1.5 : F32), 2, Bool.pick(U32, (c < 2.5 : F32), 4, 6))

# (a stream's numbers in fixed point: coordinates by fxe, codes as they are;
# left: the coordinates still to come before the next code)
def enc_next(code: Bool, +x: F32, +left: U32) -> U32:
  match code:
    case True{}:
      F32.to_u32(x)
    case False{}:
      fxe(x)

def enc_go(fuel: Nat, xs: List<&2, F32>, +left: U32) -> List<&2, U32>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{+x, t}:
          +code = U32.is_eq(left, 0)
          enc_next(code, x, left) <> enc_go(k, t, Bool.pick(U32, code, cmd_n(x), (left - 1 : U32)))

def enc_stream(+xs: List<&2, F32>) -> List<&2, U32>:
  enc_go(List.length(&2, F32, xs), xs, 2)


# a subpath's points: its lines' ends, a curve flattened as the rasterizer
# flattens it (within 0.02 px), a circle's points
def pts_by(curved: Bool, +sx: F32, +sy: F32, rc: List<&2, F32>, rp: List<&2, Canvas.Pt>) -> List<&2, Canvas.Pt>:
  match curved:
    case True{}:
      Canvas.flat(enc_stream(sx <> (sy <> List.reverse(&2, F32, rc))))
    case False{}:
      List.reverse(&2, Canvas.Pt, rp)

def sub_pts(sp: Sub) -> List<&2, Canvas.Pt>:
  match sp:
    case SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}:
      pts_by(curved, sx, sy, rc, rp)
    case SOval{ox, oy, r, a0, sw}:
      arc_pts(ox, oy, r, a0, sw)

def pts_of_subs(xs: List<&2, Sub>) -> List<&2, List<&2, Canvas.Pt>>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{sp, t}:
      sub_pts(sp) <> pts_of_subs(t)

def streams_len(xs: List<&2, Sub>) -> Nat:
  match xs:
    case Nil{}:
      0n
    case Con{sp, t}:
      Nat.add(List.length(&2, F32, sub_stream(sp)), streams_len(t))

def first_sub(xs: List<&2, Sub>) -> Sub:
  match xs:
    case Nil{}:
      fresh_sub(0.0, 0.0)
    case Con{sp, t}:
      sp

def hd_pt(xs: List<&2, Canvas.Pt>, +d: Canvas.Pt) -> Canvas.Pt:
  match xs:
    case Nil{}:
      d
    case Con{p, t}:
      p

# ---- boxes -------------------------------------------------------------------------

type Rows is Data:
  Rows{r0: U32, r1: U32, c0: U32, c1: U32}

def bx_empty() -> Bx:
  Bx{100000000.0, 100000000.0, neg(100000000.0), neg(100000000.0)}

def bx_pt(b: Bx, +x: F32, +y: F32) -> Bx:
  match b:
    case Bx{x0, y0, x1, y1}:
      Bx{fmin(x0, x), fmin(y0, y), fmax(x1, x), fmax(y1, y)}

def bx_pts(ps: List<&2, Canvas.Pt>, +b: Bx) -> Bx:
  match ps:
    case Nil{}:
      b
    case Con{p, t}:
      match p:
        case Canvas.Pt{x, y}:
          bx_pts(t, bx_pt(b, x, y))

def bx_polys(pss: List<&2, List<&2, Canvas.Pt>>, +b: Bx) -> Bx:
  match pss:
    case Nil{}:
      b
    case Con{p, t}:
      bx_polys(t, bx_pts(p, b))

def bx_coord(isx: Bool, b: Bx, +v: F32) -> Bx:
  match isx:
    case True{}:
      match b:
        case Bx{x0, y0, x1, y1}:
          Bx{fmin(x0, v), y0, fmax(x1, v), y1}
    case False{}:
      match b:
        case Bx{x0, y0, x1, y1}:
          Bx{x0, fmin(y0, v), x1, fmax(y1, v)}

# (a stream's box, control points included: a curve lies in their hull)
def bx_stream_go(fuel: Nat, xs: List<&2, F32>, +left: U32, +isx: Bool, +b: Bx) -> Bx:
  match fuel:
    case 0n:
      b
    case 1n+k:
      match xs:
        case Nil{}:
          b
        case Con{+v, t}:
          +code = U32.is_eq(left, 0)
          +b2 = Bool.pick(Bx, code, b, bx_coord(isx, b, v))
          bx_stream_go(k, t, Bool.pick(U32, code, cmd_n(v), (left - 1 : U32)), Bool.pick(Bool, code, True{}, Bool.not(isx)), b2)

def bx_streams(xs: List<&2, Sub>, +b: Bx) -> Bx:
  match xs:
    case Nil{}:
      b
    case Con{sp, t}:
      +st = sub_stream(sp)
      bx_streams(t, bx_stream_go(List.length(&2, F32, st), st, 2, True{}, b))

# the rows and columns a box reaches, grown by g, within the surface
def rows_of(b: Bx, +g: F32, +w: U32, +h: U32) -> Rows:
  match b:
    case Bx{x0, y0, x1, y1}:
      Rows{to_u(F32.floor((y0 - g : F32))), to_u(fmin(U32.to_f32(h), F32.ceil((y1 + g : F32)))), to_u(F32.floor((x0 - g : F32))), to_u(fmin(U32.to_f32(w), F32.ceil((x1 + g : F32))))}

def rows_ok(r: Rows) -> Bool:
  match r:
    case Rows{r0, r1, c0, c1}:
      Bool.and((r1 > r0 : U32), (c1 > c0 : U32))

def rows_list(r: Rows) -> List<&2, U32>:
  match r:
    case Rows{r0, r1, c0, c1}:
      [r0, r1, c0, c1]

# ---- items -------------------------------------------------------------------------

def bit(b: Bool) -> U32:
  Bool.pick(U32, b, 1, 0)

def cat(xss: List<&2, List<&2, U32>>) -> List<&2, U32>:
  List.concat(&2, U32, xss)

# (an axis-aligned rectangle edge in quarter pixels: clamped, then rounded half up)
def quarter(+v: F32, +lim: F32) -> F32:
  fround(fmin(fmax((v * 4.0 : F32), 0.0), lim))

def qrect_go(ok: Bool, +a: F32, +b: F32, +e: F32, +f: F32) -> List<&2, U32>:
  match ok:
    case True{}:
      [to_u(a), to_u(b), to_u(e), to_u(f)]
    case False{}:
      Nil{}

# (a rectangle in quarter pixels within the surface: x0, y0, x1, y1, or Nil
# when it covers no quarter pixel)
def qrect(+s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> List<&2, U32>:
  +x2 = Bool.pick(F32, (w < 0.0 : F32), (x + w : F32), x)
  +y2 = Bool.pick(F32, (h < 0.0 : F32), (y + h : F32), y)
  +wq = U32.to_f32(w4(s))
  +hq = U32.to_f32(h4(s))
  +a = quarter(x2, wq)
  +b = quarter(y2, hq)
  +e = quarter((x2 + F32.abs(w) : F32), wq)
  +f = quarter((y2 + F32.abs(h) : F32), hq)
  qrect_go(Bool.and((e > a : F32), (f > b : F32)), a, b, e, f)

# kinds 1 (fill) and 2 (clear): a rectangle in quarter pixels, less an inner
# one (Nil: none), nothing when it covers no quarter pixel
def rect_ring(+kind: U32, +s: Surface, +q: List<&2, U32>, +rgba: List<&2, U32>, +inner: List<&2, U32>) -> Surface:
  +hole = Bool.pick(List<&2, U32>, List.is_empty(&2, U32, inner), [0, 0, 0, 0], inner)
  put_if(Bool.not(List.is_empty(&2, U32, q)), s, cat([[13, kind], q, rgba, hole]))

def rect_item(+kind: U32, +s: Surface, +x: F32, +y: F32, +w: F32, +h: F32, +rgba: List<&2, U32>) -> Surface:
  rect_ring(kind, s, qrect(s, x, y, w, h), rgba, Nil{})

# kind 7: a circle, less an inner one (ri 0: none)
def circle_item(+s: Surface, +cx: F32, +cy: F32, +ro: F32, +ri: F32) -> Surface:
  +rw = rows_of(Bx{(cx - ro : F32), (cy - ro : F32), (cx + ro : F32), (cy + ro : F32)}, 1.0, width(s), height(s))
  put_if(rows_ok(rw), s, item(cat([[7], st_rgba(st_of(s)), rows_list(rw), [fxe(cx), fxe(cy), fxe(ro), Bool.pick(U32, (ri > 0.0 : F32), fxe(ri), 0)]])))

# (a convex polygon's edge: its unit normal pointing inside (towards the
# centroid), a point on it; nothing for an edge of no length)
def conv_edge_go(zero: Bool, +ux: F32, +uy: F32, +dx: F32, +dy: F32, +l: F32, +mx: F32, +my: F32) -> List<&2, U32>:
  match zero:
    case True{}:
      Nil{}
    case False{}:
      +nx = (neg(dy) / l : F32)
      +ny = (dx / l : F32)
      +out = (((nx * (mx - ux : F32) : F32) + (ny * (my - uy : F32) : F32) : F32) < 0.0 : F32)
      [enc_n(Bool.pick(F32, out, neg(nx), nx)), enc_n(Bool.pick(F32, out, neg(ny), ny)), fxe(ux), fxe(uy)]

def conv_edge(u: Canvas.Pt, v: Canvas.Pt, +mx: F32, +my: F32) -> List<&2, U32>:
  match u:
    case Canvas.Pt{+ux, +uy}:
      match v:
        case Canvas.Pt{vx, vy}:
          +dx = (vx - ux : F32)
          +dy = (vy - uy : F32)
          +l = F32.sqrt(((dx * dx : F32) + (dy * dy : F32) : F32))
          conv_edge_go(F32.is_eq(l, 0.0), ux, uy, dx, dy, l, mx, my)

def conv_edges(xs: List<&2, Canvas.Pt>, +first: Canvas.Pt, +mx: F32, +my: F32) -> List<&2, U32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+u, +t}:
      +v = hd_pt(t, first)
      List.append(&2, U32, conv_edge(u, v, mx, my), conv_edges(t, first, mx, my))

def sum_x(xs: List<&2, Canvas.Pt>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{p, t}:
      (Canvas.pt_x(p) + sum_x(t) : F32)

def sum_y(xs: List<&2, Canvas.Pt>) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{p, t}:
      (Canvas.pt_y(p) + sum_y(t) : F32)

# kind 5: a convex polygon, each edge covering by 0.5 plus its distance
def conv_item(+s: Surface, +p: List<&2, Canvas.Pt>) -> Surface:
  +rw = rows_of(bx_pts(p, bx_empty()), 1.0, width(s), height(s))
  +n = U32.to_f32(U32.from_nat(List.length(&2, Canvas.Pt, p)))
  +es = conv_edges(p, hd_pt(p, Canvas.Pt{0.0, 0.0}), (sum_x(p) / n : F32), (sum_y(p) / n : F32))
  put_if(rows_ok(rw), s, item(cat([[5], st_rgba(st_of(s)), rows_list(rw), es])))

# (a polygon's edges as their two ends, the flat ones left out: they cross no row)
def wind_edge(u: Canvas.Pt, v: Canvas.Pt) -> List<&2, U32>:
  match u:
    case Canvas.Pt{+ux, +uy}:
      match v:
        case Canvas.Pt{+vx, +vy}:
          Bool.pick(List<&2, U32>, F32.is_eq(uy, vy), Nil{}, [fxe(ux), fxe(uy), fxe(vx), fxe(vy)])

def wind_edges(xs: List<&2, Canvas.Pt>, +first: Canvas.Pt) -> List<&2, U32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+u, +t}:
      List.append(&2, U32, wind_edge(u, hd_pt(t, first)), wind_edges(t, first))

def polys_edges(pss: List<&2, List<&2, Canvas.Pt>>) -> List<&2, U32>:
  match pss:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      List.append(&2, U32, wind_edges(p, hd_pt(p, Canvas.Pt{0.0, 0.0})), polys_edges(t))

# kind 6: polygons by winding, even-odd or nonzero
def wind_item(+s: Surface, +pss: List<&2, List<&2, Canvas.Pt>>, +odd: Bool) -> Surface:
  +rw = rows_of(bx_polys(pss, bx_empty()), 0.0, width(s), height(s))
  put_if(rows_ok(rw), s, item(cat([[6], st_rgba(st_of(s)), [bit(odd)], rows_list(rw), polys_edges(pss)])))

# (subpaths' commands in the items: closed or not (strokes only), the count of
# its numbers, the numbers)
def subs_cmds(xs: List<&2, Sub>, +with_closed: Bool) -> List<&2, U32>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+sp, t}:
      +st = enc_stream(sub_stream(sp))
      +head = Bool.pick(List<&2, U32>, with_closed, [bit(sub_closed(sp)), u32_len(st)], [u32_len(st)])
      List.append(&2, U32, List.append(&2, U32, head, st), subs_cmds(t, with_closed))

# kind 11: subpaths filled by winding from their commands (the rasterizer
# flattens the curves)
def cmds_fill_item(+s: Surface, +subs: List<&2, Sub>) -> Surface:
  +rw = rows_of(bx_streams(subs, bx_empty()), 0.0, width(s), height(s))
  put_if(rows_ok(rw), s, item(cat([[11], st_rgba(st_of(s)), [bit(st_odd(st_of(s)))], rows_list(rw), subs_cmds(subs, False{})])))

# kind 10: subpaths stroked by the rasterizer: a quad per segment, caps, joins
def cmds_stroke_item(+s: Surface, +subs: List<&2, Sub>) -> Surface:
  +st = st_of(s)
  +h = (st_lw(st) / 2.0 : F32)
  +g = ((h * fmax(st_miter(st), 1.5) : F32) + 1.0 : F32)
  +rw = rows_of(bx_streams(subs, bx_empty()), g, width(s), height(s))
  put_if(rows_ok(rw), s, item(cat([[10], st_rgba(st), rows_list(rw), [to_u(fround((h * 256.0 : F32))), st_cap(st), st_join(st), to_u(fround((st_miter(st) * 256.0 : F32)))], subs_cmds(subs, True{})])))

# ---- convexity ---------------------------------------------------------------------

type Turn is Data:
  Turn{pos: U32, neg: U32, sum: F32}

def turn_add(t: Turn, +cr: F32, +dot: F32) -> Turn:
  match t:
    case Turn{pos, neg, sum}:
      +up = bit((cr > 0.0 : F32))
      +down = bit((cr < 0.0 : F32))
      +turn = F32.atan2(cr, dot)
      Turn{(pos + up : U32), (neg + down : U32), (sum + turn : F32)}

def turn_at(a: Canvas.Pt, b: Canvas.Pt, c: Canvas.Pt, +t: Turn) -> Turn:
  match a:
    case Canvas.Pt{ax, ay}:
      match b:
        case Canvas.Pt{+bx, +by}:
          match c:
            case Canvas.Pt{cx, cy}:
              +ux = (bx - ax : F32)
              +uy = (by - ay : F32)
              +vx = (cx - bx : F32)
              +vy = (cy - by : F32)
              turn_add(t, ((ux * vy : F32) - (uy * vx : F32) : F32), ((ux * vx : F32) + (uy * vy : F32) : F32))

def turns(xs: List<&2, Canvas.Pt>, ys: List<&2, Canvas.Pt>, zs: List<&2, Canvas.Pt>, +t: Turn) -> Turn:
  match xs:
    case Nil{}:
      t
    case Con{a, xt}:
      match ys:
        case Nil{}:
          t
        case Con{b, yt}:
          match zs:
            case Nil{}:
              t
            case Con{c, zt}:
              turns(xt, yt, zt, turn_at(a, b, c, t))

# (the list turned by one: its first point last)
def rot1(xs: List<&2, Canvas.Pt>) -> List<&2, Canvas.Pt>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{p, t}:
      List.append(&2, Canvas.Pt, t, [p])

def turn_convex(t: Turn) -> Bool:
  match t:
    case Turn{+pos, +neg, sum}:
      +one_way = Bool.xor(U32.is_eq(pos, 0), U32.is_eq(neg, 0))
      Bool.and(one_way, (F32.abs((F32.abs(sum) - tau() : F32)) < 0.001 : F32))

# convex and simple: every turn the same way, and one turn in all
def is_convex(+p: List<&2, Canvas.Pt>) -> Bool:
  +n = List.length(&2, Canvas.Pt, p)
  +r1 = rot1(p)
  Bool.and((n >= 3n : Nat), turn_convex(turns(p, r1, rot1(r1), Turn{0, 0, 0.0})))

# ---- fill --------------------------------------------------------------------------

def conv_or_wind(cv: Bool, +s: Surface, +p: List<&2, Canvas.Pt>, +odd: Bool) -> Surface:
  match cv:
    case True{}:
      conv_item(s, p)
    case False{}:
      wind_item(s, [p], odd)

def fill_poly(many: Bool, +s: Surface, +subs: List<&2, Sub>) -> Surface:
  match many:
    case True{}:
      wind_item(s, pts_of_subs(subs), st_odd(st_of(s)))
    case False{}:
      +p = Canvas.unclose(Canvas.dedup(sub_pts(first_sub(subs))))
      conv_or_wind(is_convex(p), s, p, st_odd(st_of(s)))

def fill_big(big: Bool, +s: Surface, +subs: List<&2, Sub>) -> Surface:
  match big:
    case True{}:
      cmds_fill_item(s, subs)
    case False{}:
      +many = Bool.or((List.length(&2, Sub, subs) > 1n : Nat), (List.length(&2, Canvas.Pt, sub_pts(first_sub(subs))) > 64n : Nat))
      fill_poly(many, s, subs)

def fill_paths(+s: Surface, +subs: List<&2, Sub>) -> Surface:
  fill_big((streams_len(subs) > 192n : Nat), s, subs)

def fill_single(+s: Surface, sp: Sub) -> Surface:
  match sp:
    case SOval{ox, oy, r, a0, sw}:
      circle_item(s, ox, oy, r, 0.0)
    case SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}:
      fill_paths(s, [SPath{closed, curved, np, sx, sy, cx, cy, rc, rp}])

def fill_subs(+s: Surface, subs: List<&2, Sub>) -> Surface:
  match subs:
    case Nil{}:
      s
    case Con{sp, t}:
      match t:
        case Nil{}:
          fill_single(s, sp)
        case Con{sp2, t2}:
          fill_paths(s, sp <> (sp2 <> t2))

# The path filled by the fill rule, the path kept (cairo_fill_preserve).
def fill_preserve(+s: Surface) -> Surface:
  fill_subs(s, filter_has(List.reverse(&2, Sub, path_of(s)), 3))

# The path filled, then cleared (cairo_fill).
def fill(+s: Surface) -> Surface:
  new_path(fill_preserve(s))

# A rectangle filled, the path untouched (tiny-skia's fill_rect; the page's
# fillRect).
def fill_rect(+s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  rect_item(1, s, x, y, w, h, st_rgba(st_of(s)))

# The whole surface filled with the source (cairo_paint).
def paint(+s: Surface) -> Surface:
  rect_item(1, s, 0.0, 0.0, U32.to_f32(width(s)), U32.to_f32(height(s)), st_rgba(st_of(s)))

# A rectangle cleared to transparent black, its edges rounded to whole pixels
# (the page's clearRect, as Chrome's).
def clear_rect(+s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  +x2 = Bool.pick(F32, (w < 0.0 : F32), (x + w : F32), x)
  +y2 = Bool.pick(F32, (h < 0.0 : F32), (y + h : F32), y)
  +cx = fround(x2)
  +cy = fround(y2)
  rect_item(2, s, cx, cy, (fround((x2 + F32.abs(w) : F32)) - cx : F32), (fround((y2 + F32.abs(h) : F32)) - cy : F32), [0, 0, 0, 0])

# ---- stroke ------------------------------------------------------------------------

def pt_add(p: Canvas.Pt, +dx: F32, +dy: F32) -> Canvas.Pt:
  match p:
    case Canvas.Pt{x, y}:
      Canvas.Pt{(x + dx : F32), (y + dy : F32)}

def area(xs: List<&2, Canvas.Pt>, +first: Canvas.Pt) -> F32:
  match xs:
    case Nil{}:
      0.0
    case Con{+u, +t}:
      +v = hd_pt(t, first)
      (((Canvas.pt_x(u) * Canvas.pt_y(v) : F32) - (Canvas.pt_x(v) * Canvas.pt_y(u) : F32) : F32) + area(t, first) : F32)

def turned_if(back: Bool, p: List<&2, Canvas.Pt>) -> List<&2, Canvas.Pt>:
  match back:
    case True{}:
      List.reverse(&2, Canvas.Pt, p)
    case False{}:
      p

# (each polygon turned the same way, so where they overlap they add up)
def oriented(pss: List<&2, List<&2, Canvas.Pt>>) -> List<&2, List<&2, Canvas.Pt>>:
  match pss:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      +ar = area(p, hd_pt(p, Canvas.Pt{0.0, 0.0}))
      turned_if((ar < 0.0 : F32), p) <> oriented(t)

# one convex polygon by its edges, else the union of them by nonzero
def polys_put(+s: Surface, pss: List<&2, List<&2, Canvas.Pt>>) -> Surface:
  match pss:
    case Nil{}:
      s
    case Con{+p, t}:
      match t:
        case Nil{}:
          conv_or_wind(is_convex(p), s, p, False{})
        case Con{q, t2}:
          wind_item(s, oriented(p <> (q <> t2)), False{})

# one open segment's stroke: a quad, and with square caps a half-width
# rectangle past each end
def seg_square(sq: Bool, +quad: List<&2, Canvas.Pt>, +a: Canvas.Pt, +b: Canvas.Pt, +nx: F32, +ny: F32, +ux: F32, +uy: F32) -> List<&2, List<&2, Canvas.Pt>>:
  match sq:
    case False{}:
      [quad]
    case True{}:
      +c0 : List<&2, Canvas.Pt> = [pt_add(a, nx, ny), pt_add(a, neg(nx), neg(ny)), pt_add(a, (neg(nx) - ux : F32), (neg(ny) - uy : F32)), pt_add(a, (nx - ux : F32), (ny - uy : F32))]
      +c1 : List<&2, Canvas.Pt> = [pt_add(b, nx, ny), pt_add(b, (nx + ux : F32), (ny + uy : F32)), pt_add(b, (ux - nx : F32), (uy - ny : F32)), pt_add(b, neg(nx), neg(ny))]
      [quad, c0, c1]

def seg_polys(+s: Surface, ps: List<&2, Canvas.Pt>) -> Surface:
  match ps:
    case Nil{}:
      s
    case Con{+a, t}:
      +b = hd_pt(t, a)
      +h = (st_lw(st_of(s)) / 2.0 : F32)
      +dx = (Canvas.pt_x(b) - Canvas.pt_x(a) : F32)
      +dy = (Canvas.pt_y(b) - Canvas.pt_y(a) : F32)
      +l = F32.sqrt(((dx * dx : F32) + (dy * dy : F32) : F32))
      +ux = (dx / l : F32)
      +uy = (dy / l : F32)
      +nx = neg((uy * h : F32))
      +ny = (ux * h : F32)
      +quad : List<&2, Canvas.Pt> = [pt_add(a, nx, ny), pt_add(b, nx, ny), pt_add(b, neg(nx), neg(ny)), pt_add(a, neg(nx), neg(ny))]
      polys_put(s, seg_square(U32.is_eq(st_cap(st_of(s)), 2), quad, a, b, nx, ny, (ux * h : F32), (uy * h : F32)))

def stroke_one(one: Bool, +s: Surface, +sp: Sub) -> Surface:
  match one:
    case True{}:
      seg_polys(s, Canvas.dedup(sub_pts(sp)))
    case False{}:
      cmds_stroke_item(s, [sp])

def stroke_single(+s: Surface, sp: Sub) -> Surface:
  match sp:
    case SOval{+ox, +oy, +r, a0, sw}:
      +h = (st_lw(st_of(s)) / 2.0 : F32)
      circle_item(s, ox, oy, (r + h : F32), fmax(0.0, (r - h : F32)))
    case SPath{+closed, curved, +np, sx, sy, cx, cy, rc, rp}:
      +one = Bool.and(Bool.not(closed), Bool.and((np < 3 : U32), Bool.not(U32.is_eq(st_cap(st_of(s)), 1))))
      stroke_one(one, s, SPath{closed, curved, np, sx, sy, cx, cy, rc, rp})

def stroke_drawn(+s: Surface, d: List<&2, Sub>) -> Surface:
  match d:
    case Nil{}:
      s
    case Con{sp, t}:
      match t:
        case Nil{}:
          stroke_single(s, sp)
        case Con{sp2, t2}:
          cmds_stroke_item(s, sp <> (sp2 <> t2))

def stroke_if(yes: Bool, +s: Surface) -> Surface:
  match yes:
    case False{}:
      s
    case True{}:
      stroke_drawn(s, filter_has(List.reverse(&2, Sub, path_of(s)), 2))

# The path stroked with the line width, cap and join, the path kept
# (cairo_stroke_preserve). A line width of 0 draws nothing.
def stroke_preserve(+s: Surface) -> Surface:
  stroke_if((st_lw(st_of(s)) > 0.0 : F32), s)

# The path stroked, then cleared (cairo_stroke).
def stroke(+s: Surface) -> Surface:
  new_path(stroke_preserve(s))

def rect_sub(+x: F32, +y: F32, +w: F32, +h: F32) -> Sub:
  +x1 = (x + w : F32)
  +y1 = (y + h : F32)
  close_if(True{}, lines_go([Canvas.Pt{x1, y}, Canvas.Pt{x1, y1}, Canvas.Pt{x, y1}], fresh_sub(x, y)))

def stroke_rect_by(as_path: Bool, +s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  match as_path:
    case True{}:
      with_path(stroke_preserve(with_path(s, [rect_sub(x, y, w, h)])), path_of(s))
    case False{}:
      +l = (st_lw(st_of(s)) / 2.0 : F32)
      +l2 = (l * 2.0 : F32)
      +inner = Bool.pick(List<&2, U32>, Bool.or((l2 >= w : F32), (l2 >= h : F32)), Nil{}, qrect(s, (x + l : F32), (y + l : F32), (w - l2 : F32), (h - l2 : F32)))
      rect_ring(1, s, qrect(s, (x - l : F32), (y - l : F32), (w + l2 : F32), (h + l2 : F32)), st_rgba(st_of(s)), inner)

def stroke_rect_go(none: Bool, +as_path: Bool, +s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  match none:
    case True{}:
      s
    case False{}:
      stroke_rect_by(as_path, s, x, y, w, h)

# A rectangle's outline, the line width wide and centred on it, the path
# untouched (the page's strokeRect): with miter joins (within a miter limit
# of at least sqrt 2) one ring, the outer rectangle less the inner, each
# axis covered as a rectangle's, as Chrome's; with bevel or round joins, or a
# side of 0, the rectangle's path stroked.
def stroke_rect(+s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  +x2 = Bool.pick(F32, (w < 0.0 : F32), (x + w : F32), x)
  +y2 = Bool.pick(F32, (h < 0.0 : F32), (y + h : F32), y)
  +aw = F32.abs(w)
  +ah = F32.abs(h)
  +st = st_of(s)
  +none = Bool.or(Bool.and(F32.is_eq(aw, 0.0), F32.is_eq(ah, 0.0)), Bool.not((st_lw(st) > 0.0 : F32)))
  +as_path = Bool.or(Bool.or(Bool.not(U32.is_eq(st_join(st), 0)), (st_miter(st) < 1.4142135 : F32)), Bool.or(F32.is_eq(aw, 0.0), F32.is_eq(ah, 0.0)))
  stroke_rect_go(none, as_path, s, x2, y2, aw, ah)

# ---- clip --------------------------------------------------------------------------

def put_all(its: List<&2, List<&2, U32>>, +s: Surface) -> Surface:
  match its:
    case Nil{}:
      s
    case Con{+it, t}:
      put_all(t, put(s, it))

# (the clip as items: its rectangle (kind 9), then its paths (kind 16))
def clip_emit(c: Clip, +s: Surface) -> Surface:
  match c:
    case Clip{+x0, +y0, +x1, +y1, +shapes}:
      put_all(List.reverse(&2, List<&2, U32>, shapes), put(with_clip(s, Clip{x0, y0, x1, y1, shapes}), [5, 9, x0, y0, x1, y1]))

def clip_rect_q(c: Clip, +s: Surface, +a: F32, +b: F32, +e: F32, +f: F32) -> Surface:
  match c:
    case Clip{x0, y0, x1, y1, shapes}:
      +nx0 = fmax(fmax(a, U32.to_f32(x0)), 0.0)
      +ny0 = fmax(fmax(b, U32.to_f32(y0)), 0.0)
      +nx1 = fmin(fmin(e, U32.to_f32(x1)), U32.to_f32(w4(s)))
      +ny1 = fmin(fmin(f, U32.to_f32(y1)), U32.to_f32(h4(s)))
      clip_emit(Clip{to_u(nx0), to_u(ny0), to_u(fmax(nx1, nx0)), to_u(fmax(ny1, ny0)), shapes}, s)

# The clip intersected with an axis-aligned rectangle, by its coverage; the
# path untouched.
def clip_rect(+s: Surface, +x: F32, +y: F32, +w: F32, +h: F32) -> Surface:
  +xa = fmin(x, (x + w : F32))
  +ya = fmin(y, (y + h : F32))
  +xb = fmax(x, (x + w : F32))
  +yb = fmax(y, (y + h : F32))
  clip_rect_q(clip_of(s), s, fround((xa * 4.0 : F32)), fround((ya * 4.0 : F32)), fround((xb * 4.0 : F32)), fround((yb * 4.0 : F32)))

# (polygons of 3 points or more)
def polys3(pss: List<&2, List<&2, Canvas.Pt>>) -> List<&2, List<&2, Canvas.Pt>>:
  match pss:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      +rest = polys3(t)
      Bool.pick(List<&2, List<&2, Canvas.Pt>>, (List.length(&2, Canvas.Pt, p) >= 3n : Nat), p <> rest, rest)

def unclosed_all(pss: List<&2, List<&2, Canvas.Pt>>) -> List<&2, List<&2, Canvas.Pt>>:
  match pss:
    case Nil{}:
      Nil{}
    case Con{p, t}:
      Canvas.unclose(Canvas.dedup(p)) <> unclosed_all(t)

def in2(+v: F32, +lo: F32, +hi: F32) -> Bool:
  Bool.or(F32.is_eq(v, lo), F32.is_eq(v, hi))

# (four values that take exactly two)
def two_of(+a: F32, +b: F32, +c: F32, +d: F32) -> Bool:
  +lo = fmin(fmin(a, b), fmin(c, d))
  +hi = fmax(fmax(a, b), fmax(c, d))
  Bool.and((lo < hi : F32), Bool.and(Bool.and(in2(a, lo, hi), in2(b, lo, hi)), Bool.and(in2(c, lo, hi), in2(d, lo, hi))))

def side(+a: Canvas.Pt, +b: Canvas.Pt) -> Bool:
  Bool.or(F32.is_eq(Canvas.pt_x(a), Canvas.pt_x(b)), F32.is_eq(Canvas.pt_y(a), Canvas.pt_y(b)))

# (an axis-aligned rectangle of four points: each side along an axis, two xs and two ys)
def axis4(+a: Canvas.Pt, +b: Canvas.Pt, +c: Canvas.Pt, +d: Canvas.Pt) -> Bool:
  +sides = Bool.and(Bool.and(side(a, b), side(b, c)), Bool.and(side(c, d), side(d, a)))
  Bool.and(sides, Bool.and(two_of(Canvas.pt_x(a), Canvas.pt_x(b), Canvas.pt_x(c), Canvas.pt_x(d)), two_of(Canvas.pt_y(a), Canvas.pt_y(b), Canvas.pt_y(c), Canvas.pt_y(d))))

# (the one polygon of a path that is an axis-aligned rectangle, or Nil)
def rect_poly(pss: List<&2, List<&2, Canvas.Pt>>) -> List<&2, Canvas.Pt>:
  match pss:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      +n4 = Bool.and(List.is_empty(&2, List<&2, Canvas.Pt>, t), Nat.is_eq(List.length(&2, Canvas.Pt, p), 4n))
      +z : Canvas.Pt = Canvas.Pt{0.0, 0.0}
      +a = hd_pt(p, z)
      +b = hd_pt(List.drop(&2, Canvas.Pt, p, 1n), z)
      +c = hd_pt(List.drop(&2, Canvas.Pt, p, 2n), z)
      +d = hd_pt(List.drop(&2, Canvas.Pt, p, 3n), z)
      Bool.pick(List<&2, Canvas.Pt>, Bool.and(n4, axis4(a, b, c, d)), p, Nil{})

# (a clip by a path: kind 16, as kind 6 with no colour, its box 0 0 0 0 when
# it reaches no pixel (then it clips everything))
def shape_item(+s: Surface, +pss: List<&2, List<&2, Canvas.Pt>>) -> List<&2, U32>:
  +rw = rows_of(bx_polys(pss, bx_empty()), 0.0, width(s), height(s))
  item(cat([[16, 0, 0, 0, 0, bit(st_odd(st_of(s)))], Bool.pick(List<&2, U32>, rows_ok(rw), rows_list(rw), [0, 0, 0, 0]), polys_edges(pss)]))

def clip_shape(c: Clip, +s: Surface, +shape: List<&2, U32>) -> Surface:
  match c:
    case Clip{x0, y0, x1, y1, shapes}:
      clip_emit(Clip{x0, y0, x1, y1, shape <> shapes}, s)

def clip_box(b: Bx, +s: Surface) -> Surface:
  match b:
    case Bx{+x0, +y0, x1, y1}:
      clip_rect(s, x0, y0, (x1 - x0 : F32), (y1 - y0 : F32))

def clip_by(is_rect: Bool, +s: Surface, +rp: List<&2, Canvas.Pt>, +pss: List<&2, List<&2, Canvas.Pt>>) -> Surface:
  match is_rect:
    case True{}:
      clip_box(bx_pts(rp, bx_empty()), s)
    case False{}:
      clip_shape(clip_of(s), s, shape_item(s, pss))

# The clip intersected with the path, by the fill rule; the path kept
# (cairo_clip_preserve). An axis-aligned rectangle clips by its coverage, as
# clip_rect; any other path by winding.
def clip_preserve(+s: Surface) -> Surface:
  +pss = polys3(unclosed_all(pts_of_subs(List.reverse(&2, Sub, path_of(s)))))
  +rp = rect_poly(pss)
  clip_by(Bool.not(List.is_empty(&2, Canvas.Pt, rp)), s, rp, pss)

# The clip intersected with the path, then the path cleared (cairo_clip).
def clip(+s: Surface) -> Surface:
  new_path(clip_preserve(s))

# No clip: the whole surface (cairo_reset_clip).
def reset_clip(+s: Surface) -> Surface:
  clip_emit(Clip{0, 0, w4(s), h4(s), Nil{}}, s)

# ---- text --------------------------------------------------------------------------

def codes_of(cs: List<&2, Char>) -> List<&2, U32>:
  match cs:
    case Nil{}:
      Nil{}
    case Con{c, t}:
      +u = Char.to_u32(c)
      +blank = Bool.or(Bool.or(U32.is_eq(u, 9), U32.is_eq(u, 10)), Bool.or(U32.is_eq(u, 12), U32.is_eq(u, 13)))
      Bool.pick(U32, blank, 32, u) <> codes_of(t)

# kinds 8 (filled) and 15 (stroked): a line of text in the Spleen 8x16 font,
# its cell's top left at (x, y) rounded to whole pixels, each glyph 8 x 16
# pixels times the scale (at least 1); a stroke is the line width rounded (at
# least 1 pixel), half of it (rounded up) outside the ink
def text_item(+stroked: Bool, +s: Surface, +x: F32, +y: F32, +text: String, +scale: U32) -> Surface:
  +codes = codes_of(String.to_list(text))
  +n = u32_len(codes)
  +sc = U32.max(1, scale)
  +lh = U32.to_f32((16 * sc : U32))
  +dw = U32.to_f32(((n * 8 : U32) * sc : U32))
  +dx = fround(x)
  +dy = fround(y)
  +lw = Bool.pick(U32, stroked, U32.max(1, to_u(fround(st_lw(st_of(s))))), 0)
  +ro = ((lw + 1 : U32) / 2 : U32)
  +rof = U32.to_f32(ro)
  +r0 = to_u((dy - rof : F32))
  +r1 = to_u(fmin(U32.to_f32(height(s)), ((dy + lh : F32) + rof : F32)))
  +c0 = to_u((dx - rof : F32))
  +c1 = to_u(fmin(U32.to_f32(width(s)), ((dx + dw : F32) + rof : F32)))
  +ok = Bool.and((n > 0 : U32), Bool.and((r1 > r0 : U32), (c1 > c0 : U32)))
  +kind = Bool.pick(U32, stroked, 15, 8)
  +radii = Bool.pick(List<&2, U32>, stroked, [(lw - ro : U32), ro], Nil{})
  put_if(ok, s, item(cat([[kind], st_rgba(st_of(s)), [r0, r1, c0, c1, to_u((dx + 4194304.0 : F32)), to_u((dy + 4194304.0 : F32)), sc], radii, codes])))

# A line of text filled in the bitmap font, its cell's top left at (x, y)
# (not its baseline, which is 13 * scale pixels down), each glyph 8 x 16
# pixels times `scale`. Tab, newline, form feed and return draw as spaces; a
# character outside ASCII and Latin-1 draws as a box.
def show_text(+s: Surface, +x: F32, +y: F32, +text: String, +scale: U32) -> Surface:
  text_item(False{}, s, x, y, text, scale)

# A line of text stroked in the bitmap font: its ink's outline, the line
# width wide.
def stroke_text(+s: Surface, +x: F32, +y: F32, +text: String, +scale: U32) -> Surface:
  text_item(True{}, s, x, y, text, scale)

# A line of text's advance in pixels: 8 * scale a character.
def text_width(+text: String, +scale: U32) -> U32:
  ((U32.from_nat(List.length(&2, Char, String.to_list(text))) * 8 : U32) * U32.max(1, scale) : U32)

# ---- pixels ------------------------------------------------------------------------

# The surface's pixels: r, g, b, a (0..255, straight alpha) for each pixel,
# rows top to bottom, w * h * 4 numbers.
def pixels(+s: Surface) -> List<&2, U32>:
  Canvas.pixels(display_list(s), width(s), height(s), 0, 0, width(s), height(s))

def pack(xs: List<&2, U32>) -> U32:
  match xs:
    case Con{+r, t1}:
      match t1:
        case Con{+g, t2}:
          match t2:
            case Con{+b, t3}:
              match t3:
                case Con{+a, t4}:
                  ((((r * 16777216 : U32) + (g * 65536 : U32) : U32) + (b * 256 : U32) : U32) + a : U32)
                case Nil{}:
                  0
            case Nil{}:
              0
        case Nil{}:
          0
    case Nil{}:
      0

# One pixel as 0xRRGGBBAA; outside the surface, 0 (transparent black).
def pixel(+s: Surface, +x: U32, +y: U32) -> U32:
  pack(Canvas.pixels(display_list(s), width(s), height(s), x, y, 1, 1))
