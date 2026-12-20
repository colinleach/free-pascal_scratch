# Hints

## General

- The Reference Guide describes [arrays][ref-guide-arrays], with multi-dimensional and dynamic arrays, and the Free Pascal wiki has a page on [dynamic arrays][ref-fpwiki-dynamic-array].
- Both indexes of a `TMatrix` count from 0: `m[row, col]`, or `m[row][col]`.
- `Length(m)` is the number of rows, and `Length(m[0])` the number of columns.
- As in the [Dynamic Arrays concept][concept-dynamic-arrays], give `result` a value, such as `[]`, before calling `SetLength` on it.

## 1. Define the Exercism logo matrix

- Square brackets inside square brackets make a matrix, one row at a time.
- The rows can be written on separate lines, as in the instructions.

## 2. Make the logo frown

- `Copy` makes a new outer array, but its rows are still the rows of the logo.
- Changing a single value of a shared row would change the logo too, but putting a different row into the copy does not.

## 3. Put together a sticker wall

- `SetLength` with two lengths makes a matrix of the right size, filled with 0.
- You can reuse `Frown` from task 2.
- Nested loops over the logo's rows and columns can copy each value into its place in the wall.
- The stickers on the right start in the column just after the logo's last column, and the stickers at the bottom start in the row just after the line of dots.

## 4. Change dots to column pixel counts

- Loop over the columns on the outside, and the rows on the inside.
- Every dot is `1`, so adding up a column's values counts its dots.
- A value multiplied by the count gives the count for a dot, and stays `0` for the background.

## 5. Lay the logo on its side

- The new matrix has as many rows as the logo has columns, and as many columns as the logo has rows.
- Each row of the new matrix is one column of the logo, read from top to bottom.

[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[ref-fpwiki-dynamic-array]: https://wiki.freepascal.org/Dynamic_array
[ref-guide-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu14.html
