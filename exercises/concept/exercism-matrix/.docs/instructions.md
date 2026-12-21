# Instructions

A dot matrix is an image made up of *dots* on a blank background.
It can be stored as a matrix of integers, with `0` for the background and any other number for a dot.

You are going to make some stickers of the Exercism logo, which is a dot matrix of 11 rows and 18 columns.
The file already declares a type for a matrix:

```pascal
type
  TMatrix = array of array of integer;
```

Its rows and columns are both indexed from 0.
Every function returns a new `TMatrix`, and leaves any matrix it is given unchanged.

## 1. Define the Exercism logo matrix

Complete the `ExercismLogo` function, which takes no arguments, and returns the logo as a `TMatrix` of 11 rows and 18 columns.
These are its rows, from the top, with `1` for a dot:

```text
0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0
0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0
0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0
0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0
0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0
1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1
0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0
0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0
0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0
0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0
0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0
```

```pascal
Length(ExercismLogo)    // => 11
Length(ExercismLogo[0]) // => 18
```

Drawn with `X` for each dot, the logo looks like this:

```text
  XX          XX
 X              X
 X   X      X   X
 X  X X    X X  X
 X              X
X                X
 X    X    X    X
 X     X  X     X
 X      XX      X
 X              X
  XX          XX
```

## 2. Make the logo frown

Complete the `Frown` function, which takes the `logo`, a `TMatrix` of 11 rows.
It returns a new matrix, the same as the logo, except that the mouth, the rows with indexes 6 to 8, is turned upside down: the row at index 6 swaps with the row at index 8, and the row at index 7 stays where it is.
The logo it is given must not change.

Frowning twice gives the smiling logo again:

```pascal
Frown(Frown(logo)) // => the same matrix as logo
```

The frowning logo looks like this:

```text
  XX          XX
 X              X
 X   X      X   X
 X  X X    X X  X
 X              X
X                X
 X      XX      X
 X     X  X     X
 X    X    X    X
 X              X
  XX          XX
```

## 3. Put together a sticker wall

Complete the `StickerWall` function, which takes the `logo`, a `TMatrix`.
It returns a matrix of 23 rows and 36 columns, made of four stickers and a line of dots:

- at the top, the logo on the left, and the frowning logo on the right;
- then a row in which every value is `1`;
- at the bottom, the frowning logo on the left, and the logo on the right.

```pascal
Length(StickerWall(logo))    // => 23
Length(StickerWall(logo)[0]) // => 36
```

```text
  XX          XX    XX          XX
 X              X  X              X
 X   X      X   X  X   X      X   X
 X  X X    X X  X  X  X X    X X  X
 X              X  X              X
X                XX                X
 X    X    X    X  X      XX      X
 X     X  X     X  X     X  X     X
 X      XX      X  X    X    X    X
 X              X  X              X
  XX          XX    XX          XX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  XX          XX    XX          XX
 X              X  X              X
 X   X      X   X  X   X      X   X
 X  X X    X X  X  X  X X    X X  X
 X              X  X              X
X                XX                X
 X      XX      X  X    X    X    X
 X     X  X     X  X     X  X     X
 X    X    X    X  X      XX      X
 X              X  X              X
  XX          XX    XX          XX
```

## 4. Change dots to column pixel counts

A dot does not have to be `1`: its number can carry other information.
Complete the `ColumnPixelCount` function, which takes a matrix, `dots`, a `TMatrix` in which every dot is `1`, every row has the same length, and there is at least one row.
It returns a matrix of the same size, in which each dot is replaced by the number of dots in its column, and the background stays `0`.

```pascal
ColumnPixelCount([[1, 0, 0],
                  [1, 1, 0],
                  [1, 1, 1]])
// => [[3, 0, 0],
//     [3, 2, 0],
//     [3, 2, 1]]
```

## 5. Lay the logo on its side

Complete the `LieDown` function, which takes the `logo`, a `TMatrix` whose rows all have the same length.
It returns a new matrix whose rows are the columns of the logo, so that a logo of 11 rows and 18 columns becomes a matrix of 18 rows and 11 columns.

```pascal
LieDown([[1, 0, 1],
         [0, 1, 1]])
// => [[1, 0],
//     [0, 1],
//     [1, 1]]
```
