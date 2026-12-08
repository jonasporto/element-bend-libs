# Changelog

One line per published version. A version on BendHub never changes; a fix
is a new version.

## 2026-11-05

- element-ints 0.1.0.0, element-asn1 0.1.0.0: first versions.
- element-text 0.1.0.0: first version; its UTF-8 decoder is WHATWG's
  (overlong forms, surrogates and code points past U+10FFFF become U+FFFD).
- element-compress 0.1.0.0, then 0.1.0.1 (comments only: CRC-32 and Adler-32
  live in `checksum.bend`).
- element-image 0.1.0.0, then 0.1.0.1 (imports element-compress 0.1.0.1).

## 2026-11-06

- element-math 0.1.0.0, element-hostio 0.1.0.0, element-rfc3986 0.1.0.0:
  first versions.
- element-html 0.1.0.0: first version; a newline right after the start tag of
  `<pre>`, `<listing>` or `<textarea>` is not text (HTML Standard 13.2.6.4.7).
- element-css-syntax 0.1.0.0: first version, with backslash escapes inside
  strings.
- element-rfc3986 0.1.0.1, element-css-syntax 0.1.0.1: `package.bend` imports
  `PROOF.bend`, so the laws reach the hub; the code is unchanged.

## 2026-11-07

- element-crypto 0.1.0.0: SHA-1/2, HMAC, HKDF, AES-128-GCM, ChaCha20-Poly1305,
  X25519 on a 20-limb field, P-256 and P-384 on generated Montgomery fields,
  ECDSA in strict DER, RSA verification; its laws ship with it. Not audited.
- element-x509 0.1.0.0, element-tls13 0.1.0.0, element-http 0.1.0.0: first
  versions; each README states what it does not check. Not audited.

## 2026-12-08

- element-math 0.1.0.1: a number's shortest decimal digits made in one pass,
  an integer power without a quadratic product, a limb list's high zeros
  dropped in one pass. Same answers.
- element-rfc3986 0.1.0.2: a path segment split in one pass. Same answers.
- element-html 0.1.0.1: tables built as the HTML Standard's table modes
  (a row with no tbody gets one, foster parenting), adjacent text one node, a
  head `<template>` keeps its elements, scripts and sheets against the
  document's base URL.
- element-css-syntax 0.1.0.2: `@supports` conditions kept beside their rules
  (U+0005, for the caller to decide), `@media` nested in a group kept.
- element-http 0.1.1.0 (API change): `Http.Page` and `Visit` carry the
  response's status; a 4xx or 5xx response with a body is a page (the
  document the server sent), no longer an error; the Host header carries the
  port when it is not the scheme's own (RFC 9110 7.2); a head line split in
  one pass.
- element-regexp 0.1.0.0: first version. The ECMAScript regex engine
  (ECMA-262 22.2) with Unicode properties and case mapping generated from
  V8's own answers, and a PCRE2-shaped API (`pcre.bend`: compile,
  match_at, ovector, substring, substitute) whose tests are V8's answers.
- element-flexbox 0.1.0.0: first version. Flexbox arithmetic (CSS Flexible
  Box Layout 1 section 9) and a Yoga-shaped API (`yoga.bend`: style setters,
  nodes, calculate_layout, a child's box by its path). Yoga's
  Chrome-generated tests: 577 of the 578 converted pass; the one that fails
  (`flex_basis_length_flexes_in_row_no_narrower_than_inflexible_item`) gives
  95 px where Chrome gives 85.
- element-font 0.1.0.0: first version. The Spleen 8x16 bitmap font
  (BSD-2-Clause, in `NOTICE`) and its glyph lookup.
- element-raster 0.1.0.0: first version. A 2D rasterizer with Chrome's
  antialiasing rules and a Cairo-shaped API (`draw.bend`); 60 cases checked
  against Chrome's pixels. Imports element-font 0.1.0.0.
