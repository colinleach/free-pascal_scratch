# Hints

## General

- Each operator's body works like a function's: it reads the fields of its operands, and sets `result`.
- A dot picks out a field of a record, as in the [Records concept][concept-records], and an operator that returns a record sets each field of `result`.
- The Reference Guide describes [operator overloading][ref-guide-operator-overloading].

## 1. Test currency amounts for equality

- Two amounts are equal only if both of their fields are equal.

## 2. Compare currency amounts

- Check the currencies as well as the cents: with different currencies, the answer is always `false`.

## 3. Add and subtract currency amounts

- The result is a new record: set both its cents and its currency.

## 4. Multiply currency amounts

- `Round`, from the [Numbers concept][concept-numbers], turns a real number into the nearest whole number.
- One of the two operators can use the other, with the operands the other way round.

## 5. Convert a currency amount to a number

- There are 100 cents in a dollar, and `/` always gives a real number.

## 6. Check if a price is affordable

- An operator is declared like a function, with `operator` and its symbol instead of `function` and a name.
- The compiler does not work out `<=` from `<` and `=`, but your `<=` can use your other operators.
- Check what `not (a > b)` gives for amounts in different currencies.
- An operator must be declared before the code that uses it.

[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[ref-guide-operator-overloading]: https://www.freepascal.org/docs-html/3.2.2/ref/refch15.html
