# Introduction

## Integer Types

The [Numbers concept][concept-numbers] introduced `integer`, which has 32 bits on this track, and `Int64`, which has 64.
Free Pascal has several more integer types, of different sizes, some of which hold no negative numbers.

### The integer types

| Type       | Bytes | Lowest value         | Highest value        |
| ---------- | ----: | -------------------: | -------------------: |
| `ShortInt` |     1 |                 -128 |                  127 |
| `Byte`     |     1 |                    0 |                  255 |
| `SmallInt` |     2 |               -32768 |                32767 |
| `Word`     |     2 |                    0 |                65535 |
| `LongInt`  |     4 |          -2147483648 |           2147483647 |
| `Cardinal` |     4 |                    0 |           4294967295 |
| `Int64`    |     8 | -9223372036854775808 |  9223372036854775807 |
| `QWord`    |     8 |                    0 | 18446744073709551615 |

The types that hold no negative numbers, `Byte`, `Word`, `Cardinal` and `QWord`, are *unsigned*; the others are *signed*.
On this track, `integer` is another name for `LongInt`.

### `Low`, `High` and `SizeOf`

`Low` and `High` give the lowest and highest values of a type, and `SizeOf` its size in bytes:

```pascal
Low(ShortInt)  // => -128
High(ShortInt) // => 127
High(QWord)    // => 18446744073709551615
SizeOf(Word)   // => 2
```

They also work on a variable, giving the values for the variable's type.
Using them, rather than writing the numbers out, makes code clearer and avoids typing mistakes.

### Converting between integer types

A value of one integer type can be assigned to a variable of another.
When the value does not fit, the track's range checks raise `ERangeError`, as in the [Numbers concept][concept-numbers]:

```pascal
var
  small : Byte;
  count : integer;

count := 200;
small := count; // small is 200
count := 300;
small := count; // raises ERangeError: 300 does not fit in a Byte
```

`IntToStr`, from the [Strings concept][concept-strings], converts a value of any integer type to a string.

### Too big for 64 bits

Arithmetic on `Int64` and `QWord` values is not checked.
A result too big for 64 bits *overflows*: it *wraps round*, and gives a wrong answer without any error:

```pascal
var
  big : Int64;

big := High(Int64);
big + 1                       // => -9223372036854775808
big := 4294967296;
big * 4294967297              // => 4294967296, not 18446744078004518912
```

As the second example shows, a result that wraps round can even be positive, so a check of its sign is not enough.
To find out whether a calculation fits, check *before* doing it, by turning the calculation round.
For example, for two positive values `a` and `b`, `a + b` fits in an `Int64` when `a <= High(Int64) - b`, which cannot itself overflow.

[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
