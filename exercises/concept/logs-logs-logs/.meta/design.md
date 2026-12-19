# Design

## Goal

Teach the `enums` concept: enumerated types, their order, and the routines that work on them.

## Learning objectives

- Return a value of an enumeration from a function.
- Select on an enumeration value with `case`.
- Compare enumeration values by their order.
- Use `Succ` and `High` to move through an enumeration, without going past its end.

## Out of scope

- Declaring an enumeration: the tests use its values, so the stub declares `TLogLevel`, and a stub without it would not compile.
- `for` loops over an enumeration, assigned values such as `(a = 1)`, arrays indexed by an enumeration, `ReadStr`, and subrange types, which `about.md` covers.

## Concepts

- `enums`: enumerations, `Ord`, `Succ`, `Pred`, `Low` and `High`, and enumerations in `case`.

## Prerequisites

- `case-statements`: `case`, including `case` on a string, which brings `strings`, with `Copy` and `IntToStr`, and everything before it.

## Notes for maintainers

- Adapted from `csharp/logs-logs-logs`, as on the Ballerina track, with its log levels, codes and test values.
- C#'s task 1 defines the enum, and task 2 adds an `Unknown` member.
  Here the stub declares the whole enumeration, with `llUnknown` first, so tasks 1 and 2 are merged into task 1.
- The task 2 numbers come from C#: there is no 3, and fatal is 42, so `Ord` cannot give them.
- Tasks 3 and 4 are new: they practise comparing values by their order, `Succ` and `High`, which C#'s tasks do not.
- `TapAssertTrue` cannot compare a `TLogLevel`, so the tests compare names, written with `WriteStr` by a helper, `LevelName`, in `TestCases.pas`: a failing test shows `llInfo` rather than a number.
- Tests were added for a lowercase code, a near-miss code and an empty line, which must all give `llUnknown`.
