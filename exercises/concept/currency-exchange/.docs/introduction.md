# Introduction

## Numbers

Pascal has separate types for whole numbers and for numbers with a fractional part.

### Integers

`integer` is the type of whole numbers, such as `42` and `-7`, which you met in the [Basics concept][concept-basics].
On this track it has 32 bits, so it holds values from -2147483648 to 2147483647.
`Int64` holds much larger whole numbers, up to 9223372036854775807.

### Real numbers

`double` is the type of numbers with a fractional part, such as `2.5`, `-0.75` and `1.5e3` (which is 1500).
They are called *real* numbers.
They are stored in binary, so most of them are only close approximations.
A result can differ from the exact answer in its last digits.

A real literal needs a digit before the decimal point: write `0.5`, not `.5`.

### Arithmetic

`+`, `-` and `*` work on both integers and reals.
If either operand is a real, so is the result:

```pascal
2 * 3     // => 6
2 * 3.5   // => 7.0
10 - 0.25 // => 9.75
```

### Division

Pascal has three division operators.

`/` always gives a real, even when both operands are integers:

```pascal
7 / 2 // => 3.5
6 / 3 // => 2.0
```

`div` and `mod` work only on integers.
`div` gives the whole-number quotient, dropping any fractional part, and `mod` gives the remainder:

```pascal
7 div 2 // => 3
7 mod 2 // => 1
```

Dividing an integer by zero, with `div` or `mod`, raises an error.

### Converting between integers and reals

An integer converts to a real by itself, wherever a real is needed:

```pascal
var
  amount : double;
```

```pascal
amount := 5; // amount is now 5.0
```

A real never converts to an integer by itself: assigning one to an `integer` variable is a compile error.
Instead, choose how to drop the fractional part:

- `Trunc` drops it, rounding towards zero.
- `Round` rounds to the nearest whole number.
  A value exactly halfway between two whole numbers goes to the even one.

```pascal
Trunc(2.7)  // => 2
Trunc(-2.7) // => -2
Round(2.7)  // => 3
Round(2.5)  // => 2
Round(3.5)  // => 4
```

Both give an `Int64`.
If the result is too big for the variable you assign it to, such as an `integer`, the program stops with an error.

[concept-basics]: https://exercism.org/tracks/free-pascal/concepts/basics
