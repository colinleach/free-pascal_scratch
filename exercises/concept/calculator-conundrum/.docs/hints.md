# Hints

## General

- The exception classes used here, `EArgumentException`, `EArgumentOutOfRangeException` and `EDivByZero`, all come from the `SysUtils` unit, which the stub already uses.

## 1. Implement the calculator operations

- A `case` statement can choose between string constants, as in the [Case Statements concept][concept-case-statements].
- `Format` with `%d` builds the result string, as in the [String Formatting concept][concept-string-formatting].

## 2. Handle illegal operations

- `raise` followed by `Create` raises an exception with a fixed message.
- `CreateFmt` builds a message from a format and its arguments, as `Format` does.
- A single quote inside a string is written twice, as in the [Strings concept][concept-strings].
- The `else` of a `case` statement catches every value that no label matches.

## 3. Handle errors when dividing by zero

- Put the division inside a `try ... except` statement.
- An `on` line names the class of exception it handles; any other exception passes through to the caller.
- A handler can assign to `result`, as any other statement can.

[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-string-formatting]: https://exercism.org/tracks/free-pascal/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
