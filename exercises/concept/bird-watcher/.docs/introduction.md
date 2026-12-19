# Introduction

## Arrays

An array holds a fixed number of values of one type, each at its own position, its *index*.

### Declaring an array

An array's type gives the range of its indexes, then the type of its values:

```pascal
var
  counts : array[1..7] of integer;
```

`counts` holds 7 integers, at the indexes 1 to 7.
The range is part of the type, so the array always has exactly 7 values: it cannot grow or shrink.

An array type is usually given a name, in a `type` section, which goes before the `var` sections that use it.
By convention, a type's name starts with `T`:

```pascal
type
  TWeek = array[1..7] of integer;

var
  thisWeek, lastWeek : TWeek;
```

In a unit, a type that other units use is declared in the `interface`, beside the routines that use it.

### Using an array's values

`counts[i]` is the value at index `i`, which can be read or assigned like any variable:

```pascal
counts[1] := 4;
counts[2] := counts[1] + 1;
counts[2] // => 5
```

An index outside the range is an error.
If the compiler can see it, as in `counts[8]`, the code does not compile; otherwise, it raises an `ERangeError` when it runs.

The values of an array declared in a function are not set to anything at first: give each one a value before reading it.
If the compiler can see that a value is read first, it warns that the variable `does not seem to be initialized`, which the track's settings make a compile error.

`Low(counts)` and `High(counts)` give the first and last index, 1 and 7 here, and `Length(counts)` gives the number of values, 7.

A `for` loop from the [Loops concept][concept-loops] can visit each index, and a `for ... in` loop visits each value, in order:

```pascal
for i := Low(counts) to High(counts) do
  counts[i] := 0;

total := 0;
for count in counts do
  total := total + count;
```

### Array constants

A constant can be given an array type, and all its values at once, between parentheses:

```pascal
const
  Primes : array[1..4] of integer = (2, 3, 5, 7);
```

There must be exactly one value for each index.

### Copying arrays

Assigning one array to another copies all its values.
The two arrays then change separately:

```pascal
lastWeek := thisWeek;
lastWeek[1] := 99; // thisWeek[1] is unchanged
```

A function can return an array, if its result type has a name, such as `TWeek`.

### Open array parameters

A parameter written as `array of integer`, with no range, is an *open array*: it accepts an array of integers of any length.

```pascal
function Total(const values : array of integer) : integer;
var
  value : integer;
begin
  result := 0;
  for value in values do
    result := result + value;
end;
```

The caller can pass an array variable, or list the values between square brackets:

```pascal
Total(counts)        // the sum of counts' values
Total([2, 5, 0])     // => 7
Total([])            // => 0
```

Square brackets list the values passed to an open array; parentheses list the values of an array constant.

Inside the routine, an open array is always indexed **from 0**, whatever the indexes of the array passed in: its indexes run from `Low(values)`, which is 0, to `High(values)`, which is `Length(values) - 1`.

Free Pascal 3.2.2 has a quirk here.
If a routine reads an open array only by indexing it, never using `Length`, `Low`, `High` or `for ... in` on it, the compiler wrongly gives the hint `Value parameter "values" is assigned but never used`, which the track's settings turn into an error.
Checking the index against `Length` or `High` before using it avoids the hint, and is good practice anyway.

[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
