# Hints

## General

- Each function needs a base case, which returns a value directly, and a recursive case, which calls the function again with a smaller argument.
- The Free Pascal wiki has a short tutorial on [recursion][ref-fpwiki-recursion].

## 1. Factorial

- The base case is `0!`.
- For larger `n`, `n!` is `n` times the factorial of the number one smaller.

## 2. Double factorial

- `n!!` is `n` times the double factorial of the number two smaller.
- Stepping down by 2 reaches 0 from an even number, but 1 from an odd one: both need a base case.

## 3. Calculate π

- Write a recursive helper function, in the `implementation` section, that adds up the terms from `k` = 0 to a given `k`.
- Its base case is a `k` below 0, where there are no terms left to add.
- `/` divides two integers and gives a real, as in the [Numbers concept][concept-numbers].
- `PipersPi` itself only needs to double what the helper returns.

[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[ref-fpwiki-recursion]: https://wiki.freepascal.org/Recursion
