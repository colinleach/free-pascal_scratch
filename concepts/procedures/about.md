# About

## Procedures

A [*procedure*][ref-guide-procedures] is a routine that returns no value.
It is declared like a function, but with `procedure` and without a result type:

```pascal
procedure Greet(const name : string);
begin
  writeln('Hello, ', name);
end;
```

A procedure with no parameters is declared and called without parentheses, as in `procedure Beep;` and `Beep;`, though `Beep();` also works.

A call to a procedure is a statement on its own, as in `Greet('Ada');`.
It cannot be used as a value: `x := Greet('Ada')` is the compile error `Invalid assignment, procedures return no value`.

Procedures are useful for routines that do something rather than compute a value, such as writing output, and for routines that pass back results through their parameters.
The run-time library has many: `Delete` and `Insert`, from the [Strings concept][concept-strings], and `SetLength`, from the [Dynamic Arrays concept][concept-dynamic-arrays], are procedures that change the variable they are given.

A function's result can also be ignored, by calling it as a statement, as if it were a procedure.
That is allowed in `{$mode ObjFPC}`, but rarely useful.

## Parameter modes

A [parameter's *mode*][ref-guide-parameters], the word before its name, says what the routine may do with it:

| Mode    | The routine gets                  | Can change the caller's variable | The argument must be |
| ------- | --------------------------------- | -------------------------------- | -------------------- |
| `const` | a value it cannot change          | no                               | any expression       |
| (none)  | its own copy, which it can change | no                               | any expression       |
| `var`   | the caller's variable             | yes                              | a variable           |
| `out`   | the caller's variable, to set     | yes                              | a variable           |

Several parameters of the same type and mode can share a declaration, as in `var x, y : integer`; a semicolon separates groups, as in `(const n : integer; out q, r : integer)`.

### `const` parameters

A `const` parameter is a value that the routine reads but cannot change: assigning to it is the compile error `Can't assign values to const variable`.
Most parameters are `const`.
It tells the reader that the routine only reads the value, and lets the compiler pass a large value, such as a string or a static array, without copying it.

`const` protects only the parameter itself.
For a dynamic array, or an instance of a class from the [Classes concept][concept-classes], which the parameter only refers to, the values it refers to can still be changed, as the [Dynamic Arrays concept][concept-dynamic-arrays] shows.

### Value parameters

A parameter with no mode is a *value parameter*: the routine gets its own copy of the argument, and can change the copy without changing the caller's variable.

```pascal
procedure CountDown(n : integer);
begin
  while n > 0 do
  begin
    write(n, ' ');
    n := n - 1;
  end;
end;
```

`CountDown(a)` leaves `a` as it was.
A static array or a string passed by value is copied too, which takes time for a large one.

### `var` parameters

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

The argument for a `var` parameter must be a variable, or something that can be assigned to, such as an element of an array.
`Swap(a, 3)` and `Swap(a, b + 1)` are compile errors: `Variable identifier expected`.

A `var` parameter's type must match the argument's type exactly: an `integer` variable cannot be passed for a `var` parameter of type `Int64`, though it can for a `const` one.
The error is `Call by var for arg no. 1 has to match exactly: Got "LongInt" expected "Int64"`, where `LongInt` is another name for `integer`.

### `out` parameters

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

Reading an `out` parameter before setting it is the warning `Variable "x" does not seem to be initialized`, which the track's settings turn into an error.
For a string or a dynamic array, Free Pascal also empties the caller's variable when the routine starts.

`out` makes the intent clear, but the compiler does not check that every path through the routine sets the parameter.

### Unused parameters

The track's settings make every hint an error, and a parameter that a routine never uses gives the hint `Parameter "x" not used`, whatever its mode.
An `out` parameter that is never set gives the same hint.

## Arrays as parameters

An open array parameter, from the [Arrays concept][concept-arrays], can have any mode.
A `var` or `out` open array refers to the caller's array: the routine can change its values, but not its length.

```pascal
procedure SetLast(var items : array of string; const item : string);
begin
  items[High(items)] := item;
end;
```

To change a dynamic array's length, the parameter must be a `var` parameter of the dynamic array's named type, as in `var cards : TCards`, rather than an open array.

## Leaving a routine early

[`exit`][ref-rtl-exit] leaves a procedure or function at once, and with it any loop it is in.
In a function, `exit(value)` sets the result and leaves, which is the same as `result := value; exit;`:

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

In a procedure, `exit` takes no value: `exit(1)` is the compile error `Procedures cannot return a value`.

`exit` is a good way to handle special cases at the start of a routine, before the main work.
`exit(value)` works like `return value` in C, Java and Python.
A bare `exit` in a function leaves `result` with whatever value it already had.

## Local routines

A routine can declare its own routines, before its `begin`, beside its local variables.
A local routine can be called only from inside the routine that declares it:

```pascal
function SumOfSquares(const n : integer) : integer;

  function Square(const x : integer) : integer;
  begin
    result := x * x;
  end;

var
  i : integer;
begin
  result := 0;
  for i := 1 to n do
    result := result + Square(i);
end;
```

```pascal
SumOfSquares(3) // => 14
```

A local routine can also read and change the enclosing routine's parameters and the local variables declared before it.
It keeps a helper close to the only place it is used, without adding it to the unit.

## Declaring before use

A routine must be declared before the code that calls it.
In a unit, every routine declared in the `interface` can be called anywhere in the `implementation`.
A routine declared only in the `implementation` must come before its callers, or be announced earlier with a [`forward` declaration][ref-guide-forward]: its heading followed by `forward;`.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-forward]: https://www.freepascal.org/docs-html/3.2.2/ref/refse97.html
[ref-guide-parameters]: https://www.freepascal.org/docs-html/3.2.2/ref/refse95.html
[ref-guide-procedures]: https://www.freepascal.org/docs-html/3.2.2/ref/refse92.html
[ref-rtl-exit]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/exit.html
