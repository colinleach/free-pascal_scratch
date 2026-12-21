# Hints

## General

- The Free Pascal wiki's page on [strings][ref-fpwiki-string] shows the string routines in use.
- `UpperCase`, `LowerCase`, `IntToStr` and `StrToInt` come from the `SysUtils` unit, which the `uses` line in the stub already makes available.
- You can write functions of your own, as well as the ones the tasks ask for, and use the earlier tasks' functions in later ones.
  A function that is not in the `interface` section must come before the functions that use it.

## 1. Get the log level from a log line

- The level is between the `[` at the start of the line and the first `]`.
- Which routine finds where the first `]` is, and which takes part of a string?
- Remember that the first character is at position 1.

## 2. Get the message from a log line

- The message starts a fixed number of characters after the first `]`.
- `Copy` without its third argument gives the rest of the string.
- `Trim` would remove spaces that belong to the message.

## 3. Reformat a log line

- Use the functions from tasks 1 and 2, and join the pieces with `+`.
- There is a function to change the case of a string.

## 4. Convert to the short format

- There are only three levels, so you can test for each in turn, as in the [Conditionals concept][concept-conditionals].
- A number has to be converted to a string before it can be joined to one.

## 5. Convert back to the long format

- The number is always the first character, and the message starts after the colon that follows it.
- `Copy(shortLine, 1, 1)` gives the first character, as a string.
- You can convert the number with `StrToInt`, or keep it as a string and compare it with `'1'`, `'2'` and `'3'`.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[ref-fpwiki-string]: https://wiki.freepascal.org/String
