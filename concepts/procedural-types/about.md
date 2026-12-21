# About

A routine can be stored in a variable, kept in an array, passed to another routine as an argument, or returned as a result.
A routine that takes or returns another routine is often called a *higher-order* routine.
Free Pascal does this with [procedural types][ref-guide-procedural-types].

## Procedural types

A procedural type describes a kind of routine.
It is declared like a routine's heading, without the routine's name:

```pascal
type
  TIntFunction = function(const x : integer) : integer;
  TIntTest = function(const x : integer) : boolean;
  TAction = procedure(var x : integer);
  TMaker = function : integer;
```

A variable or parameter of a procedural type holds a routine of that kind, or `nil` for none.

## Taking a routine's address with `@`

`@` before a routine's name gives the routine itself, its *address*, rather than calling it:

```pascal
function Square(const x : integer) : integer;
begin
  result := x * x;
end;

function Cube(const x : integer) : integer;
begin
  result := x * x * x;
end;

var
  f : TIntFunction;

f := @Square;
f(3) // => 9
f := @Cube;
f(3) // => 27
```

In `{$mode ObjFPC}`, the `@` is needed.
Without it, `f := Square` is a call to `Square` with no arguments, and the compiler reports:

```text
Error: Wrong number of parameters specified for call to "Square"
```

In `{$mode Delphi}`, which this track does not use, `f := Square` stores the routine, and `@` is optional.

### Matching the type

The routine must match the procedural type exactly:

- the same number of parameters, in the same order, with the same types;
- the same modes, so a `const` parameter does not match one without a mode, nor a `var` one;
- the same result type, for a function.

The names of the parameters do not have to match.
Anything else is a compile error, which shows both kinds of routine, here on two lines:

```text
Error: Incompatible types: got "<address of function(const LongInt):Boolean;Register>"
expected "<procedure variable type of function(const LongInt):LongInt;Register>"
```

`LongInt` is another name for `integer` in `{$mode ObjFPC}`, and `Register` is the way the routine is called, which can be ignored.

### Routines that cannot be stored

Only routines declared at the top level of a unit or program can be stored in a variable of a procedural type.

- Built-in routines, such as `Abs`, `Length` or `Inc`, are part of the compiler rather than ordinary routines, so `@Abs` is an `Incompatible types` error.
  Write a small function that calls the built-in routine, and pass that instead.
- A local routine, declared inside another routine as in the [Procedures concept][concept-procedures], is reported as `is nested` in the same error.
  See **Nested routines** below.

## Calling a routine through a variable

A variable or parameter of a procedural type is called like the routine itself, with its arguments in parentheses:

```pascal
f := @Square;
f(4) // => 16
```

A function with no parameters can be called with empty parentheses, as in `maker()`, which makes the call clear.
In `{$mode ObjFPC}`, `maker` alone, where a value is expected, also calls it.

Calling a variable that holds `nil` stops the program with `EAccessViolation`, when `SysUtils` is in `uses`; without it, the program stops with run-time error 216 and no message.
[`Assigned(f)`][ref-rtl-assigned] is `true` when `f` holds a routine:

```pascal
f := nil;
Assigned(f) // => false
f := @Square;
Assigned(f) // => true
```

Two procedural values can be compared with `=` and `<>`: `f = @Square` is `true` when `f` holds `Square`.

## Passing routines as arguments

A parameter of a procedural type lets the caller choose what a routine does.
The two most common higher-order routines are *map*, which applies a function to every value of an array, and *filter*, which keeps only the values that pass a test.
Free Pascal has neither built in, but both are short to write:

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

function Filter(const values : array of integer; const keep : TIntTest) : TIntArray;
var
  value : integer;
begin
  result := [];
  for value in values do
    if keep(value) then
      result := Concat(result, [value]);
end;
```

```pascal
function IsEven(const x : integer) : boolean;
begin
  result := x mod 2 = 0;
end;

Map([1, 2, 3], @Square)       // => [1, 4, 9]
Filter([1, 2, 3, 4], @IsEven) // => [2, 4]
```

Others are easy to write in the same way, such as a test that every value passes, or a *reduce* (or *fold*) that combines all the values into one, as a sum does.

`Filter` above grows its result one value at a time with `Concat`, which is simple, but copies the array each time.
For large arrays, count the values that pass first, set the length once, then fill it.

## Returning routines, and arrays of routines

A function can return a routine, and an array, or a record from the [Records concept][concept-records], can hold routines:

```pascal
function Pick(const big : boolean) : TIntFunction;
begin
  if big then
    result := @Cube
  else
    result := @Square;
end;

Pick(true)(2) // => 8
```

```pascal
var
  steps : array[1..2] of TIntFunction;

steps[1] := @Square;
steps[2] := @Cube;
for f in steps do
  writeln(f(3)); // prints 9, then 27
```

## No anonymous functions or closures

Many languages, such as Python, JavaScript, Java and C#, have *anonymous functions*, or lambdas, written where they are used, as in Python's `map(lambda x: x * x, values)`.
Most of them are also *closures*, which can use the variables around them.

Free Pascal 3.2.2, which this track uses, has neither: `function(const x : integer) : integer begin ... end` as a value is the compile error `Illegal expression`.
Every routine that is passed must be declared, and named, in the usual way.
The [development version][ref-fpwiki-anonymous-functions] of Free Pascal adds anonymous functions, but they are not yet in a released version.

### Nested routines

A local routine can use the variables and parameters of the routine around it, which is close to a closure.
It cannot be stored in an ordinary procedural type, but it can be stored in one marked `is nested`, once [`{$modeswitch nestedprocvars}`][ref-prog-modeswitch] is turned on after the `{$mode}` line:

```pascal
{$mode ObjFPC}{$H+}
{$modeswitch nestedprocvars}

type
  TNestedFunction = function(const x : integer) : integer is nested;

function AddToAll(const values : array of integer; const n : integer) : TIntArray;

  function AddN(const x : integer) : integer;
  begin
    result := x + n;
  end;

begin
  result := MapNested(values, @AddN); // AddN uses n, a parameter of AddToAll
end;
```

Here `MapNested` is `Map` with a parameter of type `TNestedFunction`, and `AddToAll([1, 2], 10)` gives `[11, 12]`.
A nested procedural value is safe to use only while the routine around it is running, since it uses that routine's variables: do not return it, or keep it for later.

## Method pointers

A routine that belongs to a class, a *method*, from the [Classes concept][concept-classes], needs a type marked `of object`, as in `TNotify = procedure(const x : integer) of object`.
Such a value holds the method and the object it belongs to.
Libraries use method pointers for *events*, such as a routine to call when a button is clicked.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[ref-fpwiki-anonymous-functions]: https://wiki.freepascal.org/FPC_New_Features_Trunk#Support_for_Function_References_and_Anonymous_Functions
[ref-guide-procedural-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refse17.html
[ref-prog-modeswitch]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu105.html
[ref-rtl-assigned]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/assigned.html
