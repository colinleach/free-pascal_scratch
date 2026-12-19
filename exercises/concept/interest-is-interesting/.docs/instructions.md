# Instructions

In this exercise you will work with savings accounts.
Each year, the balance of a savings account is updated with interest.
The interest rate that your bank gives you depends on the balance, the amount of money in your account:

- 3.213% for a negative balance, which makes the balance more negative;
- 0.5% for a balance of `0` or more, and less than `1000` dollars;
- 1.621% for a balance of `1000` or more, and less than `5000` dollars;
- 2.475% for a balance of `5000` dollars or more.

## 1. Calculate the interest rate

Complete the `InterestRate` function, which takes one `double` parameter, `balance`.
It returns the interest rate for that balance, as a percentage, in a `double`.

```pascal
InterestRate(200.75)
// => 0.5
```

## 2. Calculate the interest

Complete the `Interest` function, which takes one `double` parameter, `balance`.
It returns the interest for one year on that balance, at the rate from task 1, as a `double`.

```pascal
Interest(200.75)
// => 1.00375
```

## 3. Calculate the annual balance update

Complete the `AnnualBalanceUpdate` function, which takes one `double` parameter, `balance`.
It returns the balance after one year, with the interest added, as a `double`.

```pascal
AnnualBalanceUpdate(200.75)
// => 201.75375
```

## 4. Calculate the balance after some years

Complete the `BalanceAfterYears` function, which takes two parameters:

1. `balance`: the balance at the start, as a `double`;
2. `years`: the number of years, as an `integer` of `0` or more.

It returns the balance after that many years, as a `double`.
The interest is *compound*: each year's interest is added to the balance, so the next year's interest is worked out on the new balance, at the rate for the new balance.

```pascal
BalanceAfterYears(200.75, 3)
// => 203.77633134375
```

## 5. Calculate the years before reaching the desired balance

Complete the `YearsBeforeDesiredBalance` function, which takes two `double` parameters:

1. `balance`: the balance at the start, which is greater than `0`;
2. `targetBalance`: the balance you want to reach.

It returns the smallest number of whole years after which the balance is at least `targetBalance`, as an `integer`.
If the balance is already at least `targetBalance`, it returns `0`.

```pascal
YearsBeforeDesiredBalance(200.75, 214.88)
// => 14
```
