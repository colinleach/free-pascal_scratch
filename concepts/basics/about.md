# About

[Pascal][wiki-pascal] was designed by [Niklaus Wirth][wiki-wirth], and published in 1970.
It was meant for teaching clear, structured programming, and became one of the most widely used languages of the 1980s, through Turbo Pascal and then Delphi.
Its descendant, Object Pascal, adds classes, exceptions and much more.

[Free Pascal][web-fpc] is an open-source compiler for Pascal and Object Pascal, which runs on many systems.
It understands several dialects of the language, chosen by a *mode*.
This track uses Free Pascal 3.2.2, in its own Object Pascal mode, `ObjFPC`.

In this syllabus, `// =>` in a code example shows the value of an expression.

## Programs and units

A Pascal application has one main [program][ref-guide-programs], where execution starts, and usually some [units][ref-guide-units].
A *unit* is a named collection of constants, types, functions and more, which a program, or another unit, makes available with `uses`:

```pascal
unit Geometry;

{$mode ObjFPC}{$H+}

interface

function Perimeter(const length : integer) : integer;

implementation

const
  Sides = 4;

function Perimeter(const length : integer) : integer;
begin
  result := Sides * length;
end;

end.
```

```pascal
program Main;

{$mode ObjFPC}{$H+}

uses Geometry;

begin
  writeln(Perimeter(3)); // prints 12
end.
```

`writeln` prints its arguments, then starts a new line.
The tests on this track never ask you to print anything.

On this track, your solution is a unit, and the tests are another unit that uses it.

A unit has two main sections:

- `interface` lists what other code may use: the headings of functions, and any constants and types.
- `implementation` contains the code of those functions, and anything else the unit needs only for itself, such as helper functions and constants.
  Nothing declared only in the `implementation` section can be seen from outside the unit.

A unit can have its own `uses` line in either section.
On this track, the stubs have `uses SysUtils;` in the `implementation` section: [SysUtils][ref-rtl-sysutils] is a unit that comes with Free Pascal, with many useful functions.

The unit's name must match its file name: `Geometry` lives in `Geometry.pas`.
The unit ends with `end.`, with a full stop, and the compiler ignores anything after it.

### The mode line

`{$mode ObjFPC}{$H+}` looks like a comment, but a comment starting with `{$` is a *compiler directive*, an instruction to the compiler.
`{$mode ObjFPC}` chooses Free Pascal's Object Pascal dialect, in which `integer` is a 32-bit number, and `{$H+}` lets strings grow as long as needed, rather than stopping at 255 characters.
Every unit on this track starts with both.

## Functions

A [function][ref-guide-functions] takes some parameters and returns a result:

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

- The heading gives the function's name, its parameters, each with its type, and, after the parentheses, the type of its result.
- Parameters are separated by semicolons.
  Parameters of the same type can share one declaration, as in `const length, gap : integer`.
- `outerLength` is a *local variable*, which exists only while the function runs.
- The function's statements go between `begin` and `end;`.
- Its result is the value of [`result`][ref-guide-function-results] when the function ends.

When a function is called, its arguments are separated by commas: `FrameLength(3, 1)`.
A function with no parameters, declared as `function DefaultLength : integer;`, is called by its name alone, as in `DefaultLength`, though `DefaultLength()` also works.

### Assigning to the function's name

Older Pascal has no `result` variable: a function's result is assigned to its own name instead.

```pascal
function Perimeter(const length : integer) : integer;
begin
  Perimeter := 4 * length;
end;
```

Free Pascal accepts this too, and you will see it in older code.
`result` is clearer, and is the usual style in Object Pascal.

Unlike `return` in C, Java or Python, assigning to `result` does not end the function: the statements after it still run.
The [Procedures concept][concept-procedures] covers `exit`, which does end it.

### Parameters

`const` before a parameter says that the function does not change it, and the compiler stops any attempt to:

```text
Error: Can't assign values to const variable
```

Without `const`, a parameter is a copy of the argument, which the function may change without affecting the caller.
It is clearer, and sometimes faster, to use `const` for parameters that the function only reads, as this track does.
The [Procedures concept][concept-procedures] covers parameters that let a routine change the caller's variables.

### Order of declarations

A function declared in the `interface` section can be called from anywhere in the `implementation` section.
A helper function declared only in the `implementation` section must come before the code that calls it.

## Variables

Pascal is statically typed: each variable has a fixed type, and must be [declared][ref-guide-variables] before the `begin` of the function that uses it, in a `var` section:

```pascal
var
  width : integer;
  height, depth : integer;
```

Assignment uses `:=`, and is a statement, not an expression.
`=` is the comparison of the [Conditionals concept][concept-conditionals], not assignment.

```pascal
width := 10;
```

A local variable has no useful value until you assign one.
The compiler warns about a variable that it can see being used before any assignment:

```text
Warning: Local variable "width" does not seem to be initialized
```

## Constants

A [constant][ref-guide-constants] is declared in a `const` section, and its value is worked out when the program is compiled.
The section can be in the unit, outside any function, or in a function, before its `begin`:

```pascal
const
  Sides = 4;
  Corners = 2 * Sides; // => 8
```

Trying to change a constant is a compile error.
So, on this track, is a constant in the `implementation` section, or in a function, that nothing uses: the compiler gives a hint, `Local const "Sides" is not used`, which the track treats as an error.
A constant in the `interface` section can be used by other units, while one in the `implementation` section is private to the unit.

## Integers

`integer` is the type of whole numbers, such as `42` and `-7`.
In ObjFPC mode it has 32 bits, so it holds values from -2147483648 to 2147483647.
The [Integer Types concept][concept-integer-types] covers the other integer types, which are larger or smaller.

### Arithmetic

| Operator | Meaning        | Example | Result |
| -------- | -------------- | ------- | ------ |
| `+`      | addition       | `2 + 3` | 5      |
| `-`      | subtraction    | `2 - 3` | -1     |
| `*`      | multiplication | `2 * 3` | 6      |

Multiplication comes before addition and subtraction, and parentheses change the order:

```pascal
2 + 3 * 4   // => 14
(2 + 3) * 4 // => 20
```

Pascal has two kinds of division: `div` for whole numbers, and `/`, whose result always has a decimal point.
The [Numbers concept][concept-numbers] covers both.

On this track, the compiler adds *range checks*: storing a value that does not fit in its variable raises an error, which fails the test, rather than giving a wrong answer.

## Comments

Free Pascal has three kinds of [comment][ref-guide-comments]:

```pascal
// runs to the end of the line
{ can run over
  several lines }
(* can also run over
   several lines *)
```

Braces that start with `{$`, as in `{$mode ObjFPC}`, do not hold a comment but a compiler directive.

## Names

An [identifier][ref-guide-identifiers], the name of a function, variable, constant or anything else, starts with a letter or an underscore, followed by letters, digits and underscores.
Pascal ignores case, so `Perimeter`, `perimeter` and `PERIMETER` are the same name.

*Reserved words*, such as `begin`, `end`, `function`, `var`, `const`, `div` and `string`, cannot be used as names.

By convention, Free Pascal code uses:

- PascalCase, with each word starting with a capital letter, for functions, constants and types, as in `FrameLength`;
- camelCase, starting with a small letter, for local variables and parameters, as in `outerLength`;
- lowercase for reserved words, as in `begin` and `end`.

The compiler does not enforce any of these.

## Layout

- A semicolon ends each statement and declaration.
  Strictly, it *separates* statements, so the one before `end` may be left out, but it does no harm.
- Line breaks and indentation are ignored by the compiler.
  Two spaces per level is usual, and this track uses two.

## Compiler messages

The compiler reports errors, and also warnings, notes and hints.
An *error* stops the compile, so no tests run until you have fixed it.
Fix the first error first, since it may be the cause of the others.

Warnings, notes and hints normally do not stop the compile, but they often point to a mistake.
On this track, the compiler is told to treat every one of them as an error.
For example, `Hint: Parameter "gap" not used` stops the compile until the function uses `gap`.

## Placeholders in the exercises

The exercise stubs give each function a placeholder:

```pascal
raise ENotImplemented.Create('Please implement your solution.'); result := length;
```

The `raise` statement stops the function with an *exception*, an error that the tests report; the [Exceptions concept][concept-exceptions] covers them.
The assignment after it does nothing useful: it only stops the compiler from complaining about an unused parameter, or a result that is never set.
Replace the whole line with your own code.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-integer-types]: https://exercism.org/tracks/free-pascal/concepts/integer-types
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-comments]: https://www.freepascal.org/docs-html/3.2.2/ref/refse2.html
[ref-guide-constants]: https://www.freepascal.org/docs-html/3.2.2/ref/refse9.html
[ref-guide-function-results]: https://www.freepascal.org/docs-html/3.2.2/ref/refse94.html
[ref-guide-functions]: https://www.freepascal.org/docs-html/3.2.2/ref/refse93.html
[ref-guide-identifiers]: https://www.freepascal.org/docs-html/3.2.2/ref/refse4.html
[ref-guide-programs]: https://www.freepascal.org/docs-html/3.2.2/ref/refse111.html
[ref-guide-units]: https://www.freepascal.org/docs-html/3.2.2/ref/refse112.html
[ref-guide-variables]: https://www.freepascal.org/docs-html/3.2.2/ref/refse22.html
[ref-rtl-sysutils]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/index.html
[web-fpc]: https://www.freepascal.org/
[wiki-pascal]: https://en.wikipedia.org/wiki/Pascal_(programming_language)
[wiki-wirth]: https://en.wikipedia.org/wiki/Niklaus_Wirth
