import Base
import ./spleen8x16.bend as Spleen

# Glyph lookup and pixel test for the 8x16 bitmap font. A code outside the
# table draws as a hollow box, so a missing glyph is visible, not silent.

def box_glyph() -> Spleen.G:
  Spleen.G{0, 4286677377, 2172748161, 2172748161, 2172748287}

def find_go(xs: List<&2, Spleen.G>, +code: U32, found: Spleen.G) -> Spleen.G:
  match xs:
    case Nil{}:
      found
    case Con{g, t}:
      match g:
        case Spleen.G{+c, +r0, +r1, +r2, +r3}:
          find_go(t, code, Bool.pick(Spleen.G, U32.is_eq(c, code), Spleen.G{c, r0, r1, r2, r3}, found))

def glyph(+code: U32) -> Spleen.G:
  find_go(Spleen.table(), code, box_glyph())

def word_at(g: Spleen.G, +i: U32) -> U32:
  match g:
    case Spleen.G{c, r0, r1, r2, r3}:
      Bool.pick(U32, U32.is_eq(i, 0), r0, Bool.pick(U32, U32.is_eq(i, 1), r1, Bool.pick(U32, U32.is_eq(i, 2), r2, r3)))

# 2^n for n in 0..31 without recursion (U32.pow walks a Nat, which a bad
# shift would make billions of steps long).
def bit(+n: U32) -> U32:
  U32.shln(1, U32.to_nat((n % 32 : U32)))

def ink_in(inside: Bool, +g: Spleen.G, +col: U32, +row: U32) -> Bool:
  match inside:
    case False{}:
      False{}
    case True{}:
      U32.is_eq((word_at(g, (row / 4 : U32)) / bit(((8 * (3 - (row % 4 : U32)) : U32) + (7 - col) : U32)) % 2 : U32), 1)

# Is pixel (col, row) of the 8x16 cell inked? Out of the cell: no.
def ink(+g: Spleen.G, +col: U32, +row: U32) -> Bool:
  ink_in((col < 8 : U32) && (row < 16 : U32), g, col, row)
