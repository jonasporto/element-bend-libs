# Element libraries for Bend

Libraries for [Bend 2](https://github.com/bendlang/bend), written while
building Element, a browser engine for AI agents, and kept free of anything
specific to it. Each directory under `packages/` is one BendHub package.

| Package (on BendHub) | Latest | What it does | Native code |
|---|---|---|---|
| [`element-html`](https://hub.bend-lang.com/n/element-html) | `0.1.0.2` | HTML parser after the WHATWG algorithm: the full tokenizer, tree construction reduced to what server-rendered pages need (no adoption agency, foster parenting, `<template>` or foreign content yet), entities, serialization | none |
| [`element-regexp`](https://hub.bend-lang.com/n/element-regexp) | `0.1.0.1` | ECMAScript regexes (lookbehind, backreferences, named groups, `\p{...}`) as V8 matches them, with a PCRE2-shaped API | none |
| [`element-flexbox`](https://hub.bend-lang.com/n/element-flexbox) | `0.1.0.0` | CSS Flexbox layout (Flexible Box Layout 1 section 9), with a Yoga-shaped API | none |
| [`element-raster`](https://hub.bend-lang.com/n/element-raster) | `0.1.0.0` | A 2D rasterizer with Chrome's antialiasing (polygons by winding, curves, strokes with caps and joins, clips, gradients, bitmap text), with a Cairo-shaped API | none |
| [`element-font`](https://hub.bend-lang.com/n/element-font) | `0.1.0.0` | An 8x16 bitmap font (Spleen, BSD-2-Clause) and its glyph lookup | none |
| [`element-css-syntax`](https://hub.bend-lang.com/n/element-css-syntax) | `0.1.0.3` | A style sheet split into rules and declarations (CSS Syntax 3) | none |
| [`element-rfc3986`](https://hub.bend-lang.com/n/element-rfc3986) | `0.1.0.2` | URLs as RFC 3986: parse, resolve, remove dot segments | none |
| [`element-tls13`](https://hub.bend-lang.com/n/element-tls13) | `0.1.0.1` | TLS 1.3 client (and TLS 1.2), a pure state machine | none |
| [`element-x509`](https://hub.bend-lang.com/n/element-x509) | `0.1.0.1` | X.509: PEM, parsing, host names, validity, path building | none |
| [`element-asn1`](https://hub.bend-lang.com/n/element-asn1) | `0.1.0.0` | DER reading (X.690) | none |
| [`element-crypto`](https://hub.bend-lang.com/n/element-crypto) | `0.1.0.1` | SHA-1/2, HMAC/HKDF, AES-128-GCM, ChaCha20-Poly1305, X25519, P-256, RSA verification | none |
| [`element-math`](https://hub.bend-lang.com/n/element-math) | `0.1.0.1` | Big naturals (Montgomery), binary64 in software, correctly rounded elementary functions | none |
| [`element-ints`](https://hub.bend-lang.com/n/element-ints) | `0.1.0.0` | Signed 32-bit helpers on `U32` | none |
| [`element-text`](https://hub.bend-lang.com/n/element-text) | `0.1.0.1` | UTF-8 (WHATWG decoder), Latin-1, charset sniffing, base64, JSON | none |
| [`element-compress`](https://hub.bend-lang.com/n/element-compress) | `0.1.0.1` | DEFLATE inflate, zlib and gzip framing, CRC-32, Adler-32 | none |
| [`element-image`](https://hub.bend-lang.com/n/element-image) | `0.1.0.1` | PNG encoder for 8-bit RGB | none |
| [`element-hostio`](https://hub.bend-lang.com/n/element-hostio) | `0.1.0.0` | Host effects Base lacks: arguments, binary output, wall clock, loopback listener | C and JS, host IO only |
| [`element-http`](https://hub.bend-lang.com/n/element-http) | `0.1.1.1` | HTTP/1.1 client over TCP and TLS: chunked, gzip, redirects, cookies, DNS | C and JS, DNS only |

## Install

There is no install step. Every package is on
[BendHub](https://hub.bend-lang.com/packages); a Bend 2 program imports a
module by package name and version, and `bend` fetches it (and what it
imports) on first use:

```bend
import element-html@0.1.0.2/parse.bend as Parse
import element-regexp@0.1.0.1/pcre.bend as Pcre
import element-flexbox@0.1.0.0/yoga.bend as Yoga
```

Import the module you use (`parse.bend`, `utf8.bend`, `url.bend`, `pcre.bend`,
...): `package.bend` only gathers a package's modules for the hub. A name and
version (or the version's hash, printed when it was published) always gets the
same files. To read or vendor the code, this repository has every package
under `packages/`, as published.

## How they are checked

Every package runs inside Element and is held by its test suites: the HTML
parser against html5lib-tests, the URL parser against all 42 examples of
RFC 3986 §5.4, TLS against RFC 8448's trace, the crypto
against RFC and NIST vectors, binary64 against V8, the regex API against V8's answers, flexbox against
Yoga's Chrome-generated tests (577 of the 578 converted pass; one
`flex-basis` case gives 95 px where Chrome gives 85), the rasterizer against
Chrome's pixels (60 cases). Before the first publish
they were also compared, once, with the hub's other packages on neutral
sets: Wycheproof for HMAC, AES-GCM, ChaCha20-Poly1305 and X25519 (every
case passed), 3000 UTF-8 sequences against V8's `TextDecoder` (no
difference), JSONTestSuite, a zlib corpus and tinycss2. Each package README lists what is known
to be weaker, and better packages on the hub where they exist.

## Versions

`0.F.A.N`. The first number stays 0. `F` is the phase: 1 runs inside Element
under its test suites (every package today), 2 has laws for every input and a
differential oracle in the package, 3 is kernel-checked (`--verdict`) and
fuzzed, 4 is a long stable run. `A` goes up when the API changes. `N` goes
up with each fix, speed gain or new proof. A version never moves: an import
by name and version, or by hash, always gets the same files.

## Licence

Apache-2.0. See `LICENSE`. Each package carries its own copy. element-font
also carries the Spleen font's data under BSD-2-Clause; its `NOTICE` has the
text.

## Security

See `SECURITY.md`. A publish on BendHub is permanent; a fix ships as a new
version.
