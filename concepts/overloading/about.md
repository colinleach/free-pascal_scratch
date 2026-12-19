# About

## Overloaded routines

Two or more routines can have the same name, as long as their parameter lists differ.
They are [*overloaded*][ref-guide-overloading], and the compiler chooses which one to call by looking at the arguments:

```pascal
function Describe(const n : integer) : string; overload;
begin
  result := 'the number ' + IntToStr(n);
end;

function Describe(const s : string) : string; overload;
begin
  result := 'the word ' + s;
end;

function Describe(const p : TPoint) : string; overload;
begin
  result := 'the point ' + IntToStr(p.x) + ', ' + IntToStr(p.y);
end;
```

```pascal
Describe(42)    // => 'the number 42'
Describe('owl') // => 'the word owl'
Describe(p)     // => 'the point 1, 2', if p.x is 1 and p.y is 2
```

Each version is a separate routine, with its own body, and the choice is made when the program is compiled, not when it runs.
Procedures can be overloaded as well as functions, and a procedure and a function can even share a name, as long as their parameters differ.

C++, Java and C# also have overloading.
C, Go, Python and JavaScript do not: there, routines that do the same job on different kinds of value need different names, or a single routine has to check what it was given.

## The `overload` directive

The [`overload` directive][ref-guide-overload] after a heading marks a routine as overloaded:

```pascal
function Twice(const n : integer) : integer; overload;
function Twice(const s : string) : string; overload;
```

In `{$mode ObjFPC}`, routines in the same unit can be overloaded without it.
It is needed in two cases:

- In `{$mode Delphi}`, every version must have it, or the compile fails with `Not all declarations of "Twice" are declared with OVERLOAD`.
- To overload a routine from another unit.
  Without `overload`, a routine named `Describe` in a program hides every `Describe` in the units it uses, so a call that only those units' versions would fit is a compile error.

Writing it does no harm, so this track writes `overload` on every version.
In a unit, write it in the `interface`; the heading in the `implementation` can repeat it or leave it out.

## What makes versions different

Each version must differ from the others in the number of its parameters, or in the type of at least one of them.

These do not count:

- **The parameters' names.**
  `Area(const w : integer)` and `Area(const width : integer)` have the same parameter list.
- **The parameters' modes.**
  `procedure Bump(const n : integer)` and `procedure Bump(var n : integer)` cannot both be declared: the second is the compile error `overloaded functions have the same parameter list`.
- **The result type.**
  Two versions must differ in their parameters, not only in what they return.
  Beware: Free Pascal 3.2.2 accepts two functions that differ only in their result type without any message, but every call goes to the first one declared, so the second can never be called.

## How the compiler chooses

The compiler looks for the version whose parameters fit the arguments best:

1. Only versions that can take that many arguments are considered.
   A version with a default parameter can take the call with or without that argument.
2. A version whose parameter types are exactly those of the arguments wins.
3. Otherwise, the compiler prefers conversions between related types, such as from one integer type to another.
   A conversion to a different kind of type, such as from an integer to a real, comes last.

The argument for a `var` or `out` parameter must have exactly the parameter's type, with no conversion at all.
If it does not, the compile error is `Call by var for arg no. 1 has to match exactly`.

```pascal
function Half(const n : integer) : integer; overload;
begin
  result := n div 2;
end;

function Half(const x : double) : double; overload;
begin
  result := x / 2;
end;
```

```pascal
Half(7)   // => 3, from the integer version
Half(7.0) // => 3.5, from the double version
```

When a version for each type you expect is declared, every call finds an exact match, and the rules above hardly matter.
Values of an enumeration, from the [Enums concept][concept-enums], or of a record type, from the [Records concept][concept-records], never convert into other types by themselves, so they always pick their own version.

### Surprising choices

The preference for related types can surprise.
With only the `integer` and `double` versions of `Half` above, an `Int64` argument goes to the `integer` version, since both are integers.
That compiles without any message, but a value too big for an `integer` then raises `ERangeError` under the track's settings:

```pascal
big := 5000000000; // an Int64
Half(big)          // ERangeError
```

Declaring an `Int64` version as well gives such a call an exact match.

### When no version fits

If no version fits, the call is a compile error.
The message describes what went wrong, and is followed by a list of the versions the compiler found:

- `Incompatible type for arg no. 1: Got "Boolean", expected "TPoint"`, where an argument fits no version, as in `Describe(true)` with the versions of `Describe` at the top of this page;
- `Wrong number of parameters specified for call to "Describe"`, where no version has that many parameters, as in `Describe(1, 2)`.

The message names only one of the versions it was compared with, so read the list after it: each version is on a line starting `Found declaration:`.

### When two versions fit equally

If two versions fit equally well, the call is the compile error `Can't determine which overloaded function to call`, again followed by the versions that fit:

```pascal
function Mix(const a : integer; const b : double) : double; overload;
function Mix(const a : double; const b : integer) : double; overload;
```

```pascal
Mix(1, 1)   // compile error: each version needs one conversion
Mix(1, 1.0) // => 2.0, from the first version
```

## Overloads and default parameters

A default parameter, from the [Default Parameters concept][concept-default-parameters], also lets one name be called with different numbers of arguments.
Mixing the two can make a call ambiguous:

```pascal
function Area(const width : integer) : integer; overload;
function Area(const width : integer; const height : integer = 1) : integer; overload;
```

Both declarations compile, and `Area(3, 4)` calls the second one.
But `Area(3)` fits both, so it is the compile error `Can't determine which overloaded function to call`.
The compiler does not complain about the declarations, only about the calls, so the clash may not show up until much later.

Give each call only one way to match.
As a rule of thumb:

- use a default parameter when a missing argument has a sensible value, and the routine does the same work either way;
- use overloads when the versions take different types, or do different work.

## Overloading in the RTL

Many routines in the run-time library are overloaded.
[`IntToStr`][ref-rtl-inttostr] has versions for `integer`, `Int64` and `QWord` (an unsigned 64-bit integer), so it converts any integer without losing digits.
[`Max`][ref-rtl-max] and `Min`, from the `Math` unit, which needs `uses Math`, have versions for integers and for reals.

Overloading a routine that the compiler itself provides, such as `Inc` or `Dec`, hides the compiler's own version, which is then no longer available.

## Overloading operators

Operators such as `+` and `=` can also be given versions for new types, such as records.
That is covered by the [Operator Overloading concept][concept-operator-overloading].

[concept-default-parameters]: https://exercism.org/tracks/free-pascal/concepts/default-parameters
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-operator-overloading]: https://exercism.org/tracks/free-pascal/concepts/operator-overloading
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[ref-guide-overload]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu86.html
[ref-guide-overloading]: https://www.freepascal.org/docs-html/3.2.2/ref/refse96.html
[ref-rtl-inttostr]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/inttostr.html
[ref-rtl-max]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/max.html
