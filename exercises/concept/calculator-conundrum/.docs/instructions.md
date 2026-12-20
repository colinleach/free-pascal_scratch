# Instructions

In this exercise you will build error handling for a simple integer calculator.

The calculator returns a string showing the calculation, such as `'16 + 51 = 67'`, when given the numbers `16` and `51` and the operation `'+'`.

```pascal
Calculate(16, 51, '+') // => '16 + 51 = 67'
Calculate(32, 6, '*')  // => '32 * 6 = 192'
Calculate(512, 4, '/') // => '512 / 4 = 128'
```

## 1. Implement the calculator operations

Complete the `Calculate` function, which takes two `integer` values, `operand1` and `operand2`, and a `string`, `operation`, and returns a `string`.
It needs these three operations:

- `'+'`, addition;
- `'*'`, multiplication;
- `'/'`, division, with the remainder dropped, as `div` does.

```pascal
Calculate(7, 2, '/') // => '7 / 2 = 3'
```

## 2. Handle illegal operations

The calculator cannot do any other operation, so `Calculate` raises an exception for every other value of `operation`:

- for an empty `operation`, an `EArgumentException` with the message `Operation cannot be empty`;
- for any other operation, an `EArgumentOutOfRangeException` with the message `Operation '<operation>' does not exist`, such as `Operation '-' does not exist`.

```pascal
Calculate(8, 2, '')
// raises EArgumentException: Operation cannot be empty
Calculate(100, 10, '-')
// raises EArgumentOutOfRangeException: Operation '-' does not exist
```

## 3. Handle errors when dividing by zero

When asked to divide by `0`, the calculator returns the string `'Division by zero is not allowed.'`.
Do this by handling the `EDivByZero` exception that `div` raises, rather than by checking the numbers first.

`Calculate` should handle no other exception: an illegal operation still raises the exceptions from task 2, even when `operand2` is `0`.

```pascal
Calculate(512, 0, '/') // => 'Division by zero is not allowed.'
Calculate(512, 0, '-')
// raises EArgumentOutOfRangeException: Operation '-' does not exist
```
