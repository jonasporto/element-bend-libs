import Base
import element-font@0.1.0.0/font.bend as Font
import element-font@0.1.0.0/spleen8x16.bend as Spleen

# A canvas's pixels, from its display list. The page's 2D context (HTML's
# canvas 2D), or draw.bend's surface, keeps what was drawn as a flat list of
# numbers; each item is its length (the numbers after it) then its kind:
#   1 fill, 2 clear, 3 copy (putImageData): a rectangle, 12 numbers:
#     x0, y0, x1, y1 in quarter pixels; r, g, b, a; an inner rectangle taken
#     out of it (strokeRect's ring; 0 0 0 0 for none)
#   5 a convex polygon: r, g, b, a, the rows it reaches (y0, y1) and the
#     columns (x0, x1), then per edge its unit normal a, b (pointing inside,
#     scaled by 16384 and biased by 32768) and a point x, y on it (in pixels,
#     scaled by 256 and biased by 4194304): a*(X - x) + b*(Y - y) is the
#     signed distance of (X, Y) to it
#   6 a polygon by winding: r, g, b, a, the even-odd rule (1) or nonzero (0),
#     the rows and columns it reaches, then per edge x0, y0, x1, y1 in pixels,
#     scaled by 256 and biased by 4194304
#   7 a circle (an oval op): r, g, b, a, its rows and columns, then its
#     centre x, y, its radius and an inner radius taken out of it (a stroke's
#     ring), in pixels scaled by 256 and biased by 4194304; an inner radius
#     of 0 (not biased) is none
#   8 text: r, g, b, a, its rows and columns, then the cell's left and top
#     in whole device pixels biased by 4194304, the scale (a glyph is 8 x 16
#     pixels of Spleen 8x16, each sc x sc: the layout's font and scale), then
#     the characters' codes, one cell each
#   16 a clip by a path: as kind 6 (its colour unread), a polygon by
#     winding whose coverage multiplies the clip's for the items after it,
#     until the next clip (kind 9), which comes first with the clip's
#     rectangle; several in a row intersect
#   15 stroked text: as 8, with an inner and an outer radius in whole device
#     pixels after the scale, before the codes: an inked pixel within the
#     inner radius of one that is not, or a pixel not inked within the outer
#     radius of one that is (a square around it), is the stroke's
#   9 a clip: x0, y0, x1, y1 in quarter pixels; the items after it are
#     covered within it (their coverage scaled by its, a rectangle's), until
#     the next clip (the whole canvas when the context has none);
#     putImageData's copies ignore it, as HTML's
#   10 a stroke (device space; the context sends it when its transform keeps
#     circles circles): r, g, b, a, its rows and columns, the half width (in
#     pixels scaled by 256), the cap (0 butt, 1 round, 2 square), the join
#     (0 miter, 1 bevel, 2 round), the miter limit (scaled by 256), then per subpath: closed (1)
#     or not, the count of its numbers, then its path: a start x, y, then
#     commands, 1 x y a line, 2 cx cy x y a quadratic, 3 c1x c1y c2x c2y x y
#     a cubic Bézier (each coordinate in pixels scaled by 256 and biased by
#     4194304), flattened here within 0.02 px. It is built here: a quad per segment, a cap at each
#     open end, a join at each corner, each polygon turned the same way, and
#     covered as kind 6 (nonzero), the union of them
#   11 a fill by winding of paths as kind 10 gives them: r, g, b, a, the
#     even-odd rule (1) or nonzero (0), its rows and columns, then per
#     subpath the count of its numbers and its path (each closed)
#   12 an image (drawImage of a canvas): its rows and columns, its left and
#     top in whole device pixels biased by 4194304, its width, then its
#     pixels r, g, b, a, row by row; each composited source-over at its place
#     (the context's globalAlpha already in its a)
#   13 a gradient, the paint of the item after it (whose own colour is not
#     used): linear (0) or radial (1, two circles about one centre), the
#     context's globalAlpha (0..255), the rows of that item, then x0, y0, x1,
#     y1, r0, r1 (pixels scaled by 256 and biased by 4194304; r0, r1 0 for a
#     linear one), the stop count, and each stop: its offset (scaled by
#     65536: 0.5 is exact, where 65535 put it past a t of 0.5), r, g, b, a. Measured on Chrome for Testing 2026-12-01: the
#     channels interpolate in straight alpha, each rounded half down; a t on
#     two stops of one offset takes the later one
# The colour's channels are 0..255, the context's globalAlpha already in a.
# Items composite in order, source-over, in straight (not premultiplied)
# alpha, over transparent black.
#
# Coverage, 0..255. These are Chrome's rules, measured on Chrome for
# Testing 2026-12-01 (a differential test drawing the same shapes in both):
# - a rectangle: along each axis the length of its span inside the pixel,
#   the two axes combined by their minimum (fillRect(0.75, 0.5, 2, 2)'s
#   corner is 64, not the area's 32), less the inner rectangle's;
# - a convex polygon: each edge covers by 0.5 plus the distance from the
#   pixel's centre to it, clamped to 0..1, the edges combined by their
#   minimum (a 1 px stroke's pixel beside its diagonal is 75, the area's 64);
# - any other polygon: 16 samples (4 x 4) by the winding rule;
# - a circle: 0.5 + (r^2 - |p|^2) / (2 |p|), clamped, p the pixel's centre
#   from the circle's (the implicit function's distance, not the true one:
#   Chrome's circle is 253 where the true distance gives 242); a ring is the
#   outer circle's less the inner's.
# A clear takes away its coverage of what is there (destination-out); the
# context snaps clearRect to whole pixels, as Chrome does.

type Ln is Data:
  Ln{a: F32, b: F32, x: F32, y: F32}

type Sg is Data:
  Sg{x0: F32, y0: F32, x1: F32, y1: F32}

type CI is Data:
  Rect{kind: U32, x0: U32, y0: U32, x1: U32, y1: U32, r: U32, g: U32, b: U32, a: U32, ix0: U32, iy0: U32, ix1: U32, iy1: U32}
  Conv{r: U32, g: U32, b: U32, a: U32, ry0: U32, ry1: U32, rx0: U32, rx1: U32, ls: List<&2, Ln>}
  Wind{r: U32, g: U32, b: U32, a: U32, odd: Bool, ry0: U32, ry1: U32, rx0: U32, rx1: U32, ss: List<&2, Sg>}
  Oval{r: U32, g: U32, b: U32, a: U32, ry0: U32, ry1: U32, rx0: U32, rx1: U32, cx: F32, cy: F32, ro: F32, ri: F32, hole: Bool}
  Glyphs{r: U32, g: U32, b: U32, a: U32, ry0: U32, ry1: U32, rx0: U32, rx1: U32, x: U32, y: U32, sc: U32, ri: U32, ro: U32, gs: List<&2, Spleen.G>}
  Clip{x0: U32, y0: U32, x1: U32, y1: U32}
  ClipW{w: CI}
  Img{ry0: U32, ry1: U32, rx0: U32, rx1: U32, x: U32, y: U32, w: U32, rows: List<&2, List<&2, U32>>}
  Grad{mode: U32, ga: U32, ry0: U32, ry1: U32, ax: F32, ay: F32, bx: F32, by: F32, r0: F32, r1: F32, stops: List<&2, Stop>}
  Pat{ga: U32, ry0: U32, ry1: U32, x: U32, y: U32, w: U32, h: U32, rep: U32, rows: List<&2, List<&2, U32>>}

# (a list cut in two: its first numbers and the rest)
type Stop is Data:
  Stop{o: F32, r: U32, g: U32, b: U32, a: U32}

type Cut is Data:
  Cut{head: List<&2, U32>, rest: List<&2, U32>}

type P4 is Data:
  P4{r: U32, g: U32, b: U32, a: U32}

# (an item that paints nothing: what a malformed one decodes to)
def nothing() -> CI:
  Rect{1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}

def rect_of(+k: U32, xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+x0, t1}:
      match t1:
        case Con{+y0, t2}:
          match t2:
            case Con{+x1, t3}:
              match t3:
                case Con{+y1, t4}:
                  match t4:
                    case Con{+r, t5}:
                      match t5:
                        case Con{+g, t6}:
                          match t6:
                            case Con{+b, t7}:
                              match t7:
                                case Con{+a, t8}:
                                  match t8:
                                    case Con{+ix0, t9}:
                                      match t9:
                                        case Con{+iy0, t10}:
                                          match t10:
                                            case Con{+ix1, t11}:
                                              match t11:
                                                case Con{+iy1, t12}:
                                                  Rect{k, x0, y0, x1, y1, r, g, b, a, ix0, iy0, ix1, iy1}
                                                case Nil{}:
                                                  nothing()
                                            case Nil{}:
                                              nothing()
                                        case Nil{}:
                                          nothing()
                                    case Nil{}:
                                      nothing()
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()


# (a fixed-point number back to pixels: (v - bias) / scale)
def fx(+v: U32, +bias: F32, +scale: F32) -> F32:
  +f = U32.to_f32(v)
  ((f - bias : F32) / scale : F32)

def lines_of(n: Nat, xs: List<&2, U32>) -> List<&2, Ln>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Con{+a, t1}:
          match t1:
            case Con{+b, t2}:
              match t2:
                case Con{+x, t3}:
                  match t3:
                    case Con{+y, t4}:
                      Ln{fx(a, 32768.0, 16384.0), fx(b, 32768.0, 16384.0), fx(x, 4194304.0, 256.0), fx(y, 4194304.0, 256.0)} <> lines_of(k, t4)
                    case Nil{}:
                      Nil{}
                case Nil{}:
                  Nil{}
            case Nil{}:
              Nil{}
        case Nil{}:
          Nil{}

def segs_of(n: Nat, xs: List<&2, U32>) -> List<&2, Sg>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Con{+x0, t1}:
          match t1:
            case Con{+y0, t2}:
              match t2:
                case Con{+x1, t3}:
                  match t3:
                    case Con{+y1, t4}:
                      Sg{fx(x0, 4194304.0, 256.0), fx(y0, 4194304.0, 256.0), fx(x1, 4194304.0, 256.0), fx(y1, 4194304.0, 256.0)} <> segs_of(k, t4)
                    case Nil{}:
                      Nil{}
                case Nil{}:
                  Nil{}
            case Nil{}:
              Nil{}
        case Nil{}:
          Nil{}

def poly_make(is_wind: Bool, +odd: Bool, +r: U32, +g: U32, +b: U32, +a: U32, +ry0: U32, +ry1: U32, +rx0: U32, +rx1: U32, +es: List<&2, U32>) -> CI:
  match is_wind:
    case True{}:
      Wind{r, g, b, a, odd, ry0, ry1, rx0, rx1, segs_of(List.length(&2, U32, es), es)}
    case False{}:
      Conv{r, g, b, a, ry0, ry1, rx0, rx1, lines_of(List.length(&2, U32, es), es)}

def poly_box(is_wind: Bool, +odd: Bool, +r: U32, +g: U32, +b: U32, +a: U32, xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+ry0, t1}:
      match t1:
        case Con{+ry1, t2}:
          match t2:
            case Con{+rx0, t3}:
              match t3:
                case Con{+rx1, t4}:
                  poly_make(is_wind, odd, r, g, b, a, ry0, ry1, rx0, rx1, t4)
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

def poly_rest(is_wind: Bool, +r: U32, +g: U32, +b: U32, +a: U32, xs: List<&2, U32>) -> CI:
  match is_wind:
    case True{}:
      match xs:
        case Con{+rule, t1}:
          poly_box(True{}, U32.is_eq(rule, 1), r, g, b, a, t1)
        case Nil{}:
          nothing()
    case False{}:
      poly_box(False{}, False{}, r, g, b, a, xs)

# (a polygon's head: r, g, b, a, then for kind 6 its rule, then its rows and
# columns; the rest are its edges)
def poly_of(+is_wind: Bool, xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+r, t1}:
      match t1:
        case Con{+g, t2}:
          match t2:
            case Con{+b, t3}:
              match t3:
                case Con{+a, t4}:
                  poly_rest(is_wind, r, g, b, a, t4)
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

def decode_p(poly: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match poly:
    case True{}:
      poly_of(U32.is_eq(k, 6), xs)
    case False{}:
      rect_of(k, xs)

def oval_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+r, t1}:
      match t1:
        case Con{+g, t2}:
          match t2:
            case Con{+b, t3}:
              match t3:
                case Con{+a, t4}:
                  match t4:
                    case Con{+ry0, t5}:
                      match t5:
                        case Con{+ry1, t6}:
                          match t6:
                            case Con{+rx0, t7}:
                              match t7:
                                case Con{+rx1, t8}:
                                  match t8:
                                    case Con{+cx, t9}:
                                      match t9:
                                        case Con{+cy, t10}:
                                          match t10:
                                            case Con{+ro, t11}:
                                              match t11:
                                                case Con{+ri, t12}:
                                                  Oval{r, g, b, a, ry0, ry1, rx0, rx1, fx(cx, 4194304.0, 256.0), fx(cy, 4194304.0, 256.0), fx(ro, 4194304.0, 256.0), fx(ri, 4194304.0, 256.0), Bool.not(U32.is_zero(ri))}
                                                case Nil{}:
                                                  nothing()
                                            case Nil{}:
                                              nothing()
                                        case Nil{}:
                                          nothing()
                                    case Nil{}:
                                      nothing()
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

# (the glyphs looked up once, when the item is read)
def glyphs_of(xs: List<&2, U32>) -> List<&2, Spleen.G>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+c, t}:
      Font.glyph(c) <> glyphs_of(t)

# (text's last numbers: a stroke's two radii, then the codes; a fill's radii are 0)
def text_tail(stroked: Bool, +r: U32, +g: U32, +b: U32, +a: U32, +ry0: U32, +ry1: U32, +rx0: U32, +rx1: U32, +x: U32, +y: U32, +sc: U32, xs: List<&2, U32>) -> CI:
  match stroked:
    case False{}:
      Glyphs{r, g, b, a, ry0, ry1, rx0, rx1, x, y, U32.max(1, sc), 0, 0, glyphs_of(xs)}
    case True{}:
      match xs:
        case Con{+ri, t1}:
          match t1:
            case Con{+ro, t2}:
              Glyphs{r, g, b, a, ry0, ry1, rx0, rx1, x, y, U32.max(1, sc), ri, U32.max(1, ro), glyphs_of(t2)}
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()

def text_of(stroked: Bool, xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+r, t1}:
      match t1:
        case Con{+g, t2}:
          match t2:
            case Con{+b, t3}:
              match t3:
                case Con{+a, t4}:
                  match t4:
                    case Con{+ry0, t5}:
                      match t5:
                        case Con{+ry1, t6}:
                          match t6:
                            case Con{+rx0, t7}:
                              match t7:
                                case Con{+rx1, t8}:
                                  match t8:
                                    case Con{+x, t9}:
                                      match t9:
                                        case Con{+y, t10}:
                                          match t10:
                                            case Con{+sc, t11}:
                                          text_tail(stroked, r, g, b, a, ry0, ry1, rx0, rx1, x, y, sc, t11)
                                            case Nil{}:
                                              nothing()
                                        case Nil{}:
                                          nothing()
                                    case Nil{}:
                                      nothing()
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

def decode_o(is_oval: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_oval:
    case True{}:
      oval_of(xs)
    case False{}:
      decode_p(U32.is_eq(k, 5) || U32.is_eq(k, 6), k, xs)

def decode_t(is_text: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_text:
    case True{}:
      text_of(False{}, xs)
    case False{}:
      decode_o(U32.is_eq(k, 7), k, xs)

def clip_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+x0, t1}:
      match t1:
        case Con{+y0, t2}:
          match t2:
            case Con{+x1, t3}:
              match t3:
                case Con{+y1, t4}:
                  Clip{x0, y0, x1, y1}
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()


type Pt is Data:
  Pt{x: F32, y: F32}

# (a list's first point, or d)
def hd(xs: List<&2, Pt>, +d: Pt) -> Pt:
  match xs:
    case Nil{}:
      d
    case Con{p, t}:
      p

def max_f0(+a: F32, +b: F32) -> F32:
  Bool.pick(F32, (a > b : F32), a, b)

def pts_of(n: Nat, xs: List<&2, U32>) -> List<&2, Pt>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Con{+x, t1}:
          match t1:
            case Con{+y, t2}:
              Pt{fx(x, 4194304.0, 256.0), fx(y, 4194304.0, 256.0)} <> pts_of(k, t2)
            case Nil{}:
              Nil{}
        case Nil{}:
          Nil{}

def same_pt(a: Pt, b: Pt) -> Bool:
  match a:
    case Pt{+ax, +ay}:
      match b:
        case Pt{+bx, +by}:
          (ax <= bx : F32) && (ax >= bx : F32) && (ay <= by : F32) && (ay >= by : F32)

def pt_x(p: Pt) -> F32:
  match p:
    case Pt{x, y}:
      x

def pt_y(p: Pt) -> F32:
  match p:
    case Pt{x, y}:
      y

# (a point list without repeats next to each other)
def dedup_go(xs: List<&2, Pt>, +prev: Pt) -> List<&2, Pt>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      +rest = dedup_go(t, p)
      Bool.pick(List<&2, Pt>, same_pt(p, prev), rest, p <> rest)

def dedup(xs: List<&2, Pt>) -> List<&2, Pt>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      p <> dedup_go(t, p)

def last_pt(xs: List<&2, Pt>, +d: Pt) -> Pt:
  match xs:
    case Nil{}:
      d
    case Con{+p, t}:
      last_pt(t, p)

def rev_go(xs: List<&2, Pt>, +acc: List<&2, Pt>) -> List<&2, Pt>:
  match xs:
    case Nil{}:
      acc
    case Con{+p, t}:
      rev_go(t, p <> acc)

# a closed polygon with its first point repeated at its end dropped
def unclose(+xs: List<&2, Pt>) -> List<&2, Pt>:
  +n = List.length(&2, Pt, xs)
  +f = Bool.pick(Pt, (n > 0n : Nat), hd(xs, Pt{0.0, 0.0}), Pt{0.0, 0.0})
  +l = last_pt(xs, f)
  Bool.pick(List<&2, Pt>, (n > 1n : Nat) && same_pt(f, l), List.take(&2, Pt, xs, Nat.sub(n, 1n)), xs)

# (the unit direction from a to b; the points differ)
def unit(a: Pt, b: Pt) -> Pt:
  match a:
    case Pt{+ax, +ay}:
      match b:
        case Pt{+bx, +by}:
          +dx = (bx - ax : F32)
          +dy = (by - ay : F32)
          +l = F32.sqrt(((dx * dx : F32) + (dy * dy : F32) : F32))
          +s = Bool.pick(F32, (l > 0.0 : F32), l, 1.0)
          Pt{(dx / s : F32), (dy / s : F32)}

def add_s(a: Pt, b: Pt, +k: F32) -> Pt:
  match a:
    case Pt{+ax, +ay}:
      match b:
        case Pt{+bx, +by}:
          Pt{(ax + (bx * k : F32) : F32), (ay + (by * k : F32) : F32)}

# (b's normal, (-y, x))
def nrm(b: Pt) -> Pt:
  match b:
    case Pt{+bx, +by}:
      Pt{(0.0 - by : F32), bx}

# a segment's quad: a and b moved h along the normal both ways
def quad(+a: Pt, +b: Pt, +h: F32) -> List<&2, Pt>:
  +n = nrm(unit(a, b))
  [add_s(a, n, h), add_s(b, n, h), add_s(b, n, (0.0 - h : F32)), add_s(a, n, (0.0 - h : F32))]

def quads_go(n: Nat, +a: Pt, xs: List<&2, Pt>, +h: F32) -> List<&2, List<&2, Pt>>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{+b, t}:
          quad(a, b, h) <> quads_go(k, b, t, h)

# a join at v between the directions u1 (into v) and u2 (out of it): a
# miter within the limit, else a bevel; none on a straight line

# ---- round joins and caps: arcs of radius h, each chord within 0.02 px ------------------

# (the rotation a chord of 0.02 px subtends on a circle of radius h: its
# cosine and sine from the half angle, square roots only; a quarter turn for
# a tiny h)
def step_cos(+h: F32) -> F32:
  +ch = Bool.pick(F32, (h > 0.02 : F32), (1.0 - (0.02 / h : F32) : F32), 0.70710678)
  (((2.0 * ch : F32) * ch : F32) - 1.0 : F32)

def step_sin(+h: F32) -> F32:
  +ch = Bool.pick(F32, (h > 0.02 : F32), (1.0 - (0.02 / h : F32) : F32), 0.70710678)
  ((2.0 * F32.sqrt((1.0 - (ch * ch : F32) : F32)) : F32) * ch : F32)

# the points strictly between directions a and b on the circle of radius h
# around v, turning by the signed step (c, sn): (nx, ny) the next direction,
# past b when `past` (no mutual recursion: the test rides in the argument)
def arc_go(fuel: Nat, past: Bool, +v: Pt, +nx: F32, +ny: F32, +bx: F32, +by: F32, +h: F32, +c: F32, +sn: F32) -> List<&2, Pt>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match past:
        case True{}:
          Nil{}
        case False{}:
          +mx = ((nx * c : F32) - (ny * sn : F32) : F32)
          +my = ((nx * sn : F32) + (ny * c : F32) : F32)
          +crs = ((mx * by : F32) - (my * bx : F32) : F32)
          Pt{(pt_x(v) + (h * nx : F32) : F32), (pt_y(v) + (h * ny : F32) : F32)} <> arc_go(k, ((crs * sn : F32) <= 0.0 : F32), v, mx, my, bx, by, h, c, sn)

# an arc from direction a to b (unit vectors less than half a turn apart)
def arc(+v: Pt, +a: Pt, +b: Pt, +h: F32) -> List<&2, Pt>:
  +cr = ((pt_x(a) * pt_y(b) : F32) - (pt_y(a) * pt_x(b) : F32) : F32)
  +sn0 = step_sin(h)
  +sn = Bool.pick(F32, (cr >= 0.0 : F32), sn0, (0.0 - sn0 : F32))
  +fuel = U32.min(4096, (F32.to_u32(F32.floor((3.1416 / (sn0 + 0.000001 : F32) : F32))) + 4 : U32))
  +c = step_cos(h)
  +nx = ((pt_x(a) * c : F32) - (pt_y(a) * sn : F32) : F32)
  +ny = ((pt_x(a) * sn : F32) + (pt_y(a) * c : F32) : F32)
  +crs = ((nx * pt_y(b) : F32) - (ny * pt_x(b) : F32) : F32)
  arc_go(U32.to_nat(fuel), ((crs * sn : F32) <= 0.0 : F32), v, nx, ny, pt_x(b), pt_y(b), h, c, sn)

def scale_pt(+v: Pt, +d: Pt, +h: F32) -> Pt:
  add_s(v, d, h)

# a round cap at p, u the way out of the line there: a half circle from one
# side to the other through u
def cap_poly(+p: Pt, +u: Pt, +h: F32) -> List<&2, Pt>:
  +l = nrm(u)
  +r : Pt = Pt{(0.0 - pt_x(l) : F32), (0.0 - pt_y(l) : F32)}
  List.append(&2, Pt, scale_pt(p, l, h) <> arc(p, l, u, h), scale_pt(p, u, h) <> List.append(&2, Pt, arc(p, u, r, h), [scale_pt(p, r, h)]))

def caps_of(yes: Bool, +xs: List<&2, Pt>, +h: F32) -> List<&2, List<&2, Pt>>:
  match yes:
    case False{}:
      Nil{}
    case True{}:
      +n = List.length(&2, Pt, xs)
      +f = hd(xs, Pt{0.0, 0.0})
      +s = hd(List.drop(&2, Pt, xs, 1n), f)
      +l = last_pt(xs, f)
      +pl = last_pt(List.take(&2, Pt, xs, Nat.sub(n, 1n)), f)
      [cap_poly(f, unit(s, f), h), cap_poly(l, unit(pl, l), h)]

# a round join: the corner, its two outer points and the arc between them
def round_join(yes: Bool, +v: Pt, +a: Pt, +b: Pt, +h: F32, +other: List<&2, Pt>) -> List<&2, Pt>:
  match yes:
    case False{}:
      other
    case True{}:
      +da = unit(v, a)
      +db = unit(v, b)
      v <> (a <> List.append(&2, Pt, arc(v, da, db, h), [b]))

def join_at(+v: Pt, +u1: Pt, +u2: Pt, +h: F32, +bevel: Bool, +limit: F32, +rj: Bool) -> List<&2, List<&2, Pt>>:
  +cr = ((pt_x(u1) * pt_y(u2) : F32) - (pt_y(u1) * pt_x(u2) : F32) : F32)
  +dot = ((pt_x(u1) * pt_x(u2) : F32) + (pt_y(u1) * pt_y(u2) : F32) : F32)
  +sg = Bool.pick(F32, (cr > 0.0 : F32), (0.0 - 1.0 : F32), 1.0)
  +a = add_s(v, nrm(u1), (sg * h : F32))
  +b = add_s(v, nrm(u2), (sg * h : F32))
  +half = ((1.0 + dot : F32) / 2.0 : F32)
  +ratio = Bool.pick(F32, (half > 0.000001 : F32), (1.0 / F32.sqrt(half) : F32), 1000000.0)
  +mx = ((((pt_x(a) + pt_x(b) : F32) / 2.0 : F32)) - pt_x(v) : F32)
  +my = ((((pt_y(a) + pt_y(b) : F32) / 2.0 : F32)) - pt_y(v) : F32)
  +ml0 = F32.sqrt(((mx * mx : F32) + (my * my : F32) : F32))
  +ml = Bool.pick(F32, (ml0 > 0.0 : F32), ml0, 1.0)
  +tip : Pt = Pt{(pt_x(v) + ((mx / ml : F32) * (h * ratio : F32) : F32) : F32), (pt_y(v) + ((my / ml : F32) * (h * ratio : F32) : F32) : F32)}
  +miter = Bool.not(bevel) && (ratio <= limit : F32)
  +poly = round_join(rj, v, a, b, h, Bool.pick(List<&2, Pt>, miter, [v, a, tip, b], [v, a, b]))
  Bool.pick(List<&2, List<&2, Pt>>, (cr <= 0.0 : F32) && (cr >= 0.0 : F32), Nil{}, [poly])

# the joins at each point of xs that has a point before (p) and after it
def joins_go(n: Nat, +p: Pt, +v: Pt, xs: List<&2, Pt>, +h: F32, +bevel: Bool, +limit: F32, +rj: Bool) -> List<&2, List<&2, Pt>>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{+q, t}:
          List.append(&2, List<&2, Pt>, join_at(v, unit(p, v), unit(v, q), h, bevel, limit, rj), joins_go(k, v, q, t, h, bevel, limit, rj))

# an open subpath with its ends moved out h along its first and last
# segments (a square cap)
def capped(+xs: List<&2, Pt>, +h: F32) -> List<&2, Pt>:
  +n = List.length(&2, Pt, xs)
  +f = hd(xs, Pt{0.0, 0.0})
  +s = hd(List.drop(&2, Pt, xs, 1n), f)
  +l = last_pt(xs, f)
  +pl = last_pt(List.take(&2, Pt, xs, Nat.sub(n, 1n)), f)
  +f2 = add_s(f, unit(s, f), h)
  +l2 = add_s(l, unit(pl, l), h)
  f2 <> List.append(&2, Pt, List.take(&2, Pt, List.drop(&2, Pt, xs, 1n), Nat.sub(n, 2n)), [l2])

def sub_polys(+closed: Bool, +square: Bool, +xs0: List<&2, Pt>, +h: F32, +bevel: Bool, +limit: F32, +rj: Bool, +rc: Bool) -> List<&2, List<&2, Pt>>:
  +xs = Bool.pick(List<&2, Pt>, closed, unclose(dedup(xs0)), dedup(xs0))
  +n = List.length(&2, Pt, xs)
  +f = hd(xs, Pt{0.0, 0.0})
  +l = last_pt(xs, f)
  +body = Bool.pick(List<&2, Pt>, square && Bool.not(closed), capped(xs, h), xs)
  +ring = Bool.pick(List<&2, Pt>, closed, List.append(&2, Pt, body, [f]), body)
  +qs = quads_go(Nat.add(n, 1n), hd(ring, f), List.drop(&2, Pt, ring, 1n), h)
  +js_open = joins_go(n, f, hd(List.drop(&2, Pt, xs, 1n), f), List.drop(&2, Pt, xs, 2n), h, bevel, limit, rj)
  +js_closed = joins_go(Nat.add(n, 1n), l, f, List.append(&2, Pt, List.drop(&2, Pt, xs, 1n), [f]), h, bevel, limit, rj)
  +js = Bool.pick(List<&2, List<&2, Pt>>, closed, js_closed, js_open)
  +cs = caps_of(rc && Bool.not(closed) && (n >= 2n : Nat), xs, h)
  Bool.pick(List<&2, List<&2, Pt>>, (n < 2n : Nat), Nil{}, List.append(&2, List<&2, Pt>, qs, List.append(&2, List<&2, Pt>, js, cs)))

# a polygon's signed area, doubled
def area_go(xs: List<&2, Pt>, +f: Pt, +acc: F32) -> F32:
  match xs:
    case Nil{}:
      acc
    case Con{+p, +t}:
      +q = hd(t, f)
      area_go(t, f, (acc + ((pt_x(p) * pt_y(q) : F32) - (pt_x(q) * pt_y(p) : F32) : F32) : F32))

def edges_go(xs: List<&2, Pt>, +f: Pt) -> List<&2, Sg>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+p, +t}:
      +q = hd(t, f)
      Sg{pt_x(p), pt_y(p), pt_x(q), pt_y(q)} <> edges_go(t, f)

# a polygon's edges, turned so its area is positive (the union by nonzero)
def turned(+xs: List<&2, Pt>) -> List<&2, Sg>:
  +f = hd(xs, Pt{0.0, 0.0})
  +ys = Bool.pick(List<&2, Pt>, (area_go(xs, f, 0.0) < 0.0 : F32), rev_go(xs, Nil{}), xs)
  edges_go(ys, hd(ys, f))

def polys_edges(ps: List<&2, List<&2, Pt>>) -> List<&2, Sg>:
  match ps:
    case Nil{}:
      Nil{}
    case Con{+p, t}:
      List.append(&2, Sg, turned(p), polys_edges(t))


# ---- a path's commands to points (kinds 10 and 11) -------------------------

def f256(+v: U32) -> F32:
  fx(v, 4194304.0, 256.0)

# (the segments a curve needs for its chord to stay within 0.02 px: m the
# largest second difference of its control points, k 1/8 for a quadratic
# and 3/4 for a cubic; 1 to 1000)
def segs_n(+m: F32, +k: F32) -> U32:
  +v = F32.sqrt(((m * k : F32) / 0.02 : F32))
  +fl = F32.floor(v)
  +c = Bool.pick(U32, (v > fl : F32), (F32.to_u32(fl) + 1 : U32), F32.to_u32(fl))
  U32.max(1, U32.min(1000, c))

def len2(+x: F32, +y: F32) -> F32:
  F32.sqrt(((x * x : F32) + (y * y : F32) : F32))

def quad_go(k: Nat, +i: U32, +n: U32, +ax: F32, +ay: F32, +bx: F32, +by: F32, +cx: F32, +cy: F32) -> List<&2, Pt>:
  match k:
    case 0n:
      Nil{}
    case 1n+r:
      +u = (U32.to_f32(i) / U32.to_f32(n) : F32)
      +v = (1.0 - u : F32)
      +k0 = (v * v : F32)
      +k1 = ((2.0 * v : F32) * u : F32)
      +k2 = (u * u : F32)
      Pt{((((k0 * ax : F32) + (k1 * bx : F32)) : F32) + (k2 * cx : F32) : F32), ((((k0 * ay : F32) + (k1 * by : F32)) : F32) + (k2 * cy : F32) : F32)} <> quad_go(r, (i + 1 : U32), n, ax, ay, bx, by, cx, cy)

def cubic_go(k: Nat, +i: U32, +n: U32, +ax: F32, +ay: F32, +bx: F32, +by: F32, +cx: F32, +cy: F32, +ex: F32, +ey: F32) -> List<&2, Pt>:
  match k:
    case 0n:
      Nil{}
    case 1n+r:
      +u = (U32.to_f32(i) / U32.to_f32(n) : F32)
      +v = (1.0 - u : F32)
      +k0 = ((v * v : F32) * v : F32)
      +k1 = (((3.0 * v : F32) * v : F32) * u : F32)
      +k2 = (((3.0 * v : F32) * u : F32) * u : F32)
      +k3 = ((u * u : F32) * u : F32)
      +x = ((((k0 * ax : F32) + (k1 * bx : F32) : F32) + (k2 * cx : F32) : F32) + (k3 * ex : F32) : F32)
      +y = ((((k0 * ay : F32) + (k1 * by : F32) : F32) + (k2 * cy : F32) : F32) + (k3 * ey : F32) : F32)
      Pt{x, y} <> cubic_go(r, (i + 1 : U32), n, ax, ay, bx, by, cx, cy, ex, ey)

def quad_pts(+a: Pt, +bx: F32, +by: F32, +cx: F32, +cy: F32) -> List<&2, Pt>:
  +ax = pt_x(a)
  +ay = pt_y(a)
  +m = len2((((ax - (2.0 * bx : F32) : F32)) + cx : F32), (((ay - (2.0 * by : F32) : F32)) + cy : F32))
  +n = segs_n(m, 0.125)
  quad_go(U32.to_nat(n), 1, n, ax, ay, bx, by, cx, cy)

def cubic_pts(+a: Pt, +bx: F32, +by: F32, +cx: F32, +cy: F32, +ex: F32, +ey: F32) -> List<&2, Pt>:
  +ax = pt_x(a)
  +ay = pt_y(a)
  +m1 = len2((((ax - (2.0 * bx : F32) : F32)) + cx : F32), (((ay - (2.0 * by : F32) : F32)) + cy : F32))
  +m2 = len2((((bx - (2.0 * cx : F32) : F32)) + ex : F32), (((by - (2.0 * cy : F32) : F32)) + ey : F32))
  +n = segs_n(max_f0(m1, m2), 0.75)
  cubic_go(U32.to_nat(n), 1, n, ax, ay, bx, by, cx, cy, ex, ey)

def nth_u(xs: List<&2, U32>, i: Nat) -> U32:
  match xs:
    case Nil{}:
      0
    case Con{+h, t}:
      match i:
        case 0n:
          h
        case 1n+k:
          nth_u(t, k)

# (a command's points after the current one; a match each, not a pick: a
# pick would flatten a curve for every line)
def cmd_quad(is2: Bool, +cur: Pt, +xs: List<&2, U32>) -> List<&2, Pt>:
  match is2:
    case True{}:
      quad_pts(cur, f256(nth_u(xs, 0n)), f256(nth_u(xs, 1n)), f256(nth_u(xs, 2n)), f256(nth_u(xs, 3n)))
    case False{}:
      cubic_pts(cur, f256(nth_u(xs, 0n)), f256(nth_u(xs, 1n)), f256(nth_u(xs, 2n)), f256(nth_u(xs, 3n)), f256(nth_u(xs, 4n)), f256(nth_u(xs, 5n)))

def cmd_line(is1: Bool, +c: U32, +cur: Pt, +xs: List<&2, U32>) -> List<&2, Pt>:
  match is1:
    case True{}:
      +p : Pt = Pt{f256(nth_u(xs, 0n)), f256(nth_u(xs, 1n))}
      [p]
    case False{}:
      cmd_quad(U32.is_eq(c, 2), cur, xs)

def cmd_pts(+c: U32, +cur: Pt, +xs: List<&2, U32>) -> List<&2, Pt>:
  cmd_line(U32.is_eq(c, 1), c, cur, xs)

def cmd_len(+c: U32) -> Nat:
  Bool.pick(Nat, U32.is_eq(c, 1), 2n, Bool.pick(Nat, U32.is_eq(c, 2), 4n, 6n))

def flat_go(fuel: Nat, xs: List<&2, U32>, +cur: Pt) -> List<&2, Pt>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{+c, +t}:
          +ps = cmd_pts(c, cur, t)
          List.append(&2, Pt, ps, flat_go(k, List.drop(&2, U32, t, cmd_len(c)), last_pt(ps, cur)))

# a path's points: its start, then each command's
def flat(xs: List<&2, U32>) -> List<&2, Pt>:
  match xs:
    case Con{+x, t1}:
      match t1:
        case Con{+y, +t2}:
          +s : Pt = Pt{f256(x), f256(y)}
          s <> flat_go(List.length(&2, U32, t2), t2, s)
        case Nil{}:
          Nil{}
    case Nil{}:
      Nil{}

# the subpaths: closed, the count of its numbers, its path; each made into
# its stroke's polygons
def subs_go(fuel: Nat, xs: List<&2, U32>, +h: F32, +square: Bool, +bevel: Bool, +limit: F32, +rj: Bool, +rc: Bool) -> List<&2, Sg>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Con{+cl, t1}:
          match t1:
            case Con{+n, +t2}:
              +pts = flat(List.take(&2, U32, t2, U32.to_nat(n)))
              +rest = List.drop(&2, U32, t2, U32.to_nat(n))
              List.append(&2, Sg, polys_edges(sub_polys(U32.is_eq(cl, 1), square, pts, h, bevel, limit, rj, rc)), subs_go(k, rest, h, square, bevel, limit, rj, rc))
            case Nil{}:
              Nil{}
        case Nil{}:
          Nil{}

def stroke_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+r, t1}:
      match t1:
        case Con{+g, t2}:
          match t2:
            case Con{+b, t3}:
              match t3:
                case Con{+a, t4}:
                  match t4:
                    case Con{+ry0, t5}:
                      match t5:
                        case Con{+ry1, t6}:
                          match t6:
                            case Con{+rx0, t7}:
                              match t7:
                                case Con{+rx1, t8}:
                                  match t8:
                                    case Con{+hw, t9}:
                                      match t9:
                                        case Con{+cap, t10}:
                                          match t10:
                                            case Con{+join, t11}:
                                              match t11:
                                                case Con{+lim, +t12}:
                                                  Wind{r, g, b, a, False{}, ry0, ry1, rx0, rx1, subs_go(List.length(&2, U32, t12), t12, (U32.to_f32(hw) / 256.0 : F32), U32.is_eq(cap, 2), U32.is_eq(join, 1), (U32.to_f32(lim) / 256.0 : F32), U32.is_eq(join, 2), U32.is_eq(cap, 1))}
                                                case Nil{}:
                                                  nothing()
                                            case Nil{}:
                                              nothing()
                                        case Nil{}:
                                          nothing()
                                    case Nil{}:
                                      nothing()
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

# kind 11's subpaths: the count of its numbers, its path; each closed, its
# edges as drawn (the winding rule reads their direction)
def fills_go(fuel: Nat, xs: List<&2, U32>) -> List<&2, Sg>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Con{+n, +t}:
          +ps = flat(List.take(&2, U32, t, U32.to_nat(n)))
          List.append(&2, Sg, edges_go(ps, hd(ps, Pt{0.0, 0.0})), fills_go(k, List.drop(&2, U32, t, U32.to_nat(n))))
        case Nil{}:
          Nil{}

def fill_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+r, t1}:
      match t1:
        case Con{+g, t2}:
          match t2:
            case Con{+b, t3}:
              match t3:
                case Con{+a, t4}:
                  match t4:
                    case Con{+odd, t5}:
                      match t5:
                        case Con{+ry0, t6}:
                          match t6:
                            case Con{+ry1, t7}:
                              match t7:
                                case Con{+rx0, t8}:
                                  match t8:
                                    case Con{+rx1, +t9}:
                                      Wind{r, g, b, a, U32.is_eq(odd, 1), ry0, ry1, rx0, rx1, fills_go(List.length(&2, U32, t9), t9)}
                                    case Nil{}:
                                      nothing()
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

def decode_f(is_fill: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_fill:
    case True{}:
      fill_of(xs)
    case False{}:
      decode_t(U32.is_eq(k, 8), k, xs)

def decode_s(is_stroke: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_stroke:
    case True{}:
      stroke_of(xs)
    case False{}:
      decode_f(U32.is_eq(k, 11), k, xs)

def decode_c(is_clip: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_clip:
    case True{}:
      clip_of(xs)
    case False{}:
      decode_s(U32.is_eq(k, 10), k, xs)


# ---- kind 12, an image --------------------------------------------------------------------

# (a list cut into rows of n numbers)
def rows_of(fuel: Nat, +xs: List<&2, U32>, +n: Nat) -> List<&2, List<&2, U32>>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{h, t}:
          List.take(&2, U32, xs, n) <> rows_of(k, List.drop(&2, U32, xs, n), n)

def img_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+ry0, t1}:
      match t1:
        case Con{+ry1, t2}:
          match t2:
            case Con{+rx0, t3}:
              match t3:
                case Con{+rx1, t4}:
                  match t4:
                    case Con{+x, t5}:
                      match t5:
                        case Con{+y, t6}:
                          match t6:
                            case Con{+w, +t7}:
                              Img{ry0, ry1, rx0, rx1, x, y, w, rows_of(List.length(&2, U32, t7), t7, U32.to_nat((w * 4 : U32)))}
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

def row_at(rs: List<&2, List<&2, U32>>, i: Nat) -> List<&2, U32>:
  match rs:
    case Nil{}:
      Nil{}
    case Con{r, t}:
      match i:
        case 0n:
          r
        case 1n+k:
          row_at(t, k)

# the image's pixel at (px, py): r, g, b, a (transparent outside it)
def img_px(+x: U32, +y: U32, +w: U32, rows: List<&2, List<&2, U32>>, +px: U32, +py: U32) -> P4:
  +row = row_at(rows, U32.to_nat(((py + 4194304 : U32) - y : U32)))
  +i = U32.to_nat((((px + 4194304 : U32) - x : U32) * 4 : U32))
  +cell = List.take(&2, U32, List.drop(&2, U32, row, i), 4n)
  P4{nth_u(cell, 0n), nth_u(cell, 1n), nth_u(cell, 2n), nth_u(cell, 3n)}

def decode_i(is_img: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_img:
    case True{}:
      img_of(xs)
    case False{}:
      decode_c(U32.is_eq(k, 9), k, xs)


# ---- kind 13, a gradient -----------------------------------------------------------------

def stops_of(fuel: Nat, xs: List<&2, U32>) -> List<&2, Stop>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Con{+o, t1}:
          match t1:
            case Con{+r, t2}:
              match t2:
                case Con{+g, t3}:
                  match t3:
                    case Con{+b, t4}:
                      match t4:
                        case Con{+a, t5}:
                          Stop{(U32.to_f32(o) / 65536.0 : F32), r, g, b, a} <> stops_of(k, t5)
                        case Nil{}:
                          Nil{}
                    case Nil{}:
                      Nil{}
                case Nil{}:
                  Nil{}
            case Nil{}:
              Nil{}
        case Nil{}:
          Nil{}

def grad_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+ty, t1}:
      match t1:
        case Con{+ga, t2}:
          match t2:
            case Con{+ry0, t3}:
              match t3:
                case Con{+ry1, t4}:
                  match t4:
                    case Con{+ax, t5}:
                      match t5:
                        case Con{+ay, t6}:
                          match t6:
                            case Con{+bx, t7}:
                              match t7:
                                case Con{+by, t8}:
                                  match t8:
                                    case Con{+r0, t9}:
                                      match t9:
                                        case Con{+r1, t10}:
                                          match t10:
                                            case Con{+n, +t11}:
                                              Grad{ty, ga, ry0, ry1, f256(ax), f256(ay), f256(bx), f256(by), f256(r0), f256(r1), stops_of(U32.to_nat(n), t11)}
                                            case Nil{}:
                                              nothing()
                                        case Nil{}:
                                          nothing()
                                    case Nil{}:
                                      nothing()
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

# (a channel between two stops' values at fraction f, rounded half down)
def mix(+u: U32, +v: U32, +f: F32) -> U32:
  +x = ((U32.to_f32(u) + ((U32.to_f32(v) - U32.to_f32(u) : F32) * f : F32) : F32))
  +c = F32.floor((x + 0.5 : F32))
  +down = Bool.pick(F32, ((c - x : F32) >= 0.5 : F32), (c - 1.0 : F32), c)
  F32.to_u32(Bool.pick(F32, (down < 0.0 : F32), 0.0, down))

def stop_p4(s: Stop) -> P4:
  match s:
    case Stop{o, +r, +g, +b, +a}:
      P4{r, g, b, a}

def stop_o(s: Stop) -> F32:
  match s:
    case Stop{+o, r, g, b, a}:
      o

def mix_p4(p: P4, q: P4, +f: F32) -> P4:
  match p:
    case P4{+r0, +g0, +b0, +a0}:
      match q:
        case P4{+r1, +g1, +b1, +a1}:
          P4{mix(r0, r1, f), mix(g0, g1, f), mix(b0, b1, f), mix(a0, a1, f)}

# the colour at t: the last stop at or before t and the one after it (a t
# before the first stop takes its colour, past the last the last's). The
# rest's answer comes in as an argument (no mutual recursion; a gradient has
# a few stops)
def grad_pick(before: Bool, +prev: Stop, +s: Stop, +f: F32, rest: P4) -> P4:
  match before:
    case True{}:
      mix_p4(stop_p4(prev), stop_p4(s), f)
    case False{}:
      rest

def grad_go(ss: List<&2, Stop>, +t: F32, +prev: Stop) -> P4:
  match ss:
    case Nil{}:
      stop_p4(prev)
    case Con{+s, rest}:
      +po = stop_o(prev)
      +so = stop_o(s)
      +span = (so - po : F32)
      +f = Bool.pick(F32, (span > 0.0 : F32), ((t - po : F32) / span : F32), 1.0)
      grad_pick((t < so : F32), prev, s, f, grad_go(rest, t, s))

def grad_first(before: Bool, +s: Stop, rest: P4) -> P4:
  match before:
    case True{}:
      stop_p4(s)
    case False{}:
      rest

def grad_at(+t: F32, ss: List<&2, Stop>) -> P4:
  match ss:
    case Nil{}:
      P4{0, 0, 0, 0}
    case Con{+s, rest}:
      +o = stop_o(s)
      grad_first((t < o : F32), s, grad_go(rest, t, s))

# t at the pixel's centre: a linear gradient's projection on its line; a
# radial one's distance from the centre, between the two radii
# (atan2 in F32 for a conic gradient's angle: a polynomial on [0, 1] within
# 1e-5 radians, folded to the octant; Chrome's sweep gradient is also an
# approximation, so its pixels are compared within a tolerance)
def cg_abs(+x: F32) -> F32:
  Bool.pick(F32, (x < 0.0 : F32), (0.0 - x : F32), x)

def cg_atan2(+y: F32, +x: F32) -> F32:
  +ax = cg_abs(x)
  +ay = cg_abs(y)
  +mx = Bool.pick(F32, (ax > ay : F32), ax, ay)
  +mn = Bool.pick(F32, (ax > ay : F32), ay, ax)
  +a = Bool.pick(F32, (mx > 0.0 : F32), (mn / mx : F32), 0.0)
  +s = (a * a : F32)
  +p1 = (0.15931422 - (0.0464964749 * s : F32) : F32)
  +p2 = ((p1 * s : F32) - 0.327622764 : F32)
  +r0 = (((p2 * s : F32) * a : F32) + a : F32)
  +r1 = Bool.pick(F32, (ay > ax : F32), (1.5707963 - r0 : F32), r0)
  +r2 = Bool.pick(F32, (x < 0.0 : F32), (3.1415927 - r1 : F32), r1)
  Bool.pick(F32, (y < 0.0 : F32), (0.0 - r2 : F32), r2)

# (a conic gradient's t: the pixel centre's angle about (ax, ay) less the
# start angle (bx), clockwise, as a turn in [0, 1))
def conic_t(+ax: F32, +ay: F32, +start: F32, +px: U32, +py: U32) -> F32:
  +cx = (U32.to_f32(px) + 0.5 : F32)
  +cy = (U32.to_f32(py) + 0.5 : F32)
  +turn = ((cg_atan2((cy - ay : F32), (cx - ax : F32)) - start : F32) / 6.2831853 : F32)
  +t1 = Bool.pick(F32, (turn < 0.0 : F32), (turn + 1.0 : F32), turn)
  +t2 = Bool.pick(F32, (t1 < 0.0 : F32), (t1 + 1.0 : F32), t1)
  Bool.pick(F32, (t2 >= 1.0 : F32), (t2 - 1.0 : F32), t2)

def grad_lr(+radial: Bool, +ax: F32, +ay: F32, +bx: F32, +by: F32, +r0: F32, +r1: F32, +px: U32, +py: U32) -> F32:
  +cx = (U32.to_f32(px) + 0.5 : F32)
  +cy = (U32.to_f32(py) + 0.5 : F32)
  +dx = (bx - ax : F32)
  +dy = (by - ay : F32)
  +l2 = ((dx * dx : F32) + (dy * dy : F32) : F32)
  +lin = Bool.pick(F32, (l2 > 0.0 : F32), (((((cx - ax : F32) * dx : F32) + ((cy - ay : F32) * dy : F32)) : F32) / l2 : F32), 0.0)
  +ex = (cx - ax : F32)
  +ey = (cy - ay : F32)
  +dist = F32.sqrt(((ex * ex : F32) + (ey * ey : F32) : F32))
  +dr = (r1 - r0 : F32)
  +rad = Bool.pick(F32, (dr > 0.0 : F32), ((dist - r0 : F32) / dr : F32), 0.0)
  Bool.pick(F32, radial, rad, lin)

# (the mode: 0 linear, 1 radial, 2 conic; a match, so the angle is made for
# a conic gradient's pixels only)
def grad_tk(conic: Bool, +mode: U32, +ax: F32, +ay: F32, +bx: F32, +by: F32, +r0: F32, +r1: F32, +px: U32, +py: U32) -> F32:
  match conic:
    case True{}:
      conic_t(ax, ay, bx, px, py)
    case False{}:
      grad_lr(U32.is_eq(mode, 1), ax, ay, bx, by, r0, r1, px, py)

def grad_t(+mode: U32, +ax: F32, +ay: F32, +bx: F32, +by: F32, +r0: F32, +r1: F32, +px: U32, +py: U32) -> F32:
  grad_tk(U32.is_eq(mode, 2), mode, ax, ay, bx, by, r0, r1, px, py)

def is_grad(+it: CI) -> Bool:
  match it:
    case Grad{radial, ga, ry0, ry1, ax, ay, bx, by, r0, r1, stops}:
      True{}
    case Pat{ga, ry0, ry1, x, y, w, h, rp, rows}:
      True{}
    case _:
      False{}

def decode_g(is_g: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_g:
    case True{}:
      grad_of(xs)
    case False{}:
      decode_i(U32.is_eq(k, 12), k, xs)

# kind 14, a pattern: ga, the rows it paints, its origin (biased by 4194304),
# its width and height, its repetition (1 x, 2 y), then its pixels, RGBA
def pat_of(xs: List<&2, U32>) -> CI:
  match xs:
    case Con{+ga, t1}:
      match t1:
        case Con{+ry0, t2}:
          match t2:
            case Con{+ry1, t3}:
              match t3:
                case Con{+x, t4}:
                  match t4:
                    case Con{+y, t5}:
                      match t5:
                        case Con{+w, t6}:
                          match t6:
                            case Con{+h, t7}:
                              match t7:
                                case Con{+rp, +t8}:
                                  Pat{ga, ry0, ry1, x, y, w, h, rp, rows_of(List.length(&2, U32, t8), t8, U32.to_nat((w * 4 : U32)))}
                                case Nil{}:
                                  nothing()
                            case Nil{}:
                              nothing()
                        case Nil{}:
                          nothing()
                    case Nil{}:
                      nothing()
                case Nil{}:
                  nothing()
            case Nil{}:
              nothing()
        case Nil{}:
          nothing()
    case Nil{}:
      nothing()

def decode_pat(is_p: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_p:
    case True{}:
      pat_of(xs)
    case False{}:
      decode_g(U32.is_eq(k, 13), k, xs)

def decode_st(is_st: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_st:
    case True{}:
      text_of(True{}, xs)
    case False{}:
      decode_pat(U32.is_eq(k, 14), k, xs)

def decode_cw(is_cw: Bool, +k: U32, xs: List<&2, U32>) -> CI:
  match is_cw:
    case True{}:
      ClipW{poly_of(True{}, xs)}
    case False{}:
      decode_st(U32.is_eq(k, 15), k, xs)

def decode_k(+k: U32, xs: List<&2, U32>) -> CI:
  decode_cw(U32.is_eq(k, 16), k, xs)

def decode(it: List<&2, U32>) -> CI:
  match it:
    case Nil{}:
      nothing()
    case Con{+k, t}:
      decode_k(k, t)

def cons_fst(+h: U32, p: Cut) -> Cut:
  match p:
    case Cut{a, b}:
      Cut{h <> a, b}

# (the first n numbers, and the rest)
def take(n: Nat, xs: List<&2, U32>) -> Cut:
  match n:
    case 0n:
      Cut{Nil{}, xs}
    case 1n+k:
      match xs:
        case Nil{}:
          Cut{Nil{}, Nil{}}
        case Con{+h, t}:
          cons_fst(h, take(k, t))

def fst(p: Cut) -> List<&2, U32>:
  match p:
    case Cut{a, b}:
      a

def snd(p: Cut) -> List<&2, U32>:
  match p:
    case Cut{a, b}:
      b

def items_go(fuel: Nat, xs: List<&2, U32>) -> List<&2, CI>:
  match fuel:
    case 0n:
      Nil{}
    case 1n+k:
      match xs:
        case Nil{}:
          Nil{}
        case Con{+len, t}:
          +p = take(U32.to_nat(len), t)
          decode(fst(p)) <> items_go(k, snd(p))

def items(+xs: List<&2, U32>) -> List<&2, CI>:
  items_go(List.length(&2, U32, xs), xs)

def min_u(+a: U32, +b: U32) -> U32:
  Bool.pick(U32, (a < b : U32), a, b)

def max_u(+a: U32, +b: U32) -> U32:
  Bool.pick(U32, (a > b : U32), a, b)

def min_f(+a: F32, +b: F32) -> F32:
  Bool.pick(F32, (a < b : F32), a, b)

def clamp01(+v: F32) -> F32:
  +lo = Bool.pick(F32, (v < 0.0 : F32), 0.0, v)
  Bool.pick(F32, (lo > 1.0 : F32), 1.0, lo)

# (a fraction 0..1 as a coverage 0..255, rounded)
def to255(+f: F32) -> U32:
  +v = F32.floor(((f * 255.0 : F32) + 0.5 : F32))
  F32.to_u32(v)

# the length of [a0, a1) inside [p, p + 4), 0..4
def span(+a0: U32, +a1: U32, +p: U32) -> U32:
  +lo = max_u(a0, p)
  +hi = min_u(a1, (p + 4 : U32))
  Bool.pick(U32, (hi > lo : U32), (hi - lo : U32), 0)

# a rectangle's coverage of pixel (px, py), 0..4: the smaller of its spans
def rcov(+x0: U32, +y0: U32, +x1: U32, +y1: U32, +px: U32, +py: U32) -> U32:
  +sx = span(x0, x1, (px * 4 : U32))
  +sy = span(y0, y1, (py * 4 : U32))
  min_u(sx, sy)

# (v / d rounded to nearest; d > 0)
def div_r(+v: U32, +d: U32) -> U32:
  ((v + (d / 2 : U32)) / d : U32)

# (the inner rectangle lies inside the outer: its coverage is never the larger)
def rect_cov(+x0: U32, +y0: U32, +x1: U32, +y1: U32, +ix0: U32, +iy0: U32, +ix1: U32, +iy1: U32, +px: U32, +py: U32) -> U32:
  +o = rcov(x0, y0, x1, y1, px, py)
  +i = rcov(ix0, iy0, ix1, iy1, px, py)
  +q = Bool.pick(U32, (o > i : U32), (o - i : U32), 0)
  div_r((q * 255 : U32), 4)

# a convex polygon's coverage at the centre (cx, cy): the smallest edge's
def conv_go(ls: List<&2, Ln>, +cx: F32, +cy: F32, +acc: F32) -> F32:
  match ls:
    case Nil{}:
      acc
    case Con{l, t}:
      match l:
        case Ln{+a, +b, +x, +y}:
          +d = ((a * (cx - x : F32) : F32) + (b * (cy - y : F32) : F32) : F32)
          +e = clamp01((d + 0.5 : F32))
          conv_go(t, cx, cy, min_f(acc, e))

# the winding of the point (x, y) by the edges, as the count of upward and
# of downward crossings to its right
def wind_go(ss: List<&2, Sg>, +x: F32, +y: F32, +up: U32, +down: U32) -> U32 & U32:
  match ss:
    case Nil{}:
      (up, down)
    case Con{s, t}:
      match s:
        case Sg{+x0, +y0, +x1, +y1}:
          +side = ((((x1 - x0 : F32) * (y - y0 : F32)) : F32) - (((x - x0 : F32) * (y1 - y0 : F32)) : F32) : F32)
          +u = (y0 <= y : F32) && (y1 > y : F32) && (side > 0.0 : F32)
          +dn = (y1 <= y : F32) && (y0 > y : F32) && (side < 0.0 : F32)
          wind_go(t, x, y, (up + Bool.pick(U32, u, 1, 0) : U32), (down + Bool.pick(U32, dn, 1, 0) : U32))

def wound(+odd: Bool, w: U32 & U32) -> U32:
  match w:
    case (+up, +down):
      +s = (up + down : U32)
      +i = Bool.pick(Bool, odd, U32.is_eq((s % 2 : U32), 1), Bool.not(U32.is_eq(up, down)))
      Bool.pick(U32, i, 1, 0)

# the 16 samples of pixel (px, py), at (i + 0.5) / 4 of it on each axis
def samples(n: Nat, +odd: Bool, +ss: List<&2, Sg>, +px: F32, +py: F32) -> U32:
  match n:
    case 0n:
      0
    case 1n+ +k:
      +i = U32.from_nat(k)
      +sx = (px + (((U32.to_f32((i % 4 : U32)) + 0.5 : F32)) / 4.0 : F32) : F32)
      +sy = (py + (((U32.to_f32((i / 4 : U32)) + 0.5 : F32)) / 4.0 : F32) : F32)
      +here = wound(odd, wind_go(ss, sx, sy, 0, 0))
      +rest = samples(k, odd, ss, px, py)
      (here + rest : U32)

def in_box(+rx0: U32, +rx1: U32, +px: U32) -> Bool:
  (px >= rx0 : U32) && (px < rx1 : U32)

def conv_at(hit: Bool, ls: List<&2, Ln>, +px: U32, +py: U32) -> U32:
  match hit:
    case False{}:
      0
    case True{}:
      +cx = (U32.to_f32(px) + 0.5 : F32)
      +cy = (U32.to_f32(py) + 0.5 : F32)
      to255(conv_go(ls, cx, cy, 1.0))

# (whether an edge's columns reach pixel column px: else the winding is the
# same across the pixel)
def seg_near(s: Sg, +px: F32) -> Bool:
  match s:
    case Sg{+x0, y0, +x1, y1}:
      (min_f(x0, x1) < (px + 1.0 : F32) : F32) && (max_f0(x0, x1) > px : F32)

def any_near(ss: List<&2, Sg>, +px: F32) -> Bool:
  match ss:
    case Nil{}:
      False{}
    case Con{s, t}:
      seg_near(s, px) || any_near(t, px)

def wind_px(near: Bool, +odd: Bool, +ss: List<&2, Sg>, +px: U32, +py: U32) -> U32:
  match near:
    case True{}:
      +n = samples(16n, odd, ss, U32.to_f32(px), U32.to_f32(py))
      div_r((n * 255 : U32), 16)
    case False{}:
      +c = wound(odd, wind_go(ss, (U32.to_f32(px) + 0.5 : F32), (U32.to_f32(py) + 0.5 : F32), 0, 0))
      (c * 255 : U32)

def wind_at(hit: Bool, +odd: Bool, +ss: List<&2, Sg>, +px: U32, +py: U32) -> U32:
  match hit:
    case False{}:
      0
    case True{}:
      wind_px(any_near(ss, U32.to_f32(px)), odd, ss, px, py)

# a circle's coverage of a point |p|^2 = p2 from its centre: Chrome's
def circ(+rad: F32, +p2: F32) -> F32:
  +p = F32.sqrt(p2)
  +safe = Bool.pick(F32, (p > 0.0001 : F32), p, 0.0001)
  clamp01((0.5 + (((rad * rad : F32) - p2 : F32) / (2.0 * safe : F32) : F32) : F32))

def ring_in(hole: Bool, +ri: F32, +p2: F32) -> F32:
  match hole:
    case False{}:
      0.0
    case True{}:
      circ(ri, p2)

def oval_at(hit: Bool, +cx: F32, +cy: F32, +ro: F32, +ri: F32, +hole: Bool, +px: U32, +py: U32) -> U32:
  match hit:
    case False{}:
      0
    case True{}:
      +x = ((U32.to_f32(px) + 0.5 : F32) - cx : F32)
      +y = ((U32.to_f32(py) + 0.5 : F32) - cy : F32)
      +p2 = ((x * x : F32) + (y * y : F32) : F32)
      +o = circ(ro, p2)
      +i = ring_in(hole, ri, p2)
      +c = Bool.pick(F32, (o > i : F32), (o - i : F32), 0.0)
      to255(c)

# (the glyph of cell i, or none past the last)
def glyph_at(gs: List<&2, Spleen.G>, i: Nat) -> Spleen.G:
  match gs:
    case Nil{}:
      Spleen.G{0, 0, 0, 0, 0}
    case Con{g, t}:
      match i:
        case 0n:
          g
        case 1n+k:
          glyph_at(t, k)

# a glyph's pixel is ink or not (Spleen is a bitmap font, drawn without
# antialiasing, as Fire paints a page's text); bx, by are biased by 4194304.
# Left of or above the text: none (its cell index would wrap).
def ink_ge(ok: Bool, +x: U32, +y: U32, +sc: U32, gs: List<&2, Spleen.G>, +bx: U32, +by: U32) -> Bool:
  match ok:
    case False{}:
      False{}
    case True{}:
      +dx = (bx - x : U32)
      +dy = (by - y : U32)
      +cell = (8 * sc : U32)
      +g = glyph_at(gs, U32.to_nat((dx / cell : U32)))
      Font.ink(g, ((dx % cell : U32) / sc : U32), (dy / sc : U32))

def ink_b(+x: U32, +y: U32, +sc: U32, +gs: List<&2, Spleen.G>, +bx: U32, +by: U32) -> Bool:
  ink_ge((bx >= x : U32) && (by >= y : U32), x, y, sc, gs, bx, by)

# how many pixels of the square of side `side` from (bx0, by0) are inked
# (want 1) or not (want 0); c counts the square's cells, fuel what is left
def near(fuel: Nat, +c: U32, +side: U32, +want: U32, +x: U32, +y: U32, +sc: U32, +gs: List<&2, Spleen.G>, +bx0: U32, +by0: U32) -> U32:
  match fuel:
    case 0n:
      0
    case 1n+k:
      +on = Bool.pick(U32, ink_b(x, y, sc, gs, (bx0 + (c % side : U32) : U32), (by0 + (c / side : U32) : U32)), 1, 0)
      +hit = Bool.pick(U32, U32.is_eq(on, want), 1, 0)
      +rest = near(k, (c + 1 : U32), side, want, x, y, sc, gs, bx0, by0)
      (hit + rest : U32)

# a filled glyph's pixel (ro 0), or a stroked one's: the inked pixels within
# ri of an empty one, the empty pixels within ro of an inked one
def text_px(fill: Bool, +on: Bool, +x: U32, +y: U32, +sc: U32, +gs: List<&2, Spleen.G>, +ri: U32, +ro: U32, +bx: U32, +by: U32) -> U32:
  match fill:
    case True{}:
      Bool.pick(U32, on, 255, 0)
    case False{}:
      +r = Bool.pick(U32, on, ri, ro)
      +side = ((2 * r : U32) + 1 : U32)
      +want = Bool.pick(U32, on, 0, 1)
      +n = near(U32.to_nat((side * side : U32)), 0, side, want, x, y, sc, gs, (bx - r : U32), (by - r : U32))
      Bool.pick(U32, (n > 0 : U32), 255, 0)

def text_at(hit: Bool, +x: U32, +y: U32, +sc: U32, +gs: List<&2, Spleen.G>, +ri: U32, +ro: U32, +px: U32, +py: U32) -> U32:
  match hit:
    case False{}:
      0
    case True{}:
      +bx = (px + 4194304 : U32)
      +by = (py + 4194304 : U32)
      text_px(U32.is_eq(ro, 0), ink_b(x, y, sc, gs, bx, by), x, y, sc, gs, ri, ro, bx, by)

# the item's coverage of pixel (px, py), 0..255
def cov(+it: CI, +px: U32, +py: U32) -> U32:
  match it:
    case Rect{k, +x0, +y0, +x1, +y1, r, g, b, a, +ix0, +iy0, +ix1, +iy1}:
      rect_cov(x0, y0, x1, y1, ix0, iy0, ix1, iy1, px, py)
    case Conv{r, g, b, a, ry0, ry1, +rx0, +rx1, ls}:
      conv_at(in_box(rx0, rx1, px), ls, px, py)
    case Wind{r, g, b, a, +odd, ry0, ry1, +rx0, +rx1, ss}:
      wind_at(in_box(rx0, rx1, px), odd, ss, px, py)
    case Oval{r, g, b, a, ry0, ry1, +rx0, +rx1, +cx, +cy, +ro, +ri, +hole}:
      oval_at(in_box(rx0, rx1, px), cx, cy, ro, ri, hole, px, py)
    case Glyphs{r, g, b, a, ry0, ry1, +rx0, +rx1, +x, +y, +sc, +ri, +ro, +gs}:
      text_at(in_box(rx0, rx1, px), x, y, sc, gs, ri, ro, px, py)
    case Clip{x0, y0, x1, y1}:
      0
    case ClipW{w}:
      0
    case Img{ry0, ry1, +rx0, +rx1, x, y, w, rows}:
      Bool.pick(U32, in_box(rx0, rx1, px), 255, 0)
    case Grad{radial, ga, ry0, ry1, ax, ay, bx, by, r0, r1, stops}:
      0
    case Pat{ga, ry0, ry1, x, y, w, h, rp, rows}:
      0

# source-over in straight alpha: sa the source's alpha after coverage
def over_a(+sa: U32, +da: U32) -> U32:
  +k = div_r((da * (255 - sa : U32) : U32), 255)
  (sa + k : U32)

def over_c(+sc: U32, +sa: U32, +dc: U32, +da: U32, +oa: U32) -> U32:
  +k = div_r((dc * da * (255 - sa : U32) : U32), 255)
  +num = (sc * sa + k : U32)
  Bool.pick(U32, U32.is_zero(oa), 0, min_u(div_r(num, oa), 255))

def fill_px(+r: U32, +g: U32, +b: U32, +sa: U32, d: P4) -> P4:
  match d:
    case P4{+dr, +dg, +db, +da}:
      +oa = over_a(sa, da)
      P4{over_c(r, sa, dr, da, oa), over_c(g, sa, dg, da, oa), over_c(b, sa, db, da, oa), oa}

# destination-out by coverage c (0..255)
def clear_px(+c: U32, d: P4) -> P4:
  match d:
    case P4{+dr, +dg, +db, +da}:
      +na = div_r((da * (255 - c : U32) : U32), 255)
      Bool.pick(P4, U32.is_zero(na), P4{0, 0, 0, 0}, P4{dr, dg, db, na})

def apply(is_clear: Bool, +c: U32, +r: U32, +g: U32, +b: U32, +a: U32, d: P4) -> P4:
  match is_clear:
    case True{}:
      clear_px(c, d)
    case False{}:
      fill_px(r, g, b, div_r((a * c : U32), 255), d)

# kind 3, a copy (putImageData: the pixel replaced, no compositing; its
# rectangles are whole pixels)
def apply_k(is_copy: Bool, +k: U32, +c: U32, +r: U32, +g: U32, +b: U32, +a: U32, d: P4) -> P4:
  match is_copy:
    case True{}:
      P4{r, g, b, a}
    case False{}:
      apply(U32.is_eq(k, 2), c, r, g, b, a, d)

def img_paint(p: P4, +c: U32, d: P4) -> P4:
  match p:
    case P4{+r, +g, +b, +a}:
      fill_px(r, g, b, div_r((a * c : U32), 255), d)

def paint(+it: CI, +c: U32, +px: U32, +py: U32, d: P4) -> P4:
  match it:
    case Rect{+k, x0, y0, x1, y1, +r, +g, +b, +a, ix0, iy0, ix1, iy1}:
      apply_k(U32.is_eq(k, 3), k, c, r, g, b, a, d)
    case Conv{+r, +g, +b, +a, ry0, ry1, rx0, rx1, ls}:
      fill_px(r, g, b, div_r((a * c : U32), 255), d)
    case Wind{+r, +g, +b, +a, odd, ry0, ry1, rx0, rx1, ss}:
      fill_px(r, g, b, div_r((a * c : U32), 255), d)
    case Oval{+r, +g, +b, +a, ry0, ry1, rx0, rx1, cx, cy, ro, ri, hole}:
      fill_px(r, g, b, div_r((a * c : U32), 255), d)
    case Glyphs{+r, +g, +b, +a, ry0, ry1, rx0, rx1, x, y, sc, ri, ro, gs}:
      fill_px(r, g, b, div_r((a * c : U32), 255), d)
    case Clip{x0, y0, x1, y1}:
      d
    case ClipW{w}:
      d
    case Img{ry0, ry1, rx0, rx1, +x, +y, +w, rows}:
      img_paint(img_px(x, y, w, rows, px, py), c, d)
    case Grad{radial, ga, ry0, ry1, ax, ay, bx, by, r0, r1, stops}:
      d
    case Pat{ga, ry0, ry1, x, y, w, h, rp, rows}:
      d

def grad_fill(p: P4, +ga: U32, +c: U32, d: P4) -> P4:
  match p:
    case P4{+r, +g, +b, +a}:
      +a2 = div_r((a * ga : U32), 255)
      fill_px(r, g, b, div_r((a2 * c : U32), 255), d)

# (a pattern's coordinate along one axis: the pixel from its origin, x biased
# by 4194304; repeated, taken modulo its size (a multiple of it added first,
# past the bias, so a pixel before the origin wraps too); else n, outside it,
# when it is before or past the image)
def pat_axis(rep: Bool, +p: U32, +o: U32, +n: U32) -> U32:
  match rep:
    case True{}:
      +m = (n * ((8388608 / n : U32) + 1 : U32) : U32)
      +v = (((p + 4194304 : U32) + m : U32) - o : U32)
      (v % n : U32)
    case False{}:
      +v = ((p + 4194304 : U32) - o : U32)
      Bool.pick(U32, (v < n : U32), v, n)

# (a match: the row walk is made only inside the image)
def pat_cell(out: Bool, +u: U32, +v: U32, rows: List<&2, List<&2, U32>>) -> P4:
  match out:
    case True{}:
      P4{0, 0, 0, 0}
    case False{}:
      +row = row_at(rows, U32.to_nat(v))
      +cell = List.take(&2, U32, List.drop(&2, U32, row, U32.to_nat((u * 4 : U32))), 4n)
      P4{nth_u(cell, 0n), nth_u(cell, 1n), nth_u(cell, 2n), nth_u(cell, 3n)}

def pat_px(+x: U32, +y: U32, +w: U32, +h: U32, +rp: U32, rows: List<&2, List<&2, U32>>, +px: U32, +py: U32) -> P4:
  +u = pat_axis(Bool.not(U32.is_zero(U32.and(rp, 1))), px, x, w)
  +v = pat_axis(Bool.not(U32.is_zero(U32.and(rp, 2))), py, y, h)
  +out = (u >= w : U32) || (v >= h : U32)
  pat_cell(out, u, v, rows)

# (an item painted by the gradient or the pattern before it: its colour at
# the pixel, its alpha times the context's globalAlpha and the coverage)
def paint_g(+g: CI, +it: CI, +c: U32, +px: U32, +py: U32, d: P4) -> P4:
  match g:
    case Grad{+mode, +ga, ry0, ry1, +ax, +ay, +bx, +by, +r0, +r1, stops}:
      grad_fill(grad_at(grad_t(mode, ax, ay, bx, by, r0, r1, px, py), stops), ga, c, d)
    case Pat{+ga, ry0, ry1, +x, +y, +w, +h, +rp, rows}:
      grad_fill(pat_px(x, y, w, h, rp, rows, px, py), ga, c, d)
    case _:
      paint(it, c, px, py, d)

def step(touch: Bool, +g: CI, +it: CI, +c: U32, +px: U32, +py: U32, d: P4) -> P4:
  match touch:
    case False{}:
      d
    case True{}:
      paint_g(g, it, c, px, py, d)

# (the clip's coverage after an item: a clip's own, else as it was)
def next_cc(+it: CI, +px: U32, +py: U32, +cc: U32) -> U32:
  match it:
    case Clip{+x0, +y0, +x1, +y1}:
      rect_cov(x0, y0, x1, y1, 0, 0, 0, 0, px, py)
    case ClipW{+w}:
      +k = cov(w, px, py)
      div_r((cc * k : U32), 255)
    case _:
      cc

# (an item's coverage within the clip: a copy, putImageData's, ignores it)
def in_clip(+it: CI, +c: U32, +cc: U32) -> U32:
  match it:
    case Rect{+k, x0, y0, x1, y1, r, g, b, a, ix0, iy0, ix1, iy1}:
      Bool.pick(U32, U32.is_eq(k, 3), c, div_r((c * cc : U32), 255))
    case _:
      div_r((c * cc : U32), 255)

# cc: the clip's coverage of the pixel, 0..255
# cc: the clip's coverage of the pixel, 0..255; g: the gradient that paints
# the next item (nothing() when none)
def pixel_go(xs: List<&2, CI>, +px: U32, +py: U32, +cc: U32, +g: CI, d: P4) -> P4:
  match xs:
    case Nil{}:
      d
    case Con{+it, t}:
      +c = in_clip(it, cov(it, px, py), cc)
      +ng = Bool.pick(CI, is_grad(it), it, nothing())
      pixel_go(t, px, py, next_cc(it, px, py, cc), ng, step(Bool.not(U32.is_zero(c)), g, it, c, px, py, d))

# the items whose rows reach pixel row py (the rest cannot touch it)
def in_row(+it: CI, +py: U32) -> Bool:
  match it:
    case Rect{k, x0, +y0, x1, +y1, r, g, b, a, ix0, iy0, ix1, iy1}:
      (y0 < ((py + 1 : U32) * 4 : U32) : U32) && (y1 > (py * 4 : U32) : U32)
    case Conv{r, g, b, a, +ry0, +ry1, rx0, rx1, ls}:
      (py >= ry0 : U32) && (py < ry1 : U32)
    case Wind{r, g, b, a, odd, +ry0, +ry1, rx0, rx1, ss}:
      (py >= ry0 : U32) && (py < ry1 : U32)
    case Oval{r, g, b, a, +ry0, +ry1, rx0, rx1, cx, cy, ro, ri, hole}:
      (py >= ry0 : U32) && (py < ry1 : U32)
    case Glyphs{r, g, b, a, +ry0, +ry1, rx0, rx1, x, y, sc, ri, ro, gs}:
      (py >= ry0 : U32) && (py < ry1 : U32)
    case Clip{x0, y0, x1, y1}:
      True{}
    case ClipW{w}:
      True{}
    case Img{+ry0, +ry1, rx0, rx1, x, y, w, rows}:
      (py >= ry0 : U32) && (py < ry1 : U32)
    case Grad{radial, ga, +ry0, +ry1, ax, ay, bx, by, r0, r1, stops}:
      (py >= ry0 : U32) && (py < ry1 : U32)
    case Pat{ga, +ry0, +ry1, x, y, w, h, rp, rows}:
      (py >= ry0 : U32) && (py < ry1 : U32)

# (an edge crosses row py's band: the only edges a sample in that row counts)
def seg_in_row(s: Sg, +py: F32) -> Bool:
  match s:
    case Sg{x0, +y0, x1, +y1}:
      (min_f(y0, y1) < (py + 1.0 : F32) : F32) && (max_f0(y0, y1) > py : F32)

def segs_row(ss: List<&2, Sg>, +py: F32) -> List<&2, Sg>:
  match ss:
    case Nil{}:
      Nil{}
    case Con{+s, t}:
      +rest = segs_row(t, py)
      Bool.pick(List<&2, Sg>, seg_in_row(s, py), s <> rest, rest)

# an item as row py sees it: a polygon by winding keeps the edges that
# cross the row (exact: a sample's winding counts only those)
def item_row(+it: CI, +py: U32) -> CI:
  match it:
    case Wind{+r, +g, +b, +a, +odd, +ry0, +ry1, +rx0, +rx1, ss}:
      Wind{r, g, b, a, odd, ry0, ry1, rx0, rx1, segs_row(ss, U32.to_f32(py))}
    case ClipW{w}:
      ClipW{item_row(w, py)}
    case _:
      it

def keep_row(yes: Bool, +it: CI, +py: U32, rest: List<&2, CI>) -> List<&2, CI>:
  match yes:
    case True{}:
      item_row(it, py) <> rest
    case False{}:
      rest

def row_items(xs: List<&2, CI>, +py: U32) -> List<&2, CI>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+it, t}:
      keep_row(in_row(it, py), it, py, row_items(t, py))

def p4_list(p: P4, +acc: List<&2, U32>) -> List<&2, U32>:
  match p:
    case P4{+r, +g, +b, +a}:
      r <> (g <> (b <> (a <> acc)))

# a row's pixels from x for n pixels, as r, g, b, a each, before acc; a
# pixel outside the canvas (x >= w) is transparent black, as getImageData's
def row_go(n: Nat, +xs: List<&2, CI>, +x: U32, +py: U32, +w: U32, +acc: List<&2, U32>) -> List<&2, U32>:
  match n:
    case 0n:
      acc
    case 1n+k:
      +rest = row_go(k, xs, (x + 1 : U32), py, w, acc)
      +inside = (x < w : U32)
      p4_list(Bool.pick(P4, inside, pixel_go(xs, x, py, 255, nothing(), P4{0, 0, 0, 0}), P4{0, 0, 0, 0}), rest)

def rows_go(n: Nat, +xs: List<&2, CI>, +sx: U32, +y: U32, +sw: Nat, +w: U32, +h: U32) -> List<&2, U32>:
  match n:
    case 0n:
      Nil{}
    case 1n+k:
      +rest = rows_go(k, xs, sx, (y + 1 : U32), sw, w, h)
      +inside = (y < h : U32)
      row_go(sw, Bool.pick(List<&2, CI>, inside, row_items(xs, y), Nil{}), sx, y, w, rest)

# The pixels of the rectangle (sx, sy, sw, sh) of a w x h canvas holding
# the items `xs`, as getImageData's data: r, g, b, a for each pixel, rows
# top to bottom.
def pixels(+xs: List<&2, U32>, +w: U32, +h: U32, +sx: U32, +sy: U32, +sw: U32, +sh: U32) -> List<&2, U32>:
  rows_go(U32.to_nat(sh), items(xs), sx, sy, U32.to_nat(sw), w, h)
