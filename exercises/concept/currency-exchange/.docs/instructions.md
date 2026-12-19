# Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler's math skills are not good.
He is worried about being scammed by currency exchanges during his trip, and he wants you to make a currency calculator for him.
Here are his specifications for the app.

## 1. Estimate value after exchange

Complete the `ExchangeMoney` function, which takes two `double` parameters:

1. `budget`: the amount of money you are planning to exchange.
2. `exchangeRate`: the amount of your own currency that equals one unit of the foreign currency.

It returns the value of the exchanged currency, as a `double`.

**Note:** if your currency is USD and you want to exchange USD for EUR with an exchange rate of `1.20`, then 1.20 USD buys 1 EUR.

```pascal
ExchangeMoney(127.5, 1.2)
// => 106.25
```

## 2. Calculate currency left after an exchange

Complete the `GetChange` function, which takes two `double` parameters:

1. `budget`: the amount of money before the exchange.
2. `exchangingValue`: the amount of money that is *taken* from the budget to be exchanged.

It returns the amount of money that *is left* from the budget, as a `double`.

```pascal
GetChange(127.5, 120.0)
// => 7.5
```

## 3. Calculate value of bills

Complete the `GetValueOfBills` function, which takes two `integer` parameters:

1. `denomination`: the value of a single bill.
2. `numberOfBills`: the total number of bills.

This exchange booth deals only in cash of certain denominations.
The function returns the total value of the bills, as an `integer`.

```pascal
GetValueOfBills(5, 128)
// => 640
```

## 4. Calculate number of bills

Complete the `GetNumberOfBills` function, which takes two parameters:

1. `amount`: a `double`, the amount of money.
2. `denomination`: an `integer`, the value of a single bill.

It returns, as an `integer`, the number of bills of that denomination that you can receive for the amount.
In other words: how many *whole* bills fit into the amount?
You can receive only whole bills, not fractions of bills, so round *down*.

```pascal
GetNumberOfBills(127.5, 5)
// => 25
```

## 5. Calculate leftover after exchanging into bills

Complete the `GetLeftoverOfBills` function, which takes two parameters:

1. `amount`: a `double`, the amount of money.
2. `denomination`: an `integer`, the value of a single bill.

It returns, as a `double`, the amount left over: the part of the amount that cannot be given back in bills of that denomination.
The booth gets to keep this leftover, so it is important to know exactly how much it is.

```pascal
GetLeftoverOfBills(127.5, 20)
// => 7.5
```

## 6. Calculate value after exchange

Complete the `ExchangeableValue` function, which takes four parameters:

1. `budget`: a `double`, the amount of your money you are planning to exchange.
2. `exchangeRate`: a `double`, the amount of your own currency that equals one unit of the foreign currency.
3. `spread`: an `integer`, the percentage that is taken as an exchange fee.
4. `denomination`: an `integer`, the value of a single bill.

The spread is a percentage, so it needs to be divided by 100.
If 1.00 EUR costs 1.20 USD and the spread is `10`, then 1.00 EUR actually costs 1.32 USD, because 10% of 1.20 is 0.12, and this fee is added to the exchange rate.

The function returns, as an `integer`, the largest value of the foreign currency that you can receive in bills of the denomination, after adding the spread to the exchange rate.

```pascal
ExchangeableValue(127.25, 1.20, 10, 20)
// => 80

ExchangeableValue(127.25, 1.20, 10, 5)
// => 95
```
