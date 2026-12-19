# Hints

## General

- The Reference Guide describes [dynamic arrays][ref-guide-arrays], and the [Free Pascal wiki][ref-fpwiki-dynamic-array] has more examples.
- A dynamic array is indexed from 0.
- The run-time library's `Copy`, `Concat`, `Insert` and `Delete` do most of the work in this exercise.

## 1. Retrieve a card from a stack

- A dynamic array is indexed in the same way as a static array, from the [Arrays concept][concept-arrays].

## 2. Exchange a card in the stack

- Assigning a dynamic array to `result` does not copy it: changing a value of `result` would then change the stack the caller passed in too.
- Make a separate copy of the stack first, then change the copy.

## 3. Insert a card at the top of the stack

- The top of the stack is the end of the array.
- `Concat` joins two arrays, and square brackets make an array of one value.
- `Insert` can also add a value at the end.

## 4. Remove a card from the stack

- `Delete` removes values from an array variable, starting at an index.
- `Delete` gives its variable its own copy first, so it does not change the caller's stack.

## 5. Remove the top card from the stack

- `Copy` can copy part of an array: all but its last value, for example.
- `High` gives the index of the last value.

## 6. Insert a card at the bottom of the stack

- The bottom of the stack is the start of the array, at index 0.

## 7. Remove a card from the bottom of the stack

- `Copy` with a starting index, and no count, copies the rest of the array.

## 8. Check the size of the stack

- `Length` gives the number of values in an array.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[ref-fpwiki-dynamic-array]: https://wiki.freepascal.org/Dynamic_array
[ref-guide-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu14.html
