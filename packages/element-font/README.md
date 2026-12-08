# element-font

The Spleen 8x16 bitmap font (ASCII and Latin-1) as data, with glyph lookup and a pixel test; a missing glyph draws as a box.

```bend
import element-font@0.1.0.0/font.bend as Font
```

Import the module you use: `package.bend` only gathers the modules for the
hub, and exposes no names of its own.

Written for Element, a browser engine for agents in Bend 2, and kept free of
anything specific to it.

## Modules

- `spleen8x16.bend`
- `font.bend`

## Depends on

- none beyond Base

## Native code

Pure Bend: no `.c` or `.js` files.

## Versions

`0.F.A.N`. The first number stays 0. `F` is the phase: 1 runs inside
Element under its test suites, 2 has laws for every input and a differential
oracle in the package, 3 is kernel-checked (`--verdict`) and fuzzed, 4 is a
long stable run. `A` goes up when the API changes. `N` goes up with each
fix, speed gain or new proof.

## Licence

Apache-2.0. See `LICENSE` and `NOTICE`.

`spleen8x16.bend` is data from the Spleen font by Frederic Cambus, under the BSD-2-Clause licence; its copyright and licence text are at the head of that file and in `NOTICE`. The rest of the package is Apache-2.0.
