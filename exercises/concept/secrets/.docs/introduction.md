# Introduction

## Bitwise Operations

An integer is stored as a row of *bits*, binary digits that are each `0` or `1`.
An `integer` has 32 of them.
Bitwise operations work on these bits directly.

### Binary and hexadecimal literals

A number written with `%` before it is in binary, and one with `$` before it is in hexadecimal:

```pascal
%1010 // => 10
$FF   // => 255
$1F   // => 31, which is %11111 in binary
```

The bits are counted from the right, starting at position 0, so `%1010` has its bits 1 and 3 set to `1`.

### `and`, `or`, `xor` and `not`

The operators `and`, `or`, `xor` and `not`, from the [Booleans concept][concept-booleans], also work on integers.
They then combine the bits in each position separately, as if each bit were a `boolean`, with `1` for `true`.
The results below are written in binary, to show their bits, but are ordinary integers: `writeln` would show `%0100` as 4.

```pascal
%0110 and %0101 // => %0100: 1 where both bits are 1
%0110 or %0101  // => %0111: 1 where either bit is 1
%0110 xor %0101 // => %0011: 1 where the bits differ
not %0101       // => -6: every one of the 32 bits flipped
```

`not` flips all 32 bits, including the leftmost one, which holds the sign, so `not` on a small positive `integer` gives a negative one.

### Masks

A *mask* is a value whose `1` bits pick out the positions to work on:

- `value or mask` sets the bits of the mask to `1`;
- `value xor mask` flips the bits of the mask;
- `value and mask` keeps only the bits of the mask, and clears the rest to `0`;
- `value and not mask` does the opposite: it clears the bits of the mask to `0`, and keeps the rest.

### `shl` and `shr`

`shl` shifts the bits to the left, and `shr` to the right, by a number of positions.
Bits shifted off the end are lost, and `0` bits come in at the other end:

```pascal
%0011 shl 2 // => %1100
%1101 shr 2 // => %0011
1 shl 4     // => 16, a mask with only bit 4 set
```

`shr` brings in `0` bits from the left even for a negative number.
All 32 bits of an `integer` holding -1 are `1`, so shifting it right by 28 gives 15: 28 `0` bits come in, and only 4 `1` bits are left.

```pascal
value := -1;
value shr 28 // => 15
```

### Precedence

`and`, `shl` and `shr` have the same precedence as `*` and `div`, and `or` and `xor` the same as `+` and `-`, as on booleans.
All of them bind more tightly than comparisons such as `=` and `<>`.
Operators of the same precedence work from left to right, so use parentheses to make the order clear:

```pascal
12 and 4 <> 0       // => true: the same as (12 and 4) <> 0
12 and 1 shl 2      // => 0: the same as (12 and 1) shl 2
12 and (1 shl 2)    // => 4
```

[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
