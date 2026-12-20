# Hints

## General

- `Random` needs no `uses` clause, but `RandomRange` is in the `Math` unit.
- There is no need to call `Randomize`: the tests check the properties of many results, not exact values.

## 1. Generate a random planet

- Keep the classes in a string constant.
- `Random(n)` gives an integer from `0` to `n - 1`, but positions in a string start at 1.
- `Copy`, from the [Strings concept][concept-strings], takes one character of a string, as a string.

## 2. Generate a random starship registry number

- `RandomRange` does not include its second argument.
- `Format` or `IntToStr`, from the [String Formatting concept][concept-string-formatting], turns the number into a string.

## 3. Generate a random stardate

- `Random` with no argument gives a real from 0.0 up to, but not including, 1.0.
- Multiply it to stretch it over the range, then add the start of the range.

## 4. Generate a rounded stardate

- How many different values with one decimal place are there from 41000.0 to 42000.0, counting both ends?
- Pick one of them as a random integer, then divide it by 10.

## 5. Replay a stardate

- The generator gives the same sequence whenever it starts from the same seed.
- Set the seed, then reuse the function from task 4.

[concept-string-formatting]: https://exercism.org/tracks/free-pascal/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
