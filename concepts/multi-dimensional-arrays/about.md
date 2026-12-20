# About

The values of an array can themselves be arrays.
An array of arrays, often called a *matrix* or a *grid*, has rows and columns, and each value has two indexes: by convention, its row, then its column.
Free Pascal has [multi-dimensional arrays][ref-guide-arrays] of both kinds: static, with fixed index ranges, and dynamic, whose lengths are set while the program runs.

## Static arrays with several indexes

A static array, from the [Arrays concept][concept-arrays], can have several index ranges, separated by commas:

```pascal
type
  TBoard = array[1..3, 1..4] of integer; // 3 rows of 4 columns
  TCube = array[1..2, 1..2, 1..2] of integer;
```

An array with two index ranges is exactly an array of arrays: `array[1..3, 1..4] of integer` is the same as `array[1..3] of array[1..4] of integer`.
So the two ways of writing an index are the same, and one index alone gives a whole row:

```pascal
board[2, 4] := 7;
board[2][4]         // => 7
board[2]            // the whole second row, an array[1..4] of integer
```

Each index range can be of any ordinal type, as in the [Arrays concept][concept-arrays], such as `array[1..8, 'a'..'h'] of integer`.

### `Low`, `High` and `Length`

`Low`, `High` and `Length` on the array give the range of the first index, the rows.
On a row, they give the range of the second index, the columns:

```pascal
Low(board)       // => 1
High(board)      // => 3
Length(board)    // => 3, the number of rows
Low(board[1])    // => 1
High(board[1])   // => 4
Length(board[1]) // => 4, the number of columns
```

### Typed constants

A typed constant gives a static matrix its values with nested parentheses, one pair for each row:

```pascal
const
  Start : array[1..2, 1..3] of integer = ((1, 2, 3), (4, 5, 6));
```

There must be exactly one value for each pair of indexes.

### Copying

Assigning a static matrix copies all its values, and so does assigning one row to another:

```pascal
other := board;
other[1, 1] := 0;     // board[1, 1] is unchanged
board[1] := board[3]; // copies the values of the third row into the first
```

Like arrays with one index, static matrices cannot be compared with `=`.

## Dynamic arrays of arrays

A dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays], can hold dynamic arrays:

```pascal
type
  TRow = array of integer;
  TMatrix = array of TRow; // the same as array of array of integer
```

Both of its indexes count from 0, and `m[1, 2]` and `m[1][2]` are the same value, as for a static matrix.

### Creating a matrix

Square brackets inside square brackets make a new matrix, one row at a time:

```pascal
m := [[1, 2, 3], [4, 5, 6]];
m[1, 2]       // => 6
Length(m)     // => 2, the number of rows
Length(m[0])  // => 3, the number of columns in the first row
```

[`SetLength`][ref-rtl-setlength] takes one length for each dimension, and sets every new value to 0:

```pascal
m := [];
SetLength(m, 2, 3); // m is [[0, 0, 0], [0, 0, 0]]
```

As for any dynamic array, give the variable a value, such as `[]`, before its first `SetLength`, and in a function, give `result` one.
Otherwise the compiler's hint that it `does not seem to be initialized` stops the compile, under the track's settings.

A function that builds a new matrix of the same size as another often starts like this:

```pascal
function Doubled(const m : TMatrix) : TMatrix;
var
  row, col : integer;
begin
  result := [];
  SetLength(result, Length(m), Length(m[0]));
  for row := 0 to High(m) do
    for col := 0 to High(m[row]) do
      result[row, col] := 2 * m[row, col];
end;
```

`Length(m[0])` raises `ERangeError` when `m` has no rows at all, under the track's range checks, so a function that must accept an empty matrix checks `Length(m)` first.

### Ragged arrays

Each row of a dynamic matrix is a dynamic array in its own right, so the rows do not have to be the same length.
Such an array is called *ragged* or *jagged*:

```pascal
m := [[1, 2, 3], [4]];

m := [];
SetLength(m, 3);
for row := 0 to High(m) do
  SetLength(m[row], row + 1);
// m is [[0], [0, 0], [0, 0, 0]], a triangle
```

A row can also be replaced by a new array of any length, as in `m[1] := [7, 8]`.

Code that might be given a ragged array uses `Length(m[row])` or `High(m[row])` for each row, rather than the length of the first row.

### Parameters and results

A parameter or result that is a matrix needs a named type, such as `TMatrix`.
`array of array of integer` is not allowed as a parameter's type: an open array, from the [Arrays concept][concept-arrays], can have only one level, and Free Pascal reports `Type identifier expected`.
An open array of a named row type, as in `const rows : array of TRow`, is allowed.

Two dynamic array types declared in the same way, such as `TMatrix` above and `array of array of integer` declared under another name, can be assigned to each other.

## Nested loops

A loop inside a loop visits every value.
The outer loop usually runs over the rows, and the inner one over the columns of each row:

```pascal
total := 0;
for row := 0 to High(m) do
  for col := 0 to High(m[row]) do
    total := total + m[row, col];
// total is 21 for [[1, 2, 3], [4, 5, 6]]
```

Swapping the loops visits the values column by column, which is what a task such as counting the values in each column needs.
This takes the number of columns from the first row, so it works only when every row is as long as the first:

```pascal
for col := 0 to High(m[0]) do
begin
  count := 0;
  for row := 0 to High(m) do
    if m[row, col] <> 0 then
      Inc(count);
  // count is the number of values in this column that are not 0
end;
```

`for ... in` also works.
On a dynamic matrix, it gives each row in turn, so a nested `for ... in` gives each value.
Here `aRow` is a variable of type `TRow`, and `value` an `integer`:

```pascal
total := 0;
for aRow in m do
  for value in aRow do
    total := total + value;
```

On a static matrix, `for ... in` gives every value directly, row by row, not each row:

```pascal
total := 0;
for value in Start do
  total := total + value; // total is 21
```

A common use of nested loops is to *transpose* a matrix, swapping its rows and columns:

```pascal
result := [];
SetLength(result, Length(m[0]), Length(m));
for row := 0 to High(m) do
  for col := 0 to High(m[row]) do
    result[col, row] := m[row, col];
// [[1, 2, 3], [4, 5, 6]] becomes [[1, 4], [2, 5], [3, 6]]
```

## Sharing and copying

Assigning a dynamic matrix to another variable shares it, as for any dynamic array: changing a value through one variable changes it for the other.

[`Copy`][ref-rtl-copy] makes a *shallow* copy: the new matrix has its own outer array, but its rows are the same arrays as the old one's.

```pascal
m := [[1, 2], [3, 4]];
other := Copy(m);
other[0, 0] := 9;
m[0, 0]       // => 9: the first row is shared
other[1] := [7, 8];
m[1, 0]       // => 3: other has a new second row, and m keeps its own
```

So a shallow copy is enough to reorder or replace whole rows without changing the original, but not to change single values.
A *deep* copy copies each row too:

```pascal
function DeepCopy(const m : TMatrix) : TMatrix;
var
  row : integer;
begin
  result := [];
  SetLength(result, Length(m));
  for row := 0 to High(m) do
    result[row] := Copy(m[row]);
end;
```

`SetLength(other, ...)` with two lengths also gives `other` rows of its own, so building a new matrix with `SetLength` and filling it never changes another one.

Python's lists of lists and Java's arrays of arrays share and copy in the same way.

## More dimensions

Arrays can have as many dimensions as needed, such as `array[1..2, 1..2, 1..2] of integer` or `array of array of array of integer`, with one index for each, as in `cube[2, 1, 2]`.
`SetLength` then takes three lengths.

The number of values grows quickly with the dimensions: an `array[1..100, 1..100, 1..100] of integer` holds a million of them.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[ref-guide-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu14.html
[ref-rtl-copy]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/copy.html
[ref-rtl-setlength]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/setlength.html
