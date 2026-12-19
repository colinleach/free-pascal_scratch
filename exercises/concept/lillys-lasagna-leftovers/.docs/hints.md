# Hints

## General

- The default values are already declared in the `interface`: inside each routine, every parameter has a value, whether the caller gave it or not.
- Keep each routine's heading as it is: the `implementation` may repeat the defaults or leave them out, but a different default is a compile error.
- The Reference Guide describes default values under [value parameters][ref-guide-value-parameters].

## 1. Allow changing the preparation time

- Multiply the number of layers by the minutes per layer.

## 2. Allow changing the time in the oven

- Compare `cookingStyle` with each style in turn, with `if` and `else if`, as in the [Conditionals concept][concept-conditionals].
- The `else` part can handle `'normal'`, which is also the default.

## 3. Split the leftovers

- Subtract both numbers of containers from the weight.

## 4. Share the leftovers

- `div` and `mod`, from the [Numbers concept][concept-numbers], give the quotient and the remainder of a division.
- Set both `out` parameters, as in the [Procedures concept][concept-procedures].

## 5. Work out the total cooking time

- A call can leave out the arguments that have defaults, from the end of the list.
- A function whose parameters all have defaults can be called with no arguments, with or without empty parentheses.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-value-parameters]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu64.html
