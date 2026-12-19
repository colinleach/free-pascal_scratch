# About

Pascal keeps whole numbers and real numbers apart.
They have different types and different division operators, and a real never turns into an integer unless you say how.

## Integer types

[`integer`][ref-guide-integer-types] is the usual type for whole numbers.
In the ObjFPC mode that this track uses, it has 32 bits, so it holds values from -2147483648 to 2147483647.

`Int64` has 64 bits, and holds values from -9223372036854775808 to 9223372036854775807.
Use it when a value might not fit in an `integer`.

Free Pascal has several other integer types, larger, smaller, and without negative values; the [Integer Types concept][concept-integer-types] covers them.

### Integer literals

Integer literals are written in decimal, as in `1500` and `-7`.
A literal can also be written in hexadecimal, after `$`, or in binary, after `%`:

```pascal
$FF  // => 255
%101 // => 5
```

## Real types

[`double`][ref-guide-real-types] is the usual type for real numbers: numbers with a fractional part.
It is a 64-bit [IEEE 754 floating-point number][wiki-ieee754], with about 15 to 17 significant digits.
It is the same as `double` in C and Java, `float` in Python, and every number in JavaScript.

`real` is another name for `double` on the 64-bit Linux that this track's tests run on, but on some other platforms it is a different type, so prefer `double`.
`single` has 32 bits, and about 7 significant digits, but is rarely worth the loss of precision.

### Real literals

A real literal has a decimal point, an exponent after `e`, or both:

```pascal
2.5
-0.75
1.5e3   // => 1500.0
2.5e-2  // => 0.025
```

A digit is needed before the decimal point: `.5` is a compile error, so write `0.5`.

### Precision

Real numbers are stored in binary, so most decimal fractions, such as `0.1`, can only be approximated:

```pascal
var
  a, b : double;
```

```pascal
a := 0.1;
b := 0.2;
a + b // => 0.30000000000000004
```

Results can therefore differ from the exact answer in their last digits.
This is why the tests on this track compare real results with a small tolerance, rather than exactly.

## Arithmetic operators

| Operator | Operands          | Result                         | Example    | Value |
| -------- | ----------------- | ------------------------------ | ---------- | ----- |
| `+`      | integers or reals | real if either operand is real | `2 + 0.5`  | `2.5` |
| `-`      | integers or reals | real if either operand is real | `5 - 7`    | `-2`  |
| `*`      | integers or reals | real if either operand is real | `2 * 3`    | `6`   |
| `/`      | integers or reals | always real                    | `7 / 2`    | `3.5` |
| `div`    | integers only     | integer                        | `7 div 2`  | `3`   |
| `mod`    | integers only     | integer                        | `7 mod 2`  | `1`   |

`*`, `/`, `div` and `mod` come before `+` and `-`, and operators of the same [precedence][ref-guide-expressions] are applied from left to right:

```pascal
10 - 2 * 3   // => 4
(10 - 2) * 3 // => 24
```

A minus sign in front of a value, as in `-x`, negates it.
There is no built-in operator for powers.
The [`Math`][ref-rtl-math] unit adds `**`, as in `2 ** 10`, and the function `Power`; for a square, `Sqr` (below) needs no unit.

## Division

`/` always gives a real, even when both operands are integers, and even when the division is exact:

```pascal
7 / 2 // => 3.5
6 / 3 // => 2.0
```

`div` divides two integers and drops any fractional part, *truncating* towards zero.
`mod` gives the remainder, which has the same sign as the number divided:

```pascal
7 div 2  // => 3
-7 div 2 // => -3
-7 mod 2 // => -1
7 mod -2 // => 1
```

For any integers `a` and `b`, `(a div b) * b + (a mod b)` equals `a`.

C and Java truncate in the same way, with `/` on integers and `%`.
Python does not: its `//` rounds down, so `-7 // 2` is `-4`, and its `%` takes the sign of the divisor, so `-7 % 2` is `1`.

`div` and `mod` do not work on reals at all: `7.5 mod 2` is a compile error.
To find the remainder of a real division, use `Trunc` (below), or `FMod` from the [`Math`][ref-rtl-math] unit.

### Division by zero

Dividing an integer by zero, with `div` or `mod`, raises an error, `EDivByZero`.
Dividing by zero with `/` raises a different error, `EZeroDivide`.
In C, Java and JavaScript, dividing a floating-point number by zero gives infinity instead.
On this track, either error fails the test that caused it.

## Converting between integers and reals

An integer converts to a real by itself, wherever a real is expected:

```pascal
var
  amount : double;
```

```pascal
amount := 5;       // amount is now 5.0
amount := 5 + 0.5; // the 5 is converted, and amount is 5.5
```

A real never converts to an integer by itself.
Assigning one to an `integer` variable is a compile error:

```text
Error: Incompatible types: got "Double" expected "LongInt"
```

(`LongInt` is another name for the 32-bit integer type.)

Choose how to drop the fractional part with one of these functions, from the [`System`][ref-rtl-system] unit, which every program uses without a `uses` line:

| Function | Rounds                                   | `2.5` | `2.7` | `-2.7` |
| -------- | ---------------------------------------- | ----- | ----- | ------ |
| `Trunc`  | towards zero                             | `2`   | `2`   | `-2`   |
| `Round`  | to the nearest, with halves to even      | `2`   | `3`   | `-3`   |

[`Round`][ref-rtl-round] sends a value exactly halfway between two whole numbers to the even one: `Round(2.5)` is `2`, but `Round(3.5)` is `4`.
This is *banker's rounding*, which avoids always rounding halves up.
Python's `round` does the same, but Java's `Math.round` and JavaScript's `Math.round` round halves up.

`Trunc` and `Round` return an `Int64`, which can be assigned to an `integer` variable.
If the value does not fit, as with `Trunc(3e9)`, the assignment raises `ERangeError` (see below).

`Floor` and `Ceil`, which round down and up, are in the `Math` unit.

## Other useful functions

These are in the `System` unit too:

| Function | Result                          | Example      | Value  |
| -------- | ------------------------------- | ------------ | ------ |
| `Abs`    | the value without its sign      | `Abs(-3)`    | `3`    |
| `Sqr`    | the value multiplied by itself  | `Sqr(1.5)`   | `2.25` |
| `Sqrt`   | the square root, always a real  | `Sqrt(16)`   | `4.0`  |

`Abs` and `Sqr` return an integer for an integer, and a real for a real.

The [`Math`][ref-rtl-math] unit has many more, such as `Power`, `Floor`, `Ceil`, `Min` and `Max`.
A unit's functions are made available with a `uses` line, as the [Basics concept][concept-basics] describes.

## Values that do not fit

On this track, the compiler adds *range checks*.
Storing a result that does not fit in an `integer` variable raises an error, `ERangeError`, rather than giving a wrong answer:

```pascal
var
  count : integer;
```

```pascal
count := 2147483647;
count := count + 1; // raises ERangeError
```

Arithmetic in `Int64` is not checked in this way: a result too big for an `Int64` *wraps round*.
Adding 1 to an `Int64` variable that holds 9223372036854775807 gives -9223372036854775808.

## Printing numbers

`writeln` prints a `double` in scientific notation, such as `3.5000000000000000E+000`, unless you give it a width and a number of decimal places:

```pascal
writeln(3.5:0:2); // prints 3.50
```

The tests on this track never ask you to print anything, but printing can help while you work.

[concept-basics]: https://exercism.org/tracks/free-pascal/concepts/basics
[concept-integer-types]: https://exercism.org/tracks/free-pascal/concepts/integer-types
[ref-guide-expressions]: https://www.freepascal.org/docs-html/3.2.2/ref/refch12.html
[ref-guide-integer-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu4.html
[ref-guide-real-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu5.html
[ref-rtl-math]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/index.html
[ref-rtl-round]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/round.html
[ref-rtl-system]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/index.html
[wiki-ieee754]: https://en.wikipedia.org/wiki/IEEE_754
