# Design

## Goal

Teach the `string-formatting` concept: building strings with `Format`, with control over the digits of numbers, and repeating a character with `StringOfChar`.

## Learning objectives

- Build a string from a template with `Format`, and `%s` and `%d` placeholders.
- Round a real to a given number of decimals with the precision of `%f`, as in `%.1f`.
- Pad an integer with zeros to a number of digits with the precision of `%d`, as in `%.3d`, rather than with a width.
- Pad a string to a fixed length with `StringOfChar`, using `Length`.

## Out of scope

- Widths, `%-s`, indexes and `*`: the introduction teaches widths, but no task needs them.
- `FloatToStr`, `FloatToStrF` and `Str`, which `about.md` covers.
- Line breaks: the prerequisites do not teach `LineEnding`, so task 3 returns its three sentences on one line.

## Concepts

- `string-formatting`: `Format` with its placeholders, precisions and widths, `FloatToStr`, `FloatToStrF`, `Str`, and `StringOfChar`.

## Prerequisites

- `strings`: strings, `+`, `Length` and `IntToStr`, and the `SysUtils` unit, which brings `conditionals`, `numbers` (reals and `Round`), `booleans` and `basics`.

## Notes for maintainers

- Adapted from `go/party-robot`, with its story and test cases, and following the Fortran track's version of it.
  - Task 3 returns its three sentences on one line, separated by spaces, rather than on three lines: the prerequisites do not teach `LineEnding`, and a line break inside a test's expected string would also split the TAP output across lines.
  - The names and directions are ASCII, such as `Xuan Jing` for Go's `Xuân Jing`, `Renee` for `Renée`, and `by the window` for `by the façade`, as on the Fortran track: `Format` widths count bytes, not letters, and the test runner's handling of multi-byte characters in failure messages is unknown.
  - Task 4, `SeatingPlanLine`, is new: it practises `StringOfChar`, which the Go exercise does not cover.
- Tests were added for a one-digit age, a distance whose rounding carries into a new digit (`9.96` to `10.0`), and a table number with one digit in task 3.
- No test has a distance exactly halfway between two results, since `Format` rounds such a value away from zero, but most such decimals are not stored exactly in a `double`.
- The Go output's "meters" is kept, although `need-for-speed` writes "metre".
