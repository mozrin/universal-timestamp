# Universal Timestamp changelog

## 0.12.0 · Timex

- Strict and lenient parsing now reject dates outside signed 64-bit Unix
  nanoseconds with `UT_ERR_OUT_OF_RANGE`. Both endpoints round-trip exactly.
  [Issue #15](https://github.com/mozrin/universal-timestamp/issues/15)
- PowerShell can import `universal_timestamp.ps1` directly. The CLI prints
  signed 64-bit nanoseconds on platforms with a 32-bit `long`.
  [Issue #14](https://github.com/mozrin/universal-timestamp/issues/14)
- Corrected the formatting example in the C header and documented the
  exact timestamp limits.

## 0.11.1 · Timex

The [first Timex release](https://github.com/mozrin/universal-timestamp/releases/tag/0.11.1)
included six wrappers, the CLI, a C quick start, public documentation and
updated repository links.

The [wiki changelog](https://github.com/mozrin/universal-timestamp/wiki/Changelog)
includes earlier development tags and the Nooblet prerelease.

by-dolly
