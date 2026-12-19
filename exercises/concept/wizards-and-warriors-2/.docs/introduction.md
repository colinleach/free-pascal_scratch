# Introduction

## Overloading

Two or more routines can have the same name, as long as their parameter lists differ.
They are *overloaded*, and the compiler chooses which one to call by looking at the arguments:

```pascal
function Describe(const n : integer) : string; overload;
begin
  result := 'the number ' + IntToStr(n);
end;

function Describe(const s : string) : string; overload;
begin
  result := 'the word ' + s;
end;
```

```pascal
Describe(42)    // => 'the number 42'
Describe('owl') // => 'the word owl'
```

Each version is a separate routine, with its own body.
Overloading lets one name stand for the same job done on different kinds of value, instead of names such as `DescribeNumber` and `DescribeWord`.

### The `overload` directive

The word `overload` after a heading marks a routine as overloaded.
In `{$mode ObjFPC}`, routines in the same unit can be overloaded without it.
It is needed to overload a routine from another unit, and in some other modes, so this track writes it on every version.

In a unit, write `overload` in the `interface`.
The heading in the `implementation` can repeat it or leave it out.

### What must differ

Each version must differ from the others in the number of its parameters, or in the type of at least one of them.
These versions of `Describe` take the `TPoint` record from the [Records concept][concept-records], the `TLogLevel` enumeration from the [Enums concept][concept-enums], and two integers:

```pascal
function Describe(const p : TPoint) : string; overload;        // a record
function Describe(const level : TLogLevel) : string; overload; // an enumeration
function Describe(const x, y : integer) : string; overload;    // two parameters
```

Records and enumerations never convert into other types by themselves, so they make clear overloads.

Neither the names of the parameters nor their modes (`const`, `var` or `out`) count.
`procedure Bump(const n : integer)` and `procedure Bump(var n : integer)` cannot both be declared: the second is the compile error `overloaded functions have the same parameter list`.

The result type does not count either: two versions must differ in their parameters, not only in what they return.
The compiler does not always report two versions that differ only in their result type, but every call then goes to the first one declared.

### How the compiler chooses

The compiler picks the version whose parameters match the arguments best.
A version whose parameter types are exactly those of the arguments wins over one that needs a conversion:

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

If no version fits, the call is a compile error, such as `Incompatible type for arg no. 1`, followed by a list of every version the compiler found, each on a line starting `Found declaration:`.
If two versions fit equally well, the call is the compile error `Can't determine which overloaded function to call`.

### One version can call another

An overloaded version is an ordinary routine, so it can call the other versions:

```pascal
function Describe(const p : TPoint) : string; overload;
begin
  result := Describe(p.x) + ' and ' + Describe(p.y);
end;
```

```pascal
Describe(p) // => 'the number 1 and the number 2', if p.x is 1 and p.y is 2
```

### Overloads and default parameters

A default parameter, from the [Default Parameters concept][concept-default-parameters], also lets a call leave out an argument.
Mixing the two can make a call ambiguous:

```pascal
function Area(const width : integer) : integer; overload;
function Area(const width : integer; const height : integer = 1) : integer; overload;
```

Both declarations compile, and `Area(3, 4)` calls the second one.
But `Area(3)` fits both, so it is the compile error `Can't determine which overloaded function to call`.
Give each call only one way to match: either a second version, or a default, but not both.

[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[concept-default-parameters]: https://exercism.org/tracks/free-pascal/concepts/default-parameters
