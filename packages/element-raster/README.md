# element-raster

A 2D rasterizer with Chrome's antialiasing rules (rectangles, polygons by winding, circles, strokes with caps and joins, clips, gradients, bitmap text), and a Cairo-shaped drawing API over it.

```bend
import element-raster@0.1.0.0/draw.bend as Draw
```

Import the module you use: `package.bend` only gathers the modules for the
hub, and exposes no names of its own.

Written for Element, a browser engine for agents in Bend 2, and kept free of
anything specific to it.

## Modules

- `canvas.bend`
- `draw.bend`

## Depends on

- `element-font@0.1.0.0`

## Native code

Pure Bend: no `.c` or `.js` files.

## Not covered yet

- `draw.bend` has no transforms, dashes, gradient or pattern sources, images,
  ellipses, or operators other than source-over (and `clear_rect`). The
  rasterizer itself paints gradients, patterns and images (display list
  kinds 12, 13 and 14).
- Text is the Spleen 8x16 bitmap font only, at whole scales and whole pixels.
- A rectangle path stroked (`rectangle` then `stroke`) is a path stroke,
  covered by 16 samples a pixel: its corner pixels are the area's (64 and 191
  for a 1 px line on the half pixel) where Chrome's `strokeRect` has 128.
  `stroke_rect` draws Chrome's ring. Chrome's own stroke of such a path was
  not measured.

## Versions

`0.F.A.N`. The first number stays 0. `F` is the phase: 1 runs inside
Element under its test suites, 2 has laws for every input and a differential
oracle in the package, 3 is kernel-checked (`--verdict`) and fuzzed, 4 is a
long stable run. `A` goes up when the API changes. `N` goes up with each
fix, speed gain or new proof.

## Licence

Apache-2.0. See `LICENSE` and `NOTICE`.
