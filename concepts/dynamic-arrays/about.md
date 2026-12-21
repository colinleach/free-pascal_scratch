# About

A static array, from the [Arrays concept][concept-arrays], has a fixed size, which is part of its type.
A [*dynamic array*][ref-guide-dynamic-arrays] can change its length while the program runs.

## Declaring a dynamic array

A dynamic array's type has no index range, only the type of its values:

```pascal
type
  TCards = array of integer;
  TNames = array of string;

var
  cards : TCards;
```

A dynamic array is always indexed from 0.
Its indexes run from `Low(cards)`, which is always 0, to `High(cards)`, which is `Length(cards) - 1`.

An empty array has length 0, and its `High` is -1, so a loop `for i := 0 to High(cards)` does not run at all, and needs no special case.
A `for ... in` loop also works, as for static arrays.

A dynamic array variable starts empty.
It is a *managed type*: Free Pascal sets it up and frees its memory without any code from you.
Even so, the compiler complains if a variable is used before it is given a value, as described under `SetLength` below.

`array of integer` as the type of a *parameter* is not a dynamic array but an open array, from the [Arrays concept][concept-arrays].
An open array parameter accepts a dynamic array as well as a static one, so a routine with an open array parameter works for both.
A dynamic array parameter must be declared with a named type, such as `TCards`.

## Creating a dynamic array

Square brackets list the values of a new array:

```pascal
cards := [5, 9, 7, 1];
Length(cards) // => 4
cards := [];  // an empty array
cards := nil; // also an empty array
```

### `SetLength`

[`SetLength`][ref-rtl-setlength] changes an array's length.
New values are set to 0 (or the empty string, or `false`), and values beyond a shorter length are lost:

```pascal
cards := [5, 9];
SetLength(cards, 4); // cards is [5, 9, 0, 0]
SetLength(cards, 1); // cards is [5]
```

A common pattern makes an array of the right length, then fills it in a loop:

```pascal
SetLength(squares, 5);
for i := 0 to High(squares) do
  squares[i] := i * i;
// squares is [0, 1, 4, 9, 16]
```

Give a variable a value, such as `[]`, before its first `SetLength`, and in a function, give `result` one too.
Otherwise, the compiler reports, for `result` and for a variable:

```text
Warning: function result variable of a managed type does not seem to be initialized
Hint: Variable "cards" of a managed type does not seem to be initialized
```

The track's settings turn both into errors, although the array in fact starts empty.
Reading a variable, as in `Length(cards)`, before giving it a value is reported in the same way.

Growing an array one value at a time with `SetLength` may copy the whole array each time, which is slow for large arrays.
When the final length is known, set it once.

## Changing the length

The run-time library has routines that build new arrays from old ones, or change an array's length:

| Routine                   | What it does                                                   |
| ------------------------- | -------------------------------------------------------------- |
| `Copy(a)`                 | returns a copy of `a`                                          |
| `Copy(a, index)`          | returns a copy of the values of `a` from `index` to the end    |
| `Copy(a, index, count)`   | returns a copy of `count` values of `a`, starting at `index`   |
| `Concat(a, b, ...)`       | returns the values of `a`, then those of `b`, and so on        |
| `Insert(value, a, index)` | puts `value` into `a` at `index`, moving later values up       |
| `Insert(b, a, index)`     | puts all the values of the array `b` into `a` at `index`       |
| `Delete(a, index, count)` | removes `count` values of `a`, starting at `index`             |

```pascal
cards := [5, 9, 7, 1];
Insert(8, cards, 0);         // cards is [8, 5, 9, 7, 1]
Delete(cards, 2, 1);         // cards is [8, 5, 7, 1]
cards := Concat(cards, [3]); // cards is [8, 5, 7, 1, 3]
Copy(cards, 1, 2)            // => [5, 7]
```

These routines are forgiving at the ends:

- `Insert` at an index past the end adds the value at the end;
- `Delete` or `Copy` with a count past the end stops at the end;
- `Delete` at an index past the end does nothing.

`+` does not join dynamic arrays in `{$mode ObjFPC}`: `cards + [3]` is the compile error `Operator is not overloaded`.
It does in `{$mode Delphi}`, or with `{$modeswitch arrayoperators}`, which this track does not use.

## Sharing on assignment

Assigning a dynamic array to another variable does **not** copy it, unlike a static array: both variables then refer to the same values.
Changing a value through one variable changes it for the other too:

```pascal
cards := [5, 9, 7];
other := cards;
other[0] := 1;
cards[0] // => 1
```

This is how arrays and lists behave in Java, JavaScript and Python too.

The same happens to an array passed as a parameter, even a `const` one: `const` stops the routine from assigning a new array to the parameter, but not from changing its values.
A routine that changes a parameter's values changes the caller's array.

To get a separate array, use `Copy`:

```pascal
other := Copy(cards);
other[0] := 2;
cards[0] // => 1, unchanged
```

`SetLength`, `Insert` and `Delete` always give their variable its own copy before changing its length, so they never change another variable's array:

```pascal
cards := [5, 9, 7];
other := cards;
Delete(other, 0, 1); // other is [9, 7]; cards is still [5, 9, 7]
```

Free Pascal counts how many variables refer to each array, and frees its memory when the last one stops using it.

## Comparing dynamic arrays

`=` compares whether two variables refer to the *same* array, not whether their values are equal:

```pascal
cards := [1, 2];
other := [1, 2];
cards = other // => false: two different arrays
cards = cards // => true
```

To compare values, check the lengths, then each value in a loop.

## Lists of strings and dictionaries

For a growing list of strings, with sorting and searching built in, see the [String Lists concept][concept-string-lists].
If you would like to look values up by a key, as with a dictionary in Python or an object in JavaScript, the [Dictionaries concept][concept-dictionaries] comes later.

## Arrays of arrays

The values of a dynamic array can themselves be arrays, as in `array of array of integer`.
The [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays] covers these.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-dictionaries]: https://exercism.org/tracks/free-pascal/concepts/dictionaries
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/free-pascal/concepts/multi-dimensional-arrays
[concept-string-lists]: https://exercism.org/tracks/free-pascal/concepts/string-lists
[ref-guide-dynamic-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu14.html
[ref-rtl-setlength]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/setlength.html
