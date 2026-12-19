# Hints

## General

- The arithmetic operators are `+`, `-`, `*` and `/`, which work on both integers and reals, and `div` and `mod`, which work only on integers.
- `/` always gives a real, even when both its operands are integers.
- The tests compare real results within a small tolerance, so a tiny rounding error, such as `0.09999999999999964` instead of `0.1`, still passes.

## 1. Estimate value after exchange

- The note in the instructions says how much of your currency buys one unit of the foreign currency.
  How many of those units does your whole budget buy?

## 2. Calculate currency left after an exchange

- The money exchanged is no longer in the budget.

## 3. Calculate value of bills

- Every bill has the same value.

## 4. Calculate number of bills

- A real cannot be used with `div`, so it must be turned into an integer first.
- [`Trunc`][ref-rtl-trunc] and [`Round`][ref-rtl-round] both turn a real into an integer, but only one of them always rounds a positive number *down*.

## 5. Calculate leftover after exchanging into bills

- `mod` does not work on reals, but the functions from the earlier tasks tell you how much of the amount *can* be given in bills.

## 6. Calculate value after exchange

- First work out the actual exchange rate, including the spread.
- Dividing the spread by 100 with `/` gives a real, which is what you want here.
- You can then reuse the functions from the earlier tasks.

[ref-rtl-round]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/round.html
[ref-rtl-trunc]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/trunc.html
