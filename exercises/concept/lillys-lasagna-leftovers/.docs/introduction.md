# Introduction

## Default Parameters

A parameter can have a *default value*, written after its type with `=`.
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

### The rules

- Parameters with defaults come last: after the first one with a default, every parameter must have one too.
- Only `const` and value parameters, from the [Procedures concept][concept-procedures], can have defaults; `var` and `out` parameters cannot.
- A default must be a constant, such as `2`, `'normal'` or a constant declared with `const`.
- A call can leave out arguments only from the end: there is no way to give the third argument while leaving out the second.

A routine whose parameters all have defaults can be called with no arguments at all, with or without empty parentheses:

```pascal
function OvenTime(const style : string = 'normal') : integer;
```

```pascal
OvenTime('longer') // style is 'longer'
OvenTime()         // style is 'normal'
OvenTime           // the same as OvenTime()
```

### Defaults in a unit

In a unit, the defaults belong in the `interface`, which is all that other units see.
The heading in the `implementation` can repeat them exactly, or leave them out.

[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
