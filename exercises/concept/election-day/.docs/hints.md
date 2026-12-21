# Hints

## General

- `^` after a pointer reaches the value it points to, and `@` before a variable gives a pointer to it.
- The Free Pascal wiki has a page on [pointers][ref-fpwiki-pointer].

## 1. Create a vote counter

- [`New`][ref-rtl-new] creates a new value and sets a pointer to it.
- A function's `result` is a pointer variable like any other, so it can be given to `New`.

## 2. Get the number of votes from a counter

- Compare the counter with `nil` before reaching the value it points to.

## 3. Increment the votes of a counter

- Assign to the value the counter points to, not to the counter itself.

## 4. Create an election result

- `New` works for a pointer to a record, just as for a pointer to an `integer`.
- `^` comes before the `.` of a field.

## 5. Announce the results

- `IntToStr` turns the votes into a string, as in the [Strings concept][concept-strings].
- `+` joins strings.

## 6. Swap the counters

- This time, change the pointers, not the values they point to.
- The parameters are `var` parameters, as in the [Procedures concept][concept-procedures], so changing them changes the caller's variables.
- A swap needs a third variable to hold one of the two for a moment.

## 7. Release a counter

- [`Dispose`][ref-rtl-dispose] frees a value made with `New`.
- `Dispose` does nothing when given `nil` for a pointer to a simple type, but a record that holds a `string` is different: check `p <> nil` first.

[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-fpwiki-pointer]: https://wiki.freepascal.org/Pointer
[ref-rtl-dispose]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/dispose.html
[ref-rtl-new]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/new.html
