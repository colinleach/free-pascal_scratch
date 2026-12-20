# Introduction

## Multi-dimensional Arrays

The values of an array can themselves be arrays.
An array of arrays, often called a *matrix* or a *grid*, has rows and columns, and each value has two indexes: its row, then its column.

### Static arrays with two indexes

A static array, from the [Arrays concept][concept-arrays], can have two index ranges, separated by a comma:

```pascal
type
  TBoard = array[1..3, 1..4] of integer; // 3 rows of 4 columns
```

This is the same as `array[1..3] of array[1..4] of integer`, so `board[2, 4]` and `board[2][4]` are the same value, and `board[2]` is the whole second row.

A typed constant gives each row its values between parentheses:

```pascal
const
  Start : array[1..2, 1..3] of integer = ((1, 2, 3), (4, 5, 6));
```

### Dynamic arrays of arrays

A dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays], can hold dynamic arrays, as in `array of array of integer`.
Both of its indexes count from 0:

```pascal
type
  TMatrix = array of array of integer;

var
  m : TMatrix;
```

Square brackets inside square brackets make a new matrix, one row at a time:

```pascal
m := [[1, 2, 3], [4, 5, 6]];
m[1, 2]       // => 6, the last value of the second row
m[1][2]       // => 6, the same value
Length(m)     // => 2, the number of rows
Length(m[0])  // => 3, the number of columns in the first row
```

`SetLength` with two lengths makes a matrix of that many rows and columns, with every value set to 0:

```pascal
m := [];
SetLength(m, 2, 3); // m is [[0, 0, 0], [0, 0, 0]]
```

As for any dynamic array, give the variable a value, such as `[]`, before its first `SetLength`, and in a function, give `result` one too.
Otherwise, the compiler's hint that it `does not seem to be initialized` stops the compile.

The rows of a dynamic matrix do not have to be the same length: `[[1, 2, 3], [4]]` is a *ragged* array, whose second row has only one value.
Use `Length(m[row])` for the length of a row, rather than assuming that every row is as long as the first.

A parameter or result that is a matrix needs a named type, such as `TMatrix`: `array of array of integer` is not allowed as a parameter's type.

```pascal
function Corner(const m : TMatrix) : integer;
begin
  result := m[0, 0];
end;

Corner([[5, 6], [7, 8]]) // => 5
```

### Nested loops

A loop inside a loop visits every value, row by row:

```pascal
total := 0;
for row := 0 to High(m) do
  for col := 0 to High(m[row]) do
    total := total + m[row, col];
// total is 21 for [[1, 2, 3], [4, 5, 6]]
```

The inner loop runs to `High(m[row])`, so it works for ragged rows too.

### Sharing and copying

Assigning a dynamic matrix to another variable shares it, as for any dynamic array.
`Copy(m)` copies only the outer array: the new matrix has its own list of rows, but the rows themselves are still shared.

```pascal
m := [[1, 2], [3, 4]];
other := Copy(m);
other[0, 0] := 9;
m[0, 0]       // => 9: the first row is shared
other[1] := [7, 8];
m[1, 0]       // => 3: other has a new second row, m keeps its own
```

To get a matrix whose values can change separately, copy each row with `Copy`, or build a new matrix with `SetLength` and fill it in a loop.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
