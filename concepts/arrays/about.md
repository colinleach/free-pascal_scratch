# About

An [array][ref-guide-arrays] holds a fixed number of values of one type, each at its own position, its *index*.
This concept covers *static* arrays, whose size is part of their type, and *open array* parameters, which accept static arrays of any size.
Arrays that can grow and shrink are the subject of the [Dynamic Arrays concept][concept-dynamic-arrays].

## Declaring an array

An array's type gives the range of its indexes, then the type of its values:

```pascal
var
  counts : array[1..7] of integer;
  names : array[0..2] of string;
```

The range can start at any value: arrays indexed from 1 and from 0 are both common in Pascal.
The range is part of the type, so `counts` always has exactly 7 values: it cannot grow or shrink.

### Index types

The index range can be any range of an ordinal type, from the [Chars concept][concept-chars], not only integers:

```pascal
var
  letterCounts : array['a'..'z'] of integer;
  isOpen : array[boolean] of string;
```

```pascal
letterCounts['q'] := 1;
isOpen[true] := 'open';
```

An enumeration, from the [Enums concept][concept-enums], also makes a good index type.

### Naming array types

An array type is usually given a name, in a [`type` section][ref-guide-types].
By convention, a type's name starts with `T`:

```pascal
type
  TWeek = array[1..7] of integer;

var
  thisWeek, lastWeek : TWeek;
```

A named type matters in two places:

- a function's result type must be a name, so `function Fix(...) : TWeek;` compiles, but a result type written as `array[1..7] of integer` does not;
- a parameter of a static array type must be declared with a name too, since `array[...]` with a range is not allowed in a parameter list.

In a unit, a type that other units use is declared in the `interface`, beside the routines that use it.

## Using an array's values

`counts[i]` is the value at index `i`, which can be read or assigned like any variable:

```pascal
counts[1] := 4;
counts[2] := counts[1] + 1;
counts[2] // => 5
```

The track's tests are compiled with range checks on (the `-Cr` flag).
An index outside the range is then an error:

- if the compiler can see it, as in `counts[8]`, the code does not compile: `range check error while evaluating constants (8 must be between 1 and 7)`;
- otherwise, it raises an `ERangeError` when it runs.

Without range checks, which is Free Pascal's default, a wrong index reads or writes whatever memory lies beyond the array.

The values of an array declared in a routine are not set to anything at first.
Where the compiler can see that a value is read before it is assigned, it warns `Local variable "week" does not seem to be initialized`, which the track's settings make a compile error.
Where it cannot see it, the value read is unpredictable.
Arrays declared at the level of a unit or program start with every value 0, or the empty string.

### `Low`, `High` and `Length`

| Function     | Result                             | For `counts` |
| ------------ | ---------------------------------- | ------------ |
| `Low(a)`     | the first index                    | 1            |
| `High(a)`    | the last index                     | 7            |
| `Length(a)`  | the number of values               | 7            |

These work on a type as well as a variable, as in `High(TWeek)`.
Writing loops with `Low` and `High`, rather than the numbers 1 and 7, keeps them right if the range changes.

## Looping over an array

A `for` loop from the [Loops concept][concept-loops] visits each index, and can read or change each value:

```pascal
for i := Low(counts) to High(counts) do
  counts[i] := 0;
```

A `for ... in` loop visits each value, in order, without its index:

```pascal
total := 0;
for count in counts do
  total := total + count;
```

The loop variable cannot be assigned to: that is the compile error `Illegal assignment to for-loop variable`.
To change the values, loop over the indexes instead.

## Array constants

A [typed constant][ref-guide-typed-constants] can give an array all its values at once, between parentheses:

```pascal
const
  Primes : array[1..4] of integer = (2, 3, 5, 7);
  DayNames : array[1..3] of string = ('Mon', 'Tue', 'Wed');
```

There must be exactly one value for each index: too few or too many is a compile error.
A variable can be given its first values in the same way, in a `var` section, as in `var week : TWeek = (0, 0, 0, 0, 0, 0, 0);`.

The list in parentheses is only for declarations: `week := (1, 2, 3, 4, 5, 6, 7);` in a statement is a syntax error.

## Copying and comparing arrays

Assigning one static array to another copies all its values.
The two arrays then change separately:

```pascal
lastWeek := thisWeek;
lastWeek[1] := 99; // thisWeek[1] is unchanged
```

Passing a static array to a routine by value, or as a `const` parameter, also gives the routine the values without letting it change the caller's array.
A function can return an array of a named type, and the caller receives a copy.

This is unlike Java, JavaScript and Python, where assigning an array or list shares it, and changing one changes the other.
[Dynamic arrays][concept-dynamic-arrays] behave like those, not like static arrays.

Arrays cannot be compared with `=`: `thisWeek = lastWeek` is the compile error `Operator is not overloaded: "TWeek" = "TWeek"`.
Compare them value by value in a loop instead.

## Open array parameters

A parameter written as `array of integer`, with no range, is an [open array][ref-guide-open-arrays]: it accepts an array of integers of any length.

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

The caller can pass any array of integers, or list the values between square brackets, an *open array constructor*:

```pascal
Total(counts)       // the sum of counts' values
Total([2, 5, 0])    // => 7
Total([])           // => 0
```

Inside the routine, an open array is always indexed **from 0**, whatever the indexes of the array passed in.
So `values[0]` is the first value, even when `counts`, indexed from 1, is passed, and the indexes run from `Low(values)`, which is 0, to `High(values)`, which is `Length(values) - 1`.

A `const` open array cannot be changed: assigning to `values[0]` is the compile error `Can't assign values to const variable`.
A `var` open array, from the [Procedures concept][concept-procedures], can be changed, and changes the caller's array.

### A misleading hint

If a routine reads an open array only by indexing it, never using `Length`, `Low`, `High` or `for ... in` on it, Free Pascal 3.2.2 wrongly reports:

```text
Hint: Value parameter "values" is assigned but never used
```

The track's settings turn every hint into an error, so this stops the compile.
Checking the index against `Length` or `High` before using it avoids the hint, and is good practice anyway:

```pascal
function At(const values : array of integer; const i : integer) : integer;
begin
  if (i >= 0) and (i <= High(values)) then
    result := values[i]
  else
    result := 0;
end;
```

## Looking values up by a key

An array is indexed by an ordinal value, such as an integer, a `Char` or an enumeration.
To look values up by something else, such as a string, as with a dictionary in Python or an object in JavaScript, see the [Dictionaries concept][concept-dictionaries], which comes later.

## Multi-dimensional arrays

An array can have several index ranges, separated by commas, which is the same as an array of arrays.
The [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays] covers them in full:

```pascal
var
  grid : array[1..3, 1..3] of Char;
```

```pascal
grid[2, 3] := 'X'; // the same as grid[2][3]
```

[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-dictionaries]: https://exercism.org/tracks/free-pascal/concepts/dictionaries
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/free-pascal/concepts/multi-dimensional-arrays
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu14.html
[ref-guide-open-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu68.html
[ref-guide-typed-constants]: https://www.freepascal.org/docs-html/3.2.2/ref/refse10.html
[ref-guide-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refch3.html
