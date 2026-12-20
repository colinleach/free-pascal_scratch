# Instructions

The country of Hyperia has its problems.
In particular, inflation is out of control.
You have been flown in to take up a contract at the central bank.

## 1. Print bank note denominations

To simplify administration, the central bank has split each denomination into two parts: a *base*, which changes rarely, and a *multiplier*, which is the same for every denomination, and can change yearly, weekly or even daily.
The denomination printed on a bank note is the base times the multiplier.

When the system was introduced, the smallest bank note was already worth 10,000,000:

| Base    | Multiplier | Denomination |
| ------- | ---------- | ------------ |
| 10,000  | 1,000      | 10,000,000   |
| 50,000  | 1,000      | 50,000,000   |
| 100,000 | 1,000      | 100,000,000  |

Things have got much worse since then.

Complete the `DisplayDenomination` function, which takes the `base` and the `multiplier`, both `Int64` and both at least 1.
It returns their product as a string, written with no separators.
If the product is too big for an `Int64`, it returns `'*** Too Big ***'` instead.

```pascal
DisplayDenomination(10000, 1000)
// => '10000000'
DisplayDenomination(4611686018427387903, 10000)
// => '*** Too Big ***'
```

## 2. Record amounts in the new ledger

The bank has bought a new ledger system, which stores amounts as `QWord`.
No amount of money is negative, so the new system can record amounts up to twice as large.

Complete the `DisplayLedgerAmount` function, which takes the `base` and the `multiplier`, both `QWord` and both at least 1.
It returns their product as a string, written with no separators.
If the product is too big for a `QWord`, it returns `'*** Too Big ***'` instead.

```pascal
DisplayLedgerAmount(4611686018427387904, 2)
// => '9223372036854775808'
DisplayLedgerAmount(9223372036854775808, 2)
// => '*** Too Big ***'
```

## 3. Choose the smallest type

The bank's archive keeps old balances, which can be negative for debts, in as little space as possible.
Each balance is stored in the smallest of the signed types `ShortInt`, `SmallInt`, `LongInt` and `Int64` that can hold it.

Complete the `SmallestType` function, which takes a balance, `amount`, an `Int64`.
It returns the name of the smallest of those four types that holds `amount`, as a string.

```pascal
SmallestType(100)    // => 'ShortInt'
SmallestType(-200)   // => 'SmallInt'
SmallestType(40000)  // => 'LongInt'
```
