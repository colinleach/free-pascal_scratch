# Hints

## General

- The Reference Guide lists the [integer types][ref-guide-ordinal-types], with the range of each.
- `High` and `Low` give the highest and lowest values of a type, so there is no need to write out long numbers.
- `IntToStr`, from the [Strings concept][concept-strings], converts any integer to a string.

## 1. Print bank note denominations

- A product too big for an `Int64` wraps round without any error, and can even be positive, so its value cannot tell you whether it is too big.
- Check whether the product fits *before* multiplying, with a calculation that cannot itself overflow.
- `div` divides one integer by another, as in the [Numbers concept][concept-numbers]: how large can `base` be for a given `multiplier`?

## 2. Record amounts in the new ledger

- The check is the same as in task 1, for a different type.

## 3. Choose the smallest type

- An amount fits in a type when it is between the type's lowest and highest values.
- Try the types from the smallest up, with an `if ... else if` chain from the [Conditionals concept][concept-conditionals].
- Every amount fits in an `Int64`.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-ordinal-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu4.html
