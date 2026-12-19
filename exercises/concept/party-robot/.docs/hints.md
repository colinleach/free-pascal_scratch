# Hints

## General

- `Format`, from the `SysUtils` unit, fills the placeholders of a template, such as `%s` and `%d`, with values given in square brackets.
- The `SysUtils` unit needs a `uses SysUtils;` line, as in the [Strings concept][concept-strings]; the unit already has one.
- The RTL reference describes [`Format`][ref-rtl-format] and every placeholder it accepts.

## 1. Welcome a new guest to the party

- `%s` is the placeholder for a string.
- Joining strings with `+` works too, but `Format` gets more useful in the next tasks.

## 2. Welcome a new guest whose birthday is today

- `%d` is the placeholder for an integer.

## 3. Give directions

- A function can call another one, such as `Welcome` from task 1.
- The precision, written after a dot in a placeholder, sets the number of digits after the decimal point for `%f`.
- For `%d`, the precision sets the smallest number of digits, with zeros at the front.
  The width, without a dot, pads with spaces, even with a `0` before it.

## 4. Write a line of the seating plan

- `StringOfChar` repeats a character a number of times.
- `Length`, from the [Strings concept][concept-strings], gives the number of characters in a string.
- Work out how many dots are needed from the 20 characters of the line, the length of the name and the 3 digits of the table number.

[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-rtl-format]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/format.html
