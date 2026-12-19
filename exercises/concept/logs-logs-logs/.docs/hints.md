# Hints

## General

- An enumeration's values are in order, so they can be compared with `<`, `>`, `<=` and `>=`.
- The Reference Guide describes enumerations under [ordinal types][ref-guide-ordinal-types].

## 1. Parse the log level

- The level is always three characters, starting at position 2 of the line: `Copy`, from the [Strings concept][concept-strings], can take it out.
- A `case` statement can select on a `string`, as in the [Case Statements concept][concept-case-statements], with an `else` for anything else.

## 2. Convert a log line to the short format

- The numbers are not the values' positions, so `Ord` will not give them: a `case` statement on the level can pick each one.
- `IntToStr`, from the [Strings concept][concept-strings], converts a number to a `string`.

## 3. Spot the problems

- One comparison is enough, since the problem levels are the last three values of the enumeration.

## 4. Escalate a log level

- `Succ` gives the next value of an enumeration.
- `Succ` of the last value is an error, so check for it first: `High` gives the last value of an enumeration type.

[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-ordinal-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu4.html
