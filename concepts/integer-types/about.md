# About

The [Numbers concept][concept-numbers] introduced `integer`, which has 32 bits on this track, and `Int64`, which has 64.
Free Pascal has [several more integer types][ref-guide-ordinal-types], of different sizes, signed and unsigned.

## The integer types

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

A *signed* type holds negative and positive numbers; an *unsigned* type, such as `Byte` or `QWord`, holds only 0 and positive numbers, but reaches twice as high in the same number of bytes.

Several types have other names:

- `LongWord` and `DWord` are `Cardinal`, and `UInt64` is `QWord`;
- `Int8`, `Int16` and `Int32` are `ShortInt`, `SmallInt` and `LongInt`, and `UInt8`, `UInt16` and `UInt32` are `Byte`, `Word` and `Cardinal`;
- `integer` is `LongInt` in `{$mode ObjFPC}`, which this track uses, but `SmallInt`, of only 16 bits, in Free Pascal's default mode and in Turbo Pascal;
- `NativeInt` and `NativeUInt` have the size of a memory address: 64 bits on most computers today.

`integer` is the usual choice for counts and indexes.
The smaller types save memory in large arrays, and match the sizes of values in files and network messages.
`Int64` and `QWord` hold the largest values.

## `Low`, `High` and `SizeOf`

`Low` and `High` give the lowest and highest values of a type, and [`SizeOf`][ref-rtl-sizeof] its size in bytes:

```pascal
Low(ShortInt)  // => -128
High(ShortInt) // => 127
High(QWord)    // => 18446744073709551615
SizeOf(Word)   // => 2
SizeOf(Int64)  // => 8
```

They also work on a variable, giving the values for the variable's type, so `High(count)` is 2147483647 for an `integer` variable `count`.

Using `High(Int64)` rather than writing out 9223372036854775807 makes code clearer, and avoids typing mistakes.

## Converting between integer types

A value of any integer type can be assigned to a variable of any other integer type.
When the value fits in the variable's type, as a `Byte` always fits in an `integer`, nothing more happens.
When it does not fit, the track's range checks raise `ERangeError`:

```pascal
var
  small : Byte;
  count : integer;

count := 200;
small := count; // small is 200
count := 300;
small := count; // raises ERangeError
```

A *typecast*, the type's name used like a function, as in `ShortInt(count)`, converts without a range check, keeping only the value's lowest bytes:

```pascal
count := 200;
ShortInt(count) // => -56: the byte of 200, read as a signed number
```

Typecasts are useful for working with the bits of a value, but hide mistakes elsewhere.

`IntToStr`, from the [Strings concept][concept-strings], converts a value of any integer type to a string, and `writeln` writes any of them.

## Range checks and arithmetic

Free Pascal does arithmetic on the smaller integer types, up to `LongInt` and `Cardinal`, in the computer's native size, 64 bits on most computers today.
The result is checked only when it is stored in a variable:

```pascal
count := High(integer);
count := count + 1; // raises ERangeError: the sum does not fit in count
Inc(count);         // also raises ERangeError
```

`Inc`, from the [Loops concept][concept-loops], is checked in the same way.

A `Byte` variable holding 255 raises `ERangeError` in the same way when 1 is added to it.

## Too big for 64 bits

Arithmetic on `Int64` and `QWord` values is done in 64 bits, and the track's settings do not check it.
A result too big for 64 bits *wraps round*: the bits that do not fit are lost, and the answer is wrong, without any error.

```pascal
var
  big : Int64;
  huge : QWord;

big := High(Int64);
big + 1           // => -9223372036854775808
big := 4294967296;
big * 4294967297  // => 4294967296, not 18446744078004518912

huge := High(QWord);
huge + 1          // => 0
```

A result that wraps round can be positive, as `4294967296 * 4294967297` is, so checking whether a result is negative cannot tell whether it overflowed.

### Checking before calculating

Instead, check whether the calculation fits *before* doing it, by turning it round so that the check itself cannot overflow.
For positive `a` and `b`:

| Fits in an `Int64` | Check                          |
| ------------------ | ------------------------------ |
| `a + b`            | `a <= High(Int64) - b`         |
| `a * b`            | `a <= High(Int64) div b`       |

The same checks work for `QWord`, with `High(QWord)`.
`div` rounds down for positive numbers, so `a <= High(Int64) div b` is exactly the condition that `a * b` is at most `High(Int64)`.

### Overflow checks

The compiler can also [check arithmetic for overflow][ref-prog-overflow-checks], with the `-Co` flag, or with `{$Q+}` (or `{$overflowchecks on}`) in the code.
A calculation that overflows then raises `EIntOverflow`:

```pascal
{$Q+}
big := High(Int64);
big := big * 2; // raises EIntOverflow
```

The track's settings do not turn overflow checks on, so a student's code must check for itself.

[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-ordinal-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu4.html
[ref-prog-overflow-checks]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu64.html
[ref-rtl-sizeof]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/sizeof.html
