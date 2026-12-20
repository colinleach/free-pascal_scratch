# Hints

## General

- The Reference Guide lists the [logical operators][ref-guide-logical-operators], which work on each bit of an integer separately, as `and`, `or`, `xor` and `not` do on the `boolean` values of the [Booleans concept][concept-booleans].
- Each function needs only one or two operators.

## 1. Shift back the bits

- One of the shift operators moves bits to the right, bringing in `0` bits from the left.
- Dividing by a power of 2 is not the same for a negative value.

## 2. Set some bits

- A bit of the result should be `1` if the bit of `value` *or* the bit of `mask` is `1`.

## 3. Flip specific bits

- A bit of the result should be `1` if the bits of `value` and `mask` are *different*.

## 4. Clear specific bits

- Keep the bits of `value` where the bit of `mask` is `0`.
- Flip the mask's bits first, then combine it with `value`.

## 5. Check a single bit

- Shifting `1` to the left makes a mask with a single bit set.
- Keep only that bit of `value`, then compare the result with 0.
- A shift and an `and` have the same precedence, so use parentheses.
- The sign bit makes a number negative, so compare with `<>`, not `>`.

[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[ref-guide-logical-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu45.html
