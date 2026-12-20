# Instructions

Your friend has just sent you a message with an important secret.
Not wanting to make it easy for others to read it, they encrypted the message with a series of bit manipulations.
You will need to write the functions that help decrypt it.

Every value is an `integer`.
The examples write values in binary, such as `%1001`, so that the bits are easy to see.

## 1. Shift back the bits

The first step in decrypting the message is to undo the shift of the encryption, by shifting the bits back to the right.
The later steps assume that `0` bits come in from the left, even for a negative value.

Complete the `ShiftBack` function, which takes two `integer` arguments, `value` and `amount`, and returns `value` with its bits shifted right by `amount` positions.
`amount` is from 0 to 31.

```pascal
ShiftBack(%1001, 2) // => %0010
```

## 2. Set some bits

Next, some bits need to be set to `1`.

Complete the `SetBits` function, which takes two `integer` arguments, `value` and `mask`, and returns `value` with a bit set to `1` wherever the same bit of `mask` is `1`.
All other bits stay unchanged.

```pascal
SetBits(%0110, %0101) // => %0111
```

## 3. Flip specific bits

Some bits were flipped during encryption, and need to be flipped back.

Complete the `FlipBits` function, which takes two `integer` arguments, `value` and `mask`, and returns `value` with a bit flipped wherever the same bit of `mask` is `1`.
All other bits stay unchanged.

```pascal
FlipBits(%1100, %0101) // => %1001
```

## 4. Clear specific bits

Some bits always decrypt to `0`.

Complete the `ClearBits` function, which takes two `integer` arguments, `value` and `mask`, and returns `value` with a bit set to `0` wherever the same bit of `mask` is `1`.
All other bits stay unchanged.

```pascal
ClearBits(%0110, %0101) // => %0010
```

## 5. Check a single bit

Finally, each decrypted number carries a marker in one of its bits.

Complete the `IsBitSet` function, which takes two `integer` arguments, `value` and `position`, and returns `true` if the bit of `value` at `position` is `1`, or `false` if it is `0`.
Positions count from 0, for the rightmost bit, to 31, for the sign bit.

```pascal
IsBitSet(%0110, 1) // => true
IsBitSet(%0110, 0) // => false
```
