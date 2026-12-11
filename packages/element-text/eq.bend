import Base

# String equality, exact code points, through String.order, which Bend's C emit
# turns into a direct loop (a spin). Base's String.eq since Bend 2.0.41 settles
# heads before tails for proofs with two defs that call each other: it does not
# spin, and neither does a def that calls it. A lexer, a parser and a layout
# engine paid 6-10% of their instructions for that. Use this where equality is
# hot; drop it when Base's String.eq spins again.
def eq(a: String, b: String) -> Bool:
  Cmp.is_eq(String.order(a, b))
