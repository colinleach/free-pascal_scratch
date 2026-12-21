# Introduction

## Basics

Pascal is a statically typed, compiled programming language, designed in 1970 to teach clear, structured programming.
This track uses Free Pascal, which compiles Pascal and its object-oriented descendant, Object Pascal.

On this track, each solution is a *unit*: a file of functions and constants, which the tests use.

### Units

Here is a small unit that finds the distance around a square, given the length of one side:

```pascal
unit Geometry;

{$mode ObjFPC}{$H+}

interface

function Perimeter(const length : integer) : integer;

implementation

function Perimeter(const length : integer) : integer;
begin
  result := 4 * length;
end;

end.
```

- `unit Geometry;` names the unit.
  The name must match the file name, here `Geometry.pas`.
- `{$mode ObjFPC}{$H+}` is a compiler directive, which tells Free Pascal which dialect of Pascal to accept.
  Every unit on this track starts with it; leave it as it is.
- The `interface` section lists what other code may use: here, the function's first line, its *heading*.
- The `implementation` section contains the function's code.
- The unit ends with `end.`, with a full stop.

### Functions

The heading of a function gives its name, its parameters and the type of its result:

```pascal
function Perimeter(const length : integer) : integer;
```

- `Perimeter` is the function's name, and `length` is its only parameter.
- Each parameter has a type, written after its name and a colon.
  `integer` is a type of whole numbers, such as `42` and `-7`.
- `const` says that the function does not change the parameter.
  Assigning a new value to it is a compile error.
- The type after the parentheses, `: integer`, is the type of the result.

The function's code goes between `begin` and `end;`.
Every function has a variable called `result`, and the value it holds when the function ends is the function's result.
Assigning to `result` does not end the function: any statements after it still run.
`:=` assigns a value to a variable.

To call a function, write its name with the arguments in parentheses:

```pascal
Perimeter(3) // => 12
```

`//` starts a comment, which runs to the end of the line.
In this syllabus, `// =>` in a code example shows the value of an expression.

A function with several parameters separates them with semicolons in its heading, but its arguments with commas when it is called.
Functions can call each other:

```pascal
function FrameLength(const length : integer; const gap : integer) : integer;
var
  outerLength : integer;
begin
  outerLength := length + 2 * gap;
  result := Perimeter(outerLength);
end;
```

```pascal
FrameLength(3, 1) // => 20
```

Parameters of the same type can share one declaration: the heading above can also be written like this, and means the same:

```pascal
function FrameLength(const length, gap : integer) : integer;
```

### Statements

Each statement ends with a semicolon, and statements run in order, from top to bottom.
A statement can run over several lines, and the layout is up to you: this track indents by two spaces.

### Printing

`writeln` prints its arguments, then starts a new line, as in `writeln(Perimeter(3))`, which prints `12`.
It is useful for finding out what your code is doing, but the tests on this track never ask you to print anything.

### Variables

Variables are declared in a `var` section, between a function's heading and its `begin`, each with its type:

```pascal
var
  outerLength : integer;
```

A variable has no useful value until you assign one with `:=`.
You can assign it a new value at any time, but its type never changes.
Using a variable before assigning it a value makes the compiler warn you, and on this track every warning stops the compile.

### Constants

A constant is declared with `const`, outside any function, and its value can never change.
Put it in the `interface` section if other units need it, or in the `implementation` section, before the functions that use it, if only your unit does:

```pascal
const
  Sides = 4;

function Perimeter(const length : integer) : integer;
begin
  result := Sides * length;
end;
```

A constant in the `implementation` section that nothing uses makes the compiler give a hint, which on this track also stops the compile.

### Arithmetic

`+`, `-` and `*` add, subtract and multiply, and parentheses group as you would expect:

```pascal
2 + 3 * 4   // => 14
(2 + 3) * 4 // => 20
```

### Names

Pascal ignores the case of letters in names: `Perimeter`, `perimeter` and `PERIMETER` are the same name.
By convention, names are written in PascalCase, with each word starting with a capital letter, as in `FrameLength`.
Local variables and parameters are often written in camelCase instead, as in `outerLength`.

### Placeholders in the exercises

The exercise files already declare each function you need, with a placeholder like this one in place of its code:

```pascal
function Perimeter(const length : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := length;
end;
```

The `raise` statement stops the function with an error, so that its tests fail; the text in single quotes is a message.
On this track, it also stops the test run, so the tests of later tasks are not reported until you replace it.
The `result := length` after it is only there to keep the compiler quiet: it complains about a parameter that is never used, or a result that is never set.
Replace the whole line with your own code.
The `uses SysUtils;` line near the top of the `implementation` section makes `ENotImplemented` available; it does no harm if you leave it there.
