# Instructions

You have been tempted back to Hyperia, the country with the high inflation, by an eye-watering daily rate.

The Central Bank is about to introduce the US Dollar as a second currency, alongside the Hyperian Dollar, so every accounting system has to handle amounts in more than one currency.
You have been asked to write the operators for currency amounts.

The unit already declares the types:

```pascal
type
  TCurrency = (curHD, curUSD);

  TCurrencyAmount = record
    cents : integer;
    currency : TCurrency;
  end;
```

- `cents` is the amount in cents, so `5550` is 55.50.
- `currency` is `curHD` for Hyperian Dollars, or `curUSD` for US Dollars.

For tasks 1 to 5, the unit also declares every operator, and your job is to write the body of each one.
In task 6, you will write an operator from scratch.

The examples below build amounts with `Amount(cents, currency)`, a helper in the tests, which your unit does not have.

## 1. Test currency amounts for equality

Complete the `=` operator.
It takes two `TCurrencyAmount` operands, and returns `true` if they have the same cents and the same currency, and `false` otherwise.

The unit does not declare `<>`: once `=` works, the compiler uses it for `<>` as well.

```pascal
Amount(5500, curHD) = Amount(5500, curHD)
// => true
Amount(5500, curHD) = Amount(5500, curUSD)
// => false
Amount(5500, curHD) <> Amount(5000, curHD)
// => true
```

## 2. Compare currency amounts

Complete the `<` and `>` operators.
Each takes two `TCurrencyAmount` operands, and returns a `boolean`:

- `<` returns `true` if the first amount is less than the second;
- `>` returns `true` if the first amount is greater than the second.

Amounts in different currencies cannot be compared, so both operators return `false` for them.

```pascal
Amount(5500, curHD) > Amount(5000, curHD)
// => true
Amount(5500, curHD) < Amount(5000, curHD)
// => false
Amount(5500, curUSD) > Amount(5000, curHD)
// => false
```

## 3. Add and subtract currency amounts

Complete the `+` and `-` operators.
Each takes two `TCurrencyAmount` operands, and returns a new `TCurrencyAmount`:

- `+` returns the sum of the two amounts;
- `-` returns the first amount minus the second.

Both amounts always have the same currency, and the result has it too.

```pascal
Amount(5500, curHD) + Amount(10000, curHD)
// => an amount of 15500 cents, in curHD
Amount(10000, curHD) - Amount(5500, curHD)
// => an amount of 4500 cents, in curHD
```

## 4. Multiply currency amounts

Inflation means that prices are often multiplied by a factor, a `double`.
Complete the two `*` operators, one for each order of the operands:

- `amount * factor`, which takes a `TCurrencyAmount` and then a `double`;
- `factor * amount`, which takes a `double` and then a `TCurrencyAmount`.

Each returns a new `TCurrencyAmount`: the amount multiplied by the factor, in the same currency.
Its cents are rounded to the nearest whole number with `Round`, which rounds a half to the even number on either side.

```pascal
Amount(1000, curHD) * 2.0
// => an amount of 2000 cents, in curHD
0.5 * Amount(1003, curHD)
// => an amount of 502 cents, in curHD
```

## 5. Convert a currency amount to a number

Reports need amounts as plain numbers, in whole dollars rather than cents.
Complete the `:=` operator, so that assigning a `TCurrencyAmount` to a `double` variable gives its value in dollars.

```pascal
dollars := Amount(5550, curHD); // dollars is a double
dollars
// => 55.5
```

## 6. Check if a price is affordable

A customer can afford a price if it is at most their budget.

There is no operator for "at most" yet, so write one yourself: `<=`, which the unit does not declare.
Declare it in the unit's `implementation`, before the `CanAfford` function, since only `CanAfford` uses it.
`a <= b` is `true` if the first amount is less than the second, or equal to it.
As in task 2, it is `false` for amounts in different currencies.

Then complete the `CanAfford` function, using your operator.
It takes two `TCurrencyAmount` parameters, `budget` and `price`, and returns `true` if the price is at most the budget, and `false` otherwise.

```pascal
CanAfford(Amount(10000, curHD), Amount(5500, curHD))
// => true
CanAfford(Amount(5500, curHD), Amount(5501, curHD))
// => false
CanAfford(Amount(10000, curUSD), Amount(5500, curHD))
// => false
```

The tests call only `CanAfford`, so they cannot check that it uses your operator.
