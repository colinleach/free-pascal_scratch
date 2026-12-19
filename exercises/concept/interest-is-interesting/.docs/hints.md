# Hints

## General

- The Reference Guide describes the [`for`][ref-guide-for] and [`while`][ref-guide-while] loops.
- Each function can call the functions you have already written.

## 1. Calculate the interest rate

- An `if` statement with `else if` parts, from the [Conditionals concept][concept-conditionals], can choose among the bands.
- Check the boundaries: a balance of exactly `1000` gets the rate of the higher band.

## 2. Calculate the interest

- `InterestRate` returns a percentage, so divide by 100.

## 3. Calculate the annual balance update

- Add the interest from task 2 to the balance.

## 4. Calculate the balance after some years

- The number of years is known before the loop starts, so a `for` loop fits.
- `balance` is a `const` parameter, so it cannot be changed: start `result` with its value, and update `result` each year.
- A `for` loop from `1` to `0` runs zero times.

## 5. Calculate the years before reaching the desired balance

- The number of years is not known in advance, so a `while` loop fits.
- You need a variable of your own for the balance as it grows, and `result` can count the years, starting from `0`.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[ref-guide-for]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu58.html
[ref-guide-while]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu61.html
