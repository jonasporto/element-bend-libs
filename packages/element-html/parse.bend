import Base
import ./dom.bend as Dom
import ./tokenize.bend as Tk

# HTML tree construction, after the WHATWG algorithm (HTML section 13.2.6),
# reduced to what server-rendered pages need. Every input parses: there is no
# "malformed HTML" error, only repairs, as in browsers.
#
# - html, head and body are implied. Head elements (meta, link, title, style,
#   script, base, noscript, template) before any body content go to <head>.
# - Void elements (br, img, input, meta, link, hr, ...) never take children.
# - Implied end tags: a block start closes an open <p>; <li> closes an open
#   <li> (up to its list); <dt>/<dd> close each other; a heading closes an
#   open heading; <option> closes <option>; <tr> closes <tr>; <td>/<th>
#   close a cell; <a> closes an open <a>.
# - An end tag closes the matching open element and everything above it, in
#   scope (a table, a cell, a caption, a template... bound it); an end tag
#   with no match is ignored. At the end, everything open closes.
# - Tables (13.2.6.4.9-15, "in table" to "in cell"): the insertion mode is
#   the nearest table part, cell, caption, template or body on the stack
#   (mode_go). A row with no tbody gets one (<table><tr> is table > tbody >
#   tr), a cell with no row gets one, a col its colgroup; a section, row or
#   cell closes the one it replaces; content that is not a table's goes
#   before the table (foster parenting: a foster frame closes into the
#   table's parent, where the table, still open, will land after it), and
#   white space stays in it; a table part outside any table is ignored, as
#   the body's parser ignores it (a template's contents keep theirs).
# - Adjacent text in one parent is one text node, as the DOM's parser makes it.
# Not modelled yet: the adoption agency algorithm (misnested formatting
# tags), <template> contents' own modes, foreign content, quirks mode's
# <table> that does not close a <p>.

type Frame is Data:
  Frame{tag: String, attrs: +List<Dom.Attr>, kids: +List<Dom.Node>, head: Bool, foster: Bool}

# stack: open elements, top first; the body frame is always at the bottom.
# cm: where a comment goes (13.2.6: the insertion mode's "comment token"):
# 0 before head, 4 after head and 3 after body: the document or <html>,
# which this DOM does not keep, so it is dropped; 1 in head: into head (or
# the open head element); 2 in body: the open element.
type B is Data:
  B{stack: +List<Frame>, head: +List<Dom.Node>, body_attrs: +List<Dom.Attr>, in_body: Bool, html_attrs: +List<Dom.Attr>, cm: U32}

def is_one_of(+s: String, xs: List<&2, String>) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{h, t}:
      String.eq(s, h) || is_one_of(s, t)

def void_tags() -> List<&2, String>:
  ["area", "base", "basefont", "bgsound", "br", "col", "embed", "frame", "hr", "img", "input", "keygen", "link", "meta", "param", "source", "track", "wbr"]

def head_tags() -> List<&2, String>:
  ["base", "link", "meta", "style", "script", "title", "noscript", "template"]

def closes_p() -> List<&2, String>:
  ["address", "article", "aside", "blockquote", "center", "details", "dialog", "dir", "div", "dl", "fieldset",
   "figcaption", "figure", "footer", "form", "h1", "h2", "h3", "h4", "h5", "h6", "header", "hgroup", "hr",
   "main", "menu", "nav", "ol", "p", "pre", "section", "summary", "table", "ul", "li", "dd", "dt"]

def headings() -> List<&2, String>:
  ["h1", "h2", "h3", "h4", "h5", "h6"]

# Scope boundaries: an open element below one of these is out of reach.
def scope_tags() -> List<&2, String>:
  ["button", "table", "td", "th", "caption", "marquee", "object", "applet", "template", "html", "body"]

def is_ws_text(s: String) -> Bool:
  match s:
    case SNil{}:
      True{}
    case SCon{+h, t}:
      Char.is_space(h) && is_ws_text(t)

# ---- frames ------------------------------------------------------------------------

def frame_tag(f: Frame) -> String:
  match f:
    case Frame{tag, attrs, kids, head, foster}:
      tag

def top_tag(xs: List<&2, Frame>) -> String:
  match xs:
    case Nil{}:
      SNil{}
    case Con{f, t}:
      frame_tag(f)

# (text after text joins it: the parser appends to the last text node)
def text_of(n: Dom.Node) -> String:
  match n:
    case Dom.Element{tag, attrs, children}:
      SNil{}
    case Dom.TextNode{+content, tnid}:
      content

def is_text_node(n: Dom.Node) -> Bool:
  match n:
    case Dom.Element{tag, attrs, children}:
      False{}
    case Dom.TextNode{content, tnid}:
      True{}

# A frame's kids are kept newest first and put in document order when it
# closes, adjacent text joined there (13.2.6.1 "insert a character": text
# after text is appended to it). Joined at the close, each piece is copied
# once; joined at each append, a run of n pieces was copied n times.
# (o: the next sibling, already in order; x: the one before it)
def kid_join(both: Bool, x: Dom.Node, o: Dom.Node, rest: List<&2, Dom.Node>) -> List<&2, Dom.Node>:
  match both:
    case True{}:
      Dom.TextNode{text_of(x) ++ text_of(o), 0} <> rest
    case False{}:
      x <> Con{o, rest}

def kid_front(+x: Dom.Node, out: List<&2, Dom.Node>) -> List<&2, Dom.Node>:
  match out:
    case Nil{}:
      [x]
    case Con{+o, rest}:
      kid_join(is_text_node(x) && is_text_node(o), x, o, rest)

def kids_in_order(xs: List<&2, Dom.Node>, out: List<&2, Dom.Node>) -> List<&2, Dom.Node>:
  match xs:
    case Nil{}:
      out
    case Con{x, t}:
      kids_in_order(t, kid_front(x, out))

def add_kid(f: Frame, +n: Dom.Node) -> Frame:
  match f:
    case Frame{tag, attrs, kids, head, foster}:
      Frame{tag, attrs, n <> kids, head, foster}

def append_node(xs: List<&2, Frame>, +n: Dom.Node) -> List<&2, Frame>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{f, t}:
      add_kid(f, n) <> t

def node_of(f: Frame) -> Dom.Node:
  match f:
    case Frame{tag, attrs, kids, head, foster}:
      Dom.Element{tag, attrs, kids_in_order(kids, Nil{})}

# Foster parenting (13.2.6.1): a node goes to the frame below the nearest
# open table, where it lands before the table (the table joins that frame
# when it closes), or into a template met first (its contents); `seen`: the
# frame before this one was the table
def foster_add(xs: List<&2, Frame>, +n: Dom.Node, +seen: Bool) -> List<&2, Frame>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{+f, +t}:
      match seen:
        case True{}:
          add_kid(f, n) <> t
        case False{}:
          +tag = frame_tag(f)
          Bool.pick(List<&2, Frame>, String.eq(tag, "template"), add_kid(f, n) <> t, f <> foster_add(t, n, String.eq(tag, "table")))

# where a closed frame's element goes: <head> (it was opened there), before
# the table (a foster frame), or the frame below it. A match, not a pick: a
# pick builds every arm, and the element (its kids put in order) with them.
type PL is Data:
  PLHead{}
  PLFoster{}
  PLBelow{}

def pl_of(f: Frame) -> PL:
  match f:
    case Frame{tag, attrs, kids, head, foster}:
      Bool.pick(PL, head, PLHead{}, Bool.pick(PL, foster, PLFoster{}, PLBelow{}))

def place(k: PL, n: Dom.Node, xs: List<&2, Frame>, head: List<&2, Dom.Node>, body_attrs: List<&2, Dom.Attr>, in_body: Bool, html_attrs: List<&2, Dom.Attr>, cm: U32) -> B:
  match k:
    case PLHead{}:
      B{xs, n <> head, body_attrs, in_body, html_attrs, cm}
    case PLFoster{}:
      B{foster_add(xs, n, False{}), head, body_attrs, in_body, html_attrs, cm}
    case PLBelow{}:
      B{append_node(xs, n), head, body_attrs, in_body, html_attrs, cm}

# Close the top frame: its element joins the frame below it, or <head> if it
# was opened there. The body frame (last) is never closed here.
def pop1(b: B) -> B:
  match b:
    case B{stack, +head, +body_attrs, +in_body, +html_attrs, +cm}:
      match stack:
        case Nil{}:
          B{Nil{}, head, body_attrs, in_body, html_attrs, cm}
        case Con{+f, rest}:
          match rest:
            case Nil{}:
              B{[f], head, body_attrs, in_body, html_attrs, cm}
            case Con{+g, +gs}:
              place(pl_of(f), node_of(f), Con{g, gs}, head, body_attrs, in_body, html_attrs, cm)

def stack_of(b: B) -> List<&2, Frame>:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      stack

# Is `name` open, above any scope boundary in `stop`?
def open_in(xs: List<&2, Frame>, +name: String, +stop: List<&2, String>) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{f, t}:
      match f:
        case Frame{+tag, attrs, kids, head, foster}:
          String.eq(tag, name) || (Bool.not(is_one_of(tag, stop)) && open_in(t, name, stop))

# Pop frames until one named `name` has been popped (the caller checked it is
# open). `top` says whether the top frame is `name`.
def close_go(fuel: Nat, +b: B, +name: String, top: Bool) -> B:
  match fuel:
    case 0n:
      b
    case 1n+k:
      match top:
        case True{}:
          pop1(b)
        case False{}:
          +b2 = pop1(b)
          close_go(k, b2, name, String.eq(top_tag(stack_of(b2)), name))

def close_to(+b: B, +name: String) -> B:
  close_go(List.length(&2, Frame, stack_of(b)), b, name, String.eq(top_tag(stack_of(b)), name))

def close_if(open: Bool, +b: B, +name: String) -> B:
  match open:
    case True{}:
      close_to(b, name)
    case False{}:
      b

def close_if_open(+b: B, +name: String, +stop: List<&2, String>) -> B:
  close_if(open_in(stack_of(b), name, stop), b, name)

# ---- start tags ---------------------------------------------------------------------

# (a match, not a pick: a pick closes, and builds the closed element, for
# every start tag; a <p> or a list with n children paid n per child)
def close_when(yes: Bool, +b: B, +name: String, +stop: List<&2, String>) -> B:
  match yes:
    case True{}:
      close_if_open(b, name, stop)
    case False{}:
      b

def pop_when(yes: Bool, b: B) -> B:
  match yes:
    case True{}:
      pop1(b)
    case False{}:
      b

def implied_closes(+b: B, +name: String) -> B:
  +ddt = String.eq(name, "dd") || String.eq(name, "dt")
  +cell = String.eq(name, "td") || String.eq(name, "th")
  +b1 = close_when(is_one_of(name, closes_p()), b, "p", scope_tags())
  +b2 = close_when(String.eq(name, "li"), b1, "li", ["ul", "ol", "button", "table", "td", "th", "body"])
  +b3 = close_when(ddt, close_when(ddt, b2, "dd", ["dl", "button", "table", "body"]), "dt", ["dl", "button", "table", "body"])
  +b4 = pop_when(is_one_of(name, headings()) && is_one_of(top_tag(stack_of(b3)), headings()), b3)
  +b5 = pop_when(String.eq(name, "option") && String.eq(top_tag(stack_of(b4)), "option"), b4)
  +b6 = close_when(String.eq(name, "tr"), b5, "tr", ["table", "body"])
  +b7 = close_when(cell, close_when(cell, b6, "td", ["tr", "table", "body"]), "th", ["tr", "table", "body"])
  close_when(String.eq(name, "a"), b7, "a", scope_tags())

def push(b: B, +f: Frame) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{f <> stack, head, body_attrs, in_body, html_attrs, cm}

def append(b: B, +n: Dom.Node) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{append_node(stack, n), head, body_attrs, in_body, html_attrs, cm}

def to_head(b: B, +n: Dom.Node) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{stack, n <> head, body_attrs, in_body, html_attrs, cm}

def enter_body(b: B) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{stack, head, body_attrs, True{}, html_attrs, 2}

def has_name(xs: List<&2, Dom.Attr>, +n: String) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{a, t}:
      match a:
        case Dom.Attr{k, v}:
          String.eq(k, n) || has_name(t, n)

def add_new(xs: List<&2, Dom.Attr>, +acc: List<&2, Dom.Attr>) -> List<&2, Dom.Attr>:
  match xs:
    case Nil{}:
      acc
    case Con{a, t}:
      match a:
        case Dom.Attr{+k, +v}:
          add_new(t, Bool.pick(List<&2, Dom.Attr>, has_name(acc, k), acc, List.append(&2, Dom.Attr, acc, [Dom.Attr{k, v}])))

# <html>'s attributes go to the root element (HTML 13.2.6.4.7: an attribute
# the element already has is kept).
def set_html_attrs(b: B, +attrs: List<&2, Dom.Attr>) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{stack, head, body_attrs, in_body, add_new(attrs, html_attrs), cm}

def set_body_attrs(b: B, +attrs: List<&2, Dom.Attr>) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{stack, head, List.append(&2, Dom.Attr, body_attrs, attrs), True{}, html_attrs, 2}

def in_body_of(b: B) -> Bool:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      in_body

type SK is Data:
  SHtml{}
  SIgnore{}
  SBody{}
  SHeadVoid{}
  SHeadOpen{}
  SVoid{}
  SOpen{}

def start_kind(+name: String, +in_body: Bool) -> SK:
  Bool.pick(SK, String.eq(name, "html"), SHtml{},
  Bool.pick(SK, String.eq(name, "head"), SIgnore{},
    Bool.pick(SK, String.eq(name, "body"), SBody{},
      Bool.pick(SK, Bool.not(in_body) && is_one_of(name, head_tags()) && is_one_of(name, void_tags()), SHeadVoid{},
        Bool.pick(SK, Bool.not(in_body) && is_one_of(name, head_tags()), SHeadOpen{},
          Bool.pick(SK, is_one_of(name, void_tags()), SVoid{}, SOpen{}))))))

def cm_of(b: B) -> U32:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, cm}:
      cm

def set_cm(b: B, +v: U32) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, cm}:
      B{stack, head, body_attrs, in_body, html_attrs, v}

# <head>, or a head element before the body (an implied head), is "in head"
def into_head(+b: B) -> B:
  Bool.pick(B, U32.is_zero(cm_of(b)), set_cm(b, 1), b)

# A head element goes to the current node (13.2.6.4.4, "in head": the
# appropriate place for inserting a node): <head> itself, or an element open
# above the body frame, a <template> (its contents). It went to <head> always,
# so a <script>, <link rel=stylesheet> or <base> in a template in <head> ran,
# applied or set the base URL, where Chrome keeps them inert in its contents.
def head_void(inside: Bool, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match inside:
    case True{}:
      append(b, Dom.Element{name, attrs, Nil{}})
    case False{}:
      to_head(into_head(b), Dom.Element{name, attrs, Nil{}})

def head_open(inside: Bool, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match inside:
    case True{}:
      push(b, Frame{name, attrs, Nil{}, False{}, False{}})
    case False{}:
      push(into_head(b), Frame{name, attrs, Nil{}, True{}, False{}})

def above_body(+b: B) -> Bool:
  Bool.not(String.eq(top_tag(stack_of(b)), "body"))

def on_start(k: SK, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match k:
    case SHtml{}:
      set_html_attrs(b, attrs)
    case SIgnore{}:
      into_head(b)
    case SBody{}:
      set_body_attrs(b, attrs)
    case SHeadVoid{}:
      head_void(above_body(b), b, name, attrs)
    case SHeadOpen{}:
      head_open(above_body(b), b, name, attrs)
    case SVoid{}:
      append(implied_closes(enter_body(b), name), Dom.Element{name, attrs, Nil{}})
    case SOpen{}:
      push(implied_closes(enter_body(b), name), Frame{name, attrs, Nil{}, False{}, False{}})


# ---- tables (HTML 13.2.6.4.9 "in table" to 13.2.6.4.15 "in cell") ------------------------------
# The insertion mode is the nearest of these frames on the stack (a
# foster-parented element, and anything inside a cell or a caption, sits
# above it): 0 in body, 1 in table, 2 in table body, 3 in row, 4 in cell,
# 5 in caption, 6 in column group, 7 in template; 99 decides nothing.
def mode_of_tag(+t: String) -> U32:
  Bool.pick(U32, String.eq(t, "td") || String.eq(t, "th"), 4,
  Bool.pick(U32, String.eq(t, "tr"), 3,
  Bool.pick(U32, String.eq(t, "tbody") || String.eq(t, "thead") || String.eq(t, "tfoot"), 2,
  Bool.pick(U32, String.eq(t, "table"), 1,
  Bool.pick(U32, String.eq(t, "caption"), 5,
  Bool.pick(U32, String.eq(t, "colgroup"), 6,
  Bool.pick(U32, String.eq(t, "template"), 7,
  Bool.pick(U32, String.eq(t, "body"), 0, 99))))))))

# (done: the frame before this one decided, as m)
def mode_go(xs: List<&2, Frame>, +done: Bool, +m: U32) -> U32:
  match xs:
    case Nil{}:
      Bool.pick(U32, done, m, 0)
    case Con{f, t}:
      match done:
        case True{}:
          m
        case False{}:
          +m2 = mode_of_tag(frame_tag(f))
          mode_go(t, Bool.not(U32.is_eq(m2, 99)), m2)

def mode_of(+b: B) -> U32:
  mode_go(stack_of(b), False{}, 0)

def is_tpart(+n: String) -> Bool:
  is_one_of(n, ["caption", "col", "colgroup", "tbody", "td", "tfoot", "th", "thead", "tr"])

def in_table_mode(+m: U32) -> Bool:
  U32.is_eq(m, 1) || U32.is_eq(m, 2) || U32.is_eq(m, 3)

# the current node is a table part that takes no content of its own
# (13.2.6.1: there, an insertion is foster-parented)
def foster_now(+b: B) -> Bool:
  is_one_of(top_tag(stack_of(b)), ["table", "tbody", "thead", "tfoot", "tr"])

# "clear the stack back to" a table, section or row context: pop until the
# current node is one of `stop`, never past the body or a template
def at_ctx(+b: B, +stop: List<&2, String>) -> Bool:
  +t = top_tag(stack_of(b))
  is_one_of(t, stop) || String.eq(t, "body") || String.eq(t, "template")

def clear_go(fuel: Nat, +b: B, +stop: List<&2, String>, done: Bool) -> B:
  match fuel:
    case 0n:
      b
    case 1n+k:
      match done:
        case True{}:
          b
        case False{}:
          +b2 = pop1(b)
          clear_go(k, b2, stop, at_ctx(b2, stop))

def clear_to(+b: B, +stop: List<&2, String>) -> B:
  clear_go(List.length(&2, Frame, stack_of(b)), b, stop, at_ctx(b, stop))

def open_frame(+name: String, +attrs: List<&2, Dom.Attr>) -> Frame:
  Frame{name, attrs, Nil{}, False{}, False{}}

def push_if(yes: Bool, +b: B, +name: String) -> B:
  match yes:
    case True{}:
      push(b, open_frame(name, Nil{}))
    case False{}:
      b

# a table part's start tag where a table, a section or a row is open: what
# it implies (a tbody for a row, a row for a cell, a colgroup for a col),
# after closing what it replaces
type TP is Data:
  TPAlone{}
  TPCol{}
  TPRow{}
  TPCell{}
  TPTable{}

def tp_of(+n: String) -> TP:
  Bool.pick(TP, String.eq(n, "col"), TPCol{},
  Bool.pick(TP, String.eq(n, "tr"), TPRow{},
  Bool.pick(TP, String.eq(n, "td") || String.eq(n, "th"), TPCell{},
  Bool.pick(TP, String.eq(n, "table"), TPTable{}, TPAlone{}))))

def table_part(k: TP, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match k:
    case TPAlone{}:
      push(clear_to(b, ["table"]), open_frame(name, attrs))
    case TPCol{}:
      append(push(clear_to(b, ["table"]), open_frame("colgroup", Nil{})), Dom.Element{name, attrs, Nil{}})
    case TPRow{}:
      +b1 = clear_to(b, ["tbody", "thead", "tfoot", "table"])
      push(push_if(String.eq(top_tag(stack_of(b1)), "table"), b1, "tbody"), open_frame(name, attrs))
    case TPCell{}:
      +b1 = clear_to(b, ["tr", "tbody", "thead", "tfoot", "table"])
      +b2 = push_if(String.eq(top_tag(stack_of(b1)), "table"), b1, "tbody")
      push(push_if(Bool.not(String.eq(top_tag(stack_of(b2)), "tr")), b2, "tr"), open_frame(name, attrs))
    case TPTable{}:
      # a table in a table closes the open one first
      push(close_if_open(b, "table", ["template", "html"]), open_frame(name, attrs))

# content that is not a table's, where the current node is a table part:
# before the table (a void element at once, another as a foster frame)
def foster_start(+b: B, +name: String, +attrs: List<&2, Dom.Attr>, void: Bool) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      match void:
        case True{}:
          B{foster_add(stack, Dom.Element{name, attrs, Nil{}}, False{}), head, body_attrs, in_body, html_attrs, cm}
        case False{}:
          B{Frame{name, attrs, Nil{}, False{}, True{}} <> stack, head, body_attrs, in_body, html_attrs, cm}

def foster_text(+b: B, +s: String) -> B:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      B{foster_add(stack, Dom.TextNode{s, 0}, False{}), head, body_attrs, in_body, html_attrs, cm}

# where a start tag goes, by the mode
type TS is Data:
  TSNormal{}
  TSIgnore{}
  TSPart{}
  TSCellPart{}
  TSCapPart{}
  TSCol{}
  TSHere{}
  TSFoster{}

def hidden_input(+name: String, +attrs: List<&2, Dom.Attr>) -> Bool:
  String.eq(name, "input") && String.eq(String.to_lower(Dom.attr(Dom.Element{name, attrs, Nil{}}, "type")), "hidden")

def ts_of(+m: U32, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> TS:
  +tp = is_tpart(name)
  +tm = in_table_mode(m)
  # script, style, template, a hidden input and a form go where the table
  # is open, not before it (13.2.6.4.9)
  +here = is_one_of(name, ["script", "style", "template", "form"]) || hidden_input(name, attrs)
  # html, head and body are the in-body rules' wherever they come (an
  # attribute merged, or nothing): never an element of their own
  +special = is_one_of(name, ["html", "head", "body"])
  Bool.pick(TS, special, TSNormal{},
  Bool.pick(TS, U32.is_zero(m) && tp, TSIgnore{},
  Bool.pick(TS, tm && (tp || String.eq(name, "table")), TSPart{},
  Bool.pick(TS, U32.is_eq(m, 4) && tp, TSCellPart{},
  Bool.pick(TS, U32.is_eq(m, 5) && tp, TSCapPart{},
  Bool.pick(TS, U32.is_eq(m, 6) && String.eq(name, "template"), TSHere{},
  Bool.pick(TS, U32.is_eq(m, 6), TSCol{},
  Bool.pick(TS, tm && here && foster_now(b), TSHere{},
  Bool.pick(TS, tm && foster_now(b), TSFoster{}, TSNormal{})))))))))

def col_other(part: Bool, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match part:
    case True{}:
      table_part(tp_of(name), b, name, attrs)
    case False{}:
      foster_start(b, name, attrs, is_one_of(name, void_tags()))

def col_start(is_col: Bool, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match is_col:
    case True{}:
      append(b, Dom.Element{name, attrs, Nil{}})
    case False{}:
      # anything else closes the column group and goes on in the table
      col_other(is_tpart(name) || String.eq(name, "table"), pop1(b), name, attrs)

def here_start(void: Bool, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match void:
    case True{}:
      append(b, Dom.Element{name, attrs, Nil{}})
    case False{}:
      push(b, open_frame(name, attrs))

def close_cell(+b: B) -> B:
  pop1(clear_to(b, ["td", "th"]))

def table_start(k: TS, +b: B, +name: String, +attrs: List<&2, Dom.Attr>) -> B:
  match k:
    case TSNormal{}:
      on_start(start_kind(name, in_body_of(b)), b, name, attrs)
    case TSIgnore{}:
      b
    case TSPart{}:
      table_part(tp_of(name), b, name, attrs)
    case TSCellPart{}:
      table_part(tp_of(name), close_cell(b), name, attrs)
    case TSCapPart{}:
      table_part(tp_of(name), pop1(clear_to(b, ["caption"])), name, attrs)
    case TSCol{}:
      col_start(String.eq(name, "col"), b, name, attrs)
    case TSHere{}:
      here_start(is_one_of(name, void_tags()) || String.eq(name, "form"), b, name, attrs)
    case TSFoster{}:
      foster_start(b, name, attrs, is_one_of(name, void_tags()))

# ---- tokens -------------------------------------------------------------------------

# An end tag closes in scope (13.2.4.2): a table part within its table (a
# section's or a row's end tag closes the rows and cells above it), any
# other within the default scope, which a table, a cell, a caption, a
# template... bound; </body> and </html> in a table are ignored
def default_scope() -> List<&2, String>:
  ["table", "td", "th", "caption", "marquee", "object", "applet", "template", "html"]

# (by a match: a pick ran every arm's closing for every end tag)
type TE is Data:
  TEHead{}
  TEHtml{}
  TEBr{}
  TEPart{}
  TEColgroup{}
  TECol{}
  TEOther{}

def te_of(+name: String) -> TE:
  Bool.pick(TE, String.eq(name, "head"), TEHead{},
  Bool.pick(TE, String.eq(name, "html") || String.eq(name, "body"), TEHtml{},
  Bool.pick(TE, String.eq(name, "br"), TEBr{},
  Bool.pick(TE, is_one_of(name, ["table", "tbody", "thead", "tfoot", "tr", "td", "th", "caption"]), TEPart{},
  Bool.pick(TE, String.eq(name, "colgroup"), TEColgroup{},
  Bool.pick(TE, String.eq(name, "col"), TECol{}, TEOther{}))))))

def end_go(k: TE, +b: B, +name: String) -> B:
  match k:
    case TEHead{}:
      Bool.pick(B, U32.is_eq(cm_of(b), 1), set_cm(b, 4), b)
    case TEHtml{}:
      +tm = in_table_mode(mode_of(b)) || String.eq(top_tag(stack_of(b)), "colgroup")
      Bool.pick(B, U32.is_eq(cm_of(b), 2) && Bool.not(tm), set_cm(b, 3), b)
    case TEBr{}:
      append(b, Dom.Element{"br", Nil{}, Nil{}})
    case TEPart{}:
      close_if_open(b, name, ["template", "html"])
    case TEColgroup{}:
      pop_when(String.eq(top_tag(stack_of(b)), "colgroup"), b)
    case TECol{}:
      b
    case TEOther{}:
      close_if_open(b, name, default_scope())

def on_end(+b: B, +name: String) -> B:
  end_go(te_of(name), b, name)

# Text: whitespace before the body is dropped; text in an open head element
# (title, style, script) stays there; anything else starts the body.
# text that is not white space after the body puts the parser back in body
def after_text(+b: B, +s: String) -> B:
  Bool.pick(B, U32.is_eq(cm_of(b), 3) && Bool.not(is_ws_text(s)), set_cm(b, 2), b)

def text_in(+b: B, +s: String) -> B:
  Bool.pick(B, Bool.not(in_body_of(b)) && is_ws_text(s) && String.eq(top_tag(stack_of(b)), "body"), b,
    Bool.pick(B, String.eq(top_tag(stack_of(b)), "body") && Bool.not(in_body_of(b)), append(enter_body(b), Dom.TextNode{s, 0}),
      append(b, Dom.TextNode{s, 0})))

# A newline right after <pre>, <listing> or <textarea>'s start tag is not
# text (13.2.6.4.7: "if the next token is a U+000A LINE FEED, ignore it"):
# the text is that element's first child. It was kept, and innerText of
# <pre>\nline</pre> read "\nline" (Chrome: "line").
def frame_fresh(xs: List<&2, Frame>) -> Bool:
  match xs:
    case Nil{}:
      False{}
    case Con{f, t}:
      match f:
        case Frame{+tag, attrs, kids, head, foster}:
          List.is_empty(&2, Dom.Node, kids) && (String.eq(tag, "pre") || String.eq(tag, "listing") || String.eq(tag, "textarea"))

def lf_dropped(drop: Bool, +s: String) -> String:
  match drop:
    case True{}:
      String.drop(s, 1n)
    case False{}:
      s

# (in a table part, 13.2.6.4.10 "in table text": white space stays in it,
# text that is not white space goes before the table)
# (text that is not white space in a column group closes it, then goes
# before the table as any other)
# (by a match: a pick closed the current element for every text token, to
# throw it away, and a list or a table body with n children paid n per text)
type TX is Data:
  TXNone{}
  TXFoster{}
  TXColgroup{}
  TXBody{}

def text_go(k: TX, +b: B, +s: String) -> B:
  match k:
    case TXNone{}:
      b
    case TXFoster{}:
      foster_text(b, s)
    case TXColgroup{}:
      foster_text(pop1(b), s)
    case TXBody{}:
      after_text(text_in(b, s), s)

def on_text(+b: B, +s0: String) -> B:
  +s = lf_dropped(frame_fresh(stack_of(b)) && String.starts_with(s0, "\n"), s0)
  +m = mode_of(b)
  +ws = is_ws_text(s)
  +tt = in_table_mode(m) && foster_now(b) && Bool.not(ws)
  +cg = U32.is_eq(m, 6) && String.eq(top_tag(stack_of(b)), "colgroup") && Bool.not(ws)
  text_go(Bool.pick(TX, String.is_empty(s), TXNone{}, Bool.pick(TX, tt, TXFoster{}, Bool.pick(TX, cg, TXColgroup{}, TXBody{}))), b, s)

# A comment goes where the parser is (see cm): the open element in body,
# head in head; one at document or <html> level is dropped.
def comment_node(+s: String) -> Dom.Node:
  Dom.Element{Dom.comment_tag(), [Dom.Attr{"data", s}], Nil{}}

def on_comment(+b: B, +s: String) -> B:
  +node = comment_node(s)
  +cm = cm_of(b)
  # in head, an open head element (noscript...) takes it; else head does
  Bool.pick(B, U32.is_eq(cm, 2), append(b, node),
    Bool.pick(B, U32.is_eq(cm, 1), Bool.pick(B, String.eq(top_tag(stack_of(b)), "body"), to_head(b, node), append(b, node)), b))

def on_token(t: Tk.Tok, +b: B) -> B:
  match t:
    case Tk.TStart{+name, +attrs, self_close}:
      table_start(ts_of(mode_of(b), b, name, attrs), b, name, attrs)
    case Tk.TEnd{+name}:
      on_end(b, name)
    case Tk.TText{+text}:
      on_text(b, text)
    case Tk.TComment{+text}:
      on_comment(b, text)

def build(toks: List<&2, Tk.Tok>, +b: B) -> B:
  match toks:
    case Nil{}:
      b
    case Con{t, rest}:
      build(rest, on_token(t, b))

# Close everything down to the body frame.
def close_all(fuel: Nat, +b: B) -> B:
  match fuel:
    case 0n:
      b
    case 1n+k:
      close_all(k, pop1(b))

def body_of(xs: List<&2, Frame>, attrs: List<&2, Dom.Attr>) -> Dom.Node:
  match xs:
    case Nil{}:
      Dom.Element{"body", attrs, Nil{}}
    case Con{f, t}:
      match f:
        case Frame{tag, a, kids, head, foster}:
          Dom.Element{"body", attrs, kids_in_order(kids, Nil{})}

def finish(b: B) -> Dom.Node:
  match b:
    case B{stack, head, body_attrs, in_body, html_attrs, +cm}:
      Dom.Element{"html", html_attrs, [
        Dom.Element{"head", Nil{}, List.reverse(&2, Dom.Node, head)},
        body_of(stack, body_attrs)
      ]}

def empty() -> B:
  B{[Frame{"body", Nil{}, Nil{}, False{}, False{}}], Nil{}, Nil{}, False{}, Nil{}, 0}

# Parse a document. Always succeeds: html > (head, body).
def parse(s: String) -> Dom.Node:
  +b = build(Tk.tokenize(s), empty())
  finish(close_all(List.length(&2, Frame, stack_of(b)), b))

def first_or(xs: List<&2, Dom.Node>) -> Dom.Node:
  match xs:
    case Nil{}:
      Dom.TextNode{SNil{}, 0}
    case Con{h, t}:
      h

# The body element of a parsed document.
def body(+doc: Dom.Node) -> Dom.Node:
  first_or(List.drop(&2, Dom.Node, Dom.element_children(doc), 1n))

def head(+doc: Dom.Node) -> Dom.Node:
  first_or(Dom.element_children(doc))

# ---- a compact dump for tests: tag(child child ...) and "text" ------------------------

def dump_list(xs: List<&2, Dom.Node>) -> String:
  match xs:
    case Nil{}:
      SNil{}
    case Con{h, t}:
      match h:
        case Dom.Element{tag, attrs, children}:
          " " ++ tag ++ "(" ++ dump_list(children) ++ " )" ++ dump_list(t)
        case Dom.TextNode{content, tnid}:
          " \"" ++ content ++ "\"" ++ dump_list(t)

def dump(n: Dom.Node) -> String:
  dump_list([n])
