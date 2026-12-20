# Hints

## General

- A property's `read` part names a field or a function with no parameters, and its `write` part a field or a procedure with one parameter.
- Fields go in the `private` section, before the methods, as in the [Classes concept][concept-classes].
- By convention, the field behind a property `X` is called `FX`.

## 1. Set the precision

- The constructor stores the precision in a field, after calling `inherited Create`.
- `Precision` has no `write` part, so code outside the class cannot change it.

## 2. Set the weight

- Check the new value in the setter, before storing it.
- An exception is raised with `raise`, as in the [Exceptions concept][concept-exceptions].
  `EArgumentOutOfRangeException` comes from `SysUtils`, which the unit already uses.

## 3. Set the tare adjustment

- Every field starts at `0`, so a different starting value is set in the constructor.
- Ending the property's declaration with `default` does not set its starting value.

## 4. Display the weight

- `DisplayWeight` has no field of its own: its getter works out the value each time it is read.
- `Format` with `%f` and a precision, from the [String Formatting concept][concept-string-formatting], shows a real number with a fixed number of digits.
- The precision is not known in advance, so the format string must be built from it, for example with `IntToStr`, as in the [Strings concept][concept-strings].
- [`Format`][ref-rtl-format] can also take the precision from its list of values: a `*` where the precision's number would go uses the next value in the list.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-string-formatting]: https://exercism.org/tracks/free-pascal/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-rtl-format]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/format.html
