# Introduction

## Procedural Types

A routine can be stored in a variable, and passed to another routine as an argument.
This lets one routine do a job in many ways, such as applying any function to every value of an array.

### Procedural types

A *procedural type* describes a kind of routine: its parameters, and its result type for a function.
It is declared like a routine's heading, without the routine's name:

```pascal
type
  TIntFunction = function(const x : integer) : integer;
  TIntTest = function(const x : integer) : boolean;
```

A variable or parameter of a procedural type holds a routine of that kind.

### Taking a routine's address with `@`

`@` before a routine's name gives the routine itself, its *address* in memory, rather than calling it:

```pascal
function Square(const x : integer) : integer;
begin
  result := x * x;
end;

var
  f : TIntFunction;

f := @Square;
f(4) // => 16, the same as Square(4)
```

The `@` is needed in `{$mode ObjFPC}`: without it, `f := Square` is a call to `Square` with no arguments, and the compile error `Wrong number of parameters specified`.

The routine must match the type exactly: the same number of parameters, with the same types and modes, such as `const`, and the same result type.
The parameters' names do not matter.
Otherwise, the compiler reports `Incompatible types`.

Only routines declared at the top level of a unit or program can be stored like this, including those declared only in a unit's `implementation`.
A local routine, declared inside another routine as in the [Procedures concept][concept-procedures], and built-in routines such as `Abs`, cannot.

### Passing routines as arguments

A parameter of a procedural type is called like any other routine:

```pascal
type
  TIntArray = array of integer;

function Map(const values : array of integer; const f : TIntFunction) : TIntArray;
var
  i : integer;
begin
  result := [];
  SetLength(result, Length(values));
  for i := 0 to High(values) do
    result[i] := f(values[i]);
end;
```

The caller passes a routine with `@`:

```pascal
Map([1, 2, 3], @Square) // => [1, 4, 9]
```

`Map` is a common name for a routine that applies a function to every value.
Another is `Filter`, which keeps only the values for which a test is `true`.
It takes a parameter of type `TIntTest`, calls it for each value, and adds the value to its result when the test gives `true`:

```pascal
function Filter(const values : array of integer; const test : TIntTest) : TIntArray;
var
  value : integer;
begin
  result := [];
  for value in values do
    if test(value) then
      result := Concat(result, [value]);
end;

function IsEven(const x : integer) : boolean;
begin
  result := x mod 2 = 0;
end;

Filter([1, 2, 3, 4], @IsEven) // => [2, 4]
```

Many languages, such as Python, JavaScript and Java, have *anonymous functions*, or lambdas, written where they are used.
Free Pascal 3.2.2 has none: every routine that is passed must be declared, and named, in the usual way.

[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
