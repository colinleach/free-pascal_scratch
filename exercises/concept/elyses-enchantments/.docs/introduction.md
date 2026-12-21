# Introduction

## Dynamic Arrays

A static array, from the [Arrays concept][concept-arrays], has a fixed size.
A *dynamic array* can change its length while the program runs.

### Declaring a dynamic array

A dynamic array's type has no index range, only the type of its values:

```pascal
type
  TCards = array of integer;

var
  cards, other : TCards;
```

A dynamic array is always indexed from 0, so its indexes run from 0 to `High(cards)`, which is `Length(cards) - 1`.
An empty array has length 0, and its `High` is -1, so a loop `for i := 0 to High(cards)` does not run at all.

A parameter or result that is a dynamic array needs a named type, such as `TCards`: written as `array of integer`, a parameter is an open array, from the [Arrays concept][concept-arrays].

### Creating a dynamic array

Square brackets list the values of a new array:

```pascal
cards := [5, 9, 7, 1];
Length(cards) // => 4
cards := [];  // an empty array
```

`SetLength` changes an array's length.
New values are set to 0, and values beyond a shorter length are lost:

```pascal
cards := [5, 9];
SetLength(cards, 4); // cards is [5, 9, 0, 0]
SetLength(cards, 1); // cards is [5]
```

Give a variable a value, such as `[]`, before its first `SetLength`, and in a function, give `result` one too.
Otherwise, the compiler says that the variable `does not seem to be initialized`, which the track's settings turn into an error.

### Changing the length

The run-time library has routines that build new arrays from old ones, or change an array's length:

| Routine                   | What it does                                                   |
| ------------------------- | -------------------------------------------------------------- |
| `Copy(a)`                 | returns a copy of `a`                                          |
| `Copy(a, index)`          | returns a copy of the values of `a` from `index` to the end    |
| `Copy(a, index, count)`   | returns a copy of `count` values of `a`, starting at `index`   |
| `Concat(a, b)`            | returns the values of `a` followed by those of `b`             |
| `Insert(value, a, index)` | puts `value` into `a` at `index`, moving later values up       |
| `Delete(a, index, count)` | removes `count` values of `a`, starting at `index`             |

```pascal
cards := [5, 9, 7, 1];
Insert(8, cards, 0);  // cards is [8, 5, 9, 7, 1]
Delete(cards, 2, 1);  // cards is [8, 5, 7, 1]
cards := Concat(cards, [3]); // cards is [8, 5, 7, 1, 3]
```

`Insert` at an index past the end adds the value at the end.

### Sharing on assignment

Assigning a dynamic array to another variable does **not** copy it, unlike a static array: both variables then refer to the same values.
Changing a value through one variable changes it for the other too:

```pascal
cards := [5, 9, 7];
other := cards;
other[0] := 1;
cards[0] // => 1
```

The same happens to an array passed as a parameter, even a `const` one: `const` stops the routine from assigning a new array to the parameter, but not from changing its values.

To get a separate array, use `Copy`:

```pascal
other := Copy(cards);
other[0] := 2;
cards[0] // => 1, unchanged
```

`SetLength`, `Insert` and `Delete` always give their variable its own copy before changing its length, so they never change another variable's array.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
