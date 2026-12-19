# About

A parameter can have a [*default value*][ref-guide-default-parameters], written after its type with `=`.
A call can then leave the argument out, and the routine gets the default instead:

```pascal
function PreparationTime(const numLayers : integer; const minutesPerLayer : integer = 2) : integer;
begin
  result := numLayers * minutesPerLayer;
end;
```

```pascal
PreparationTime(4, 3) // => 12
PreparationTime(4)    // => 8, with minutesPerLayer = 2
```

Inside the routine, nothing changes: the parameter always has a value, either the argument or the default.
The compiler fills in the default at each call, so the routine cannot tell whether the caller gave the argument or left it out.

## The rules

### Defaults come last

After the first parameter with a default, every parameter must have one too:

```pascal
function F(const a : integer = 1; const b : integer) : integer; // compile error
```

The error is `Default parameter required for "B"`.

### Only `const` and value parameters

Only `const` and value parameters, from the [Procedures concept][concept-procedures], can have defaults.
A `var` or `out` parameter refers to the caller's variable, so there is nothing for a default to stand for: `var x : integer = 1` is the compile error `Default values can only be specified for value, const and constref parameters`.
`constref` is a rarer mode, close to `const`, which this syllabus does not cover.

### Defaults are constants

A default must be a constant expression: a literal, such as `2`, `0.5` or `'normal'`, a constant declared with `const`, or an expression built from them, such as `MinutesPerLayer * 2`.
A variable is not allowed.

An open array parameter cannot have a default, so `const values : array of integer = []` is a syntax error.

### Arguments are left out from the end

A call can leave out arguments only from the end of the list:

```pascal
function Split(const weight : integer; const human : integer = 10; const alien : integer = 10) : integer;
```

```pascal
Split(20, 10, 5) // all three given
Split(20, 5)     // alien is 10
Split(20)        // human and alien are 10
```

There is no way to give `alien` while leaving out `human`: `Split(20, , 5)` is a syntax error.
Free Pascal has no named arguments, unlike Python and Kotlin, so a caller who wants to change a later parameter must give all the earlier ones too.
Put the parameter that callers most often change first among those with defaults.

### No arguments at all

A routine whose parameters all have defaults can be called with no arguments, with or without empty parentheses:

```pascal
function OvenTime(const style : string = 'normal') : integer;
```

```pascal
OvenTime('longer') // style is 'longer'
OvenTime()         // style is 'normal'
OvenTime           // the same as OvenTime()
```

## Defaults in a unit

In a unit, the defaults belong in the `interface`, which is all that other units see.
The heading in the `implementation` can repeat the defaults exactly, or leave them out.
Repeating them with a different value is the compile error `function header doesn't match the previous declaration`.

## Defaults and overloading

[Overloading][concept-overloading] gives several routines the same name, with different parameters.
A default can make two overloads ambiguous: with `F(const n : integer; const m : integer = 2)` and `F(const n : integer)` both declared, the call `F(1)` matches both, and is the compile error `Can't determine which overloaded function to call`.

## When to use a default

A default suits a parameter that has one usual value, which most callers want, such as a standard cooking time.
It keeps the common calls short, while letting other callers choose.

Too many defaults make calls hard to read, since `Split(20, 5)` does not say which parameter the 5 is for.
When the values that callers change are not at the end, a [record][concept-records] of settings, or several routines with different names, may be clearer.

[concept-overloading]: https://exercism.org/tracks/free-pascal/concepts/overloading
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[ref-guide-default-parameters]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu64.html
