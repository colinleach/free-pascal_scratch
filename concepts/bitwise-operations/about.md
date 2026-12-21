# About

An integer is stored as a row of *bits*, binary digits that are each `0` or `1`.
An `integer` has 32 of them, a `Byte` 8 and an `Int64` 64, as the [Integer Types concept][concept-integer-types] describes.
[Bitwise operations][ref-guide-logical-operators] work on these bits directly.
They are used for compact sets of flags, for file formats and network protocols, for hardware, and for fast arithmetic on powers of 2.

## Binary, hexadecimal and octal literals

Free Pascal writes [integer literals][ref-guide-numbers] in four bases:

| Prefix | Base        | Example | Value |
| ------ | ----------- | ------- | ----: |
|        | decimal     | `255`   |   255 |
| `$`    | hexadecimal | `$FF`   |   255 |
| `%`    | binary      | `%1010` |    10 |
| `&`    | octal       | `&17`   |    15 |

Each hexadecimal digit stands for exactly 4 bits, so `$FF` is 8 bits of `1`, and `$F0` is `%11110000`.
Hexadecimal is the usual way to write a mask of many bits.

The bits are counted from the right, starting at position 0, the *least significant* bit.
In an `integer`, bit 31, the leftmost, is the *sign bit*: it is `1` for a negative number.

To show a value's bits, `BinStr(value, digits)` and `IntToHex(value, digits)` from `SysUtils` write it as a string, from the [Strings concept][concept-strings]:

```pascal
BinStr(5, 8)      // => '00000101'
IntToHex(255, 4)  // => '00FF'
```

## `and`, `or`, `xor` and `not`

The operators `and`, `or`, `xor` and `not`, from the [Booleans concept][concept-booleans], also work on integers, bit by bit:

| `a` | `b` | `a and b` | `a or b` | `a xor b` | `not a` |
| --- | --- | --------- | -------- | --------- | ------- |
| 0   | 0   | 0         | 0        | 0         | 1       |
| 0   | 1   | 0         | 1        | 1         | 1       |
| 1   | 0   | 0         | 1        | 1         | 0       |
| 1   | 1   | 1         | 1        | 0         | 0       |

```pascal
%0110 and %0101 // => %0100
%0110 or %0101  // => %0111
%0110 xor %0101 // => %0011
not %0101       // => -6
```

`not` flips every bit of its operand's type: all 32 bits for an `integer`, so the sign bit too, and `not 5` is -6.
For a `Byte` variable holding 5, `not` flips 8 bits, and gives 250.

Free Pascal decides from the operands' types whether `and`, `or`, `xor` and `not` are logical or bitwise: on `boolean` values they are logical, and on integers bitwise.
Unlike C, Java and JavaScript, which have separate operators such as `&&` and `&`, Pascal uses the same words for both.

## Masks

A *mask* is a value whose `1` bits pick out the positions to work on.

| To                    | Write                  |
| --------------------- | ---------------------- |
| set the mask's bits   | `value or mask`        |
| flip the mask's bits  | `value xor mask`       |
| clear the mask's bits | `value and not mask`   |
| keep only those bits  | `value and mask`       |
| test bit `n`          | `value and (1 shl n) <> 0` |

`xor` with the same mask twice gives back the original value, which simple ciphers use.

## Shifts: `shl` and `shr`

`shl` shifts the bits to the left, and `shr` to the right.
Bits shifted off the end are lost, and `0` bits come in at the other end:

```pascal
%0011 shl 2 // => %1100, which is 12
%1101 shr 2 // => %0011, which is 3
1 shl 4     // => 16
```

Shifting left by `n` multiplies by 2 to the power `n`, as long as no `1` bits are lost, and shifting a non-negative number right by `n` divides by it, rounding down.
`1 shl n` is a mask with only bit `n` set.

### Negative numbers

`shr` always brings in `0` bits from the left, even for a negative number: it is a *logical* shift.
All 32 bits of an `integer` holding -1 are `1`, so shifting it right by 28 gives 15.
The literal expression `-1 shr 28` is different: the compiler works out constant expressions in 64 bits, and gets 68719476735.

```pascal
var
  value : integer;

value := -8;
value shr 1        // => 2147483644: a 0 bit comes into the sign bit
SarLongint(value, 1) // => -4
value div 2        // => -4
```

`SarLongint`, and `SarInt64` for `Int64`, are *arithmetic* shifts, which copy the sign bit in from the left, so that the result keeps the sign.
Java's and JavaScript's `>>` is arithmetic too, and their `>>>` is logical, like Pascal's `shr`.

### Shifts and the track's range checks

A shift of an `integer` is worked out in 32 bits, so `value shl 1` with bit 31 set loses it, without any error.
But a shift written with constants is worked out by the compiler in 64 bits: `1 shl 31` is 2147483648, and storing it in an `integer` is the compile error `range check error while evaluating constants`.
Use `Low(integer)`, or a variable shift amount, for a mask of the sign bit.

A shift of an `integer` by 32 or more uses only the lowest 5 bits of the amount on most computers, so `1 shl 32` is 1.
Do not rely on this: keep shift amounts from 0 to 31 for an `integer`, and from 0 to 63 for an `Int64`.

## Precedence

On integers, the bitwise operators have the same precedence as on booleans:

| Precedence | Operators                              |
| ---------- | -------------------------------------- |
| highest    | `not`                                  |
|            | `*`, `/`, `div`, `mod`, `and`, `shl`, `shr` |
|            | `+`, `-`, `or`, `xor`                  |
| lowest     | `=`, `<>`, `<`, `>`, `<=`, `>=`, `in`  |

So a comparison of a bitwise result needs no parentheses, but operators of the same level work from left to right, which can surprise:

```pascal
12 and 4 <> 0       // => true: the same as (12 and 4) <> 0
12 and 1 shl 2      // => 0: the same as (12 and 1) shl 2
12 and (1 shl 2)    // => 4
1 + 2 shl 1         // => 5: shl binds more tightly than +
```

Parentheses make the order clear to a reader, even where they are not needed.

## Counting bits

`PopCnt` counts the `1` bits of a `Byte`, `Word`, `Cardinal` or `QWord`:

```pascal
PopCnt(Cardinal(%1011)) // => 3
```

Without it, a loop can test each bit in turn, or clear the lowest `1` bit with `value and (value - 1)` until the value is 0.

[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[concept-integer-types]: https://exercism.org/tracks/free-pascal/concepts/integer-types
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-logical-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu45.html
[ref-guide-numbers]: https://www.freepascal.org/docs-html/3.2.2/ref/refse6.html
