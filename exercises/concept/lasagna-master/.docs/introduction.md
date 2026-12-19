# Introduction

## Procedures

### Procedures

A *procedure* is a routine that returns no value.
It is declared like a function, but with `procedure` and without a result type:

```pascal
procedure Greet(const name : string);
begin
  writeln('Hello, ', name);
end;
```

A call to a procedure is a statement on its own, as in `Greet('Ada');`.
It cannot be used as a value: `x := Greet('Ada')` is a compile error.

Procedures are useful for routines that do something rather than compute a value, and for routines that pass back results through their parameters.

### Parameter modes

A parameter's *mode*, the word before its name, says what the routine may do with it.

#### `const` parameters

A `const` parameter, as in every routine so far, is a value that the routine reads but cannot change.

#### `var` parameters

A `var` parameter refers to the caller's variable itself, so the routine can read it and change it:

```pascal
procedure Swap(var x, y : integer);
var
  temp : integer;
begin
  temp := x;
  x := y;
  y := temp;
end;
```

```pascal
a := 1;
b := 2;
Swap(a, b);
a // => 2
b // => 1
```

The argument for a `var` parameter must be a variable: `Swap(a, 3)` is a compile error, `Variable identifier expected`.

#### `out` parameters

An `out` parameter is like a `var` parameter, but the routine only sets it, and does not read the value it had before.
It lets a routine pass back several results:

```pascal
procedure DivMod(const n, d : integer; out quotient, remainder : integer);
begin
  quotient := n div d;
  remainder := n mod d;
end;
```

```pascal
DivMod(7, 2, q, r);
q // => 3
r // => 1
```

Reading an `out` parameter before setting it is a compiler warning, which the track's settings turn into an error.

#### Value parameters

A parameter with no mode is a *value parameter*: the routine gets its own copy of the argument, and can change the copy without changing the caller's variable.
Most parameters are `const`, which is clearer and can be faster.

### Arrays as parameters

An open array parameter, from the [Arrays concept][concept-arrays], can be `var` or `out` too.
A `var` or `out` open array refers to the caller's array: the routine can change its values, but not its length.

```pascal
procedure SetLast(var items : array of string; const item : string);
begin
  items[High(items)] := item;
end;
```

### Leaving a routine early

`exit` leaves a procedure or function at once.
In a function, `exit(value)` sets the result and leaves:

```pascal
function Sign(const n : integer) : integer;
begin
  if n < 0 then
    exit(-1);
  if n = 0 then
    exit(0);
  result := 1;
end;
```

### Unused parameters

The track's settings make every hint an error, and a parameter that a routine never uses gives the hint `Parameter "x" not used`.
Every parameter must be used, whatever its mode: an `out` parameter must be set.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
