# About

A [*record*][ref-guide-record-types] groups several values, called *fields*, into a single value.
It is much like a `struct` in C or Go, or a class with only data in Python or Java.

Records keep values that belong together in one place: a point's two coordinates, a car's speed and battery, or a person's name and age.
A function can then take and return one record instead of several separate values.

## Declaring a record type

A record type is declared in a `type` section, with each field declared like a variable, between `record` and `end`:

```pascal
type
  TPoint = record
    x : integer;
    y : integer;
  end;
```

Fields of the same type can share a declaration, as in `x, y : integer;`.
A field can be of any type: a number, a `boolean`, a string, an array, or another record:

```pascal
type
  TRectangle = record
    topLeft, bottomRight : TPoint;
  end;
```

By convention, the names of record types start with `T`, as other type names do.

## Fields

A dot picks out a field, which can be read or changed like a variable:

```pascal
p.x := 3;
p.y := 4;
p.x + p.y // => 7
```

Dots can be chained to reach the fields of a record inside a record, as in `r.bottomRight.y`.
An array of records, from the [Arrays concept][concept-arrays], is indexed first, then the field picked out, as in `points[2].x`.

Naming a field that the record does not have, such as `p.z`, is a compile error: `identifier idents no member "z"`.

### Fields that have not been set

The compiler does not track fields one by one, so it does not check that every field of a record has been set before it is read.
A field that has not been given a value holds whatever value happens to be in memory, and that value can change from one run to the next.

[`Default`][ref-rtl-default] gives a record of the type with every field empty: 0 for numbers, `false` for booleans, `''` for strings, and empty dynamic arrays.

```pascal
p := Default(TPoint);
p.x // => 0
```

Starting from `Default`, then setting the fields that matter, is a safe way to build a record.

The compiler can see when a whole record variable is used before anything has been assigned to it, and gives a hint, as for any other variable.
Passing such a variable to a `var` parameter gives `Local variable "p" does not seem to be initialized`, which the track's settings turn into an error; assigning `Default(TPoint)` first avoids it.

## Records are values

A record variable holds the record itself.
Assigning a record copies all its fields, so the copy is a separate value, and changing one does not change the other:

```pascal
p.x := 3;
q := p;
q.x := 10;
p.x // => 3
```

This is unlike a class instance in Python or Java, or a class from the [Classes concept][concept-classes], where assigning copies a reference and both variables then name the same object.
A record field that holds a string is copied too, but a field that holds a dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays], copies only the reference to the array, which both records then share.

Calling `SetLength` on a dynamic-array field of a record variable that has not been assigned gives the hint `Variable "a" of a managed type does not seem to be initialized`, which the track's settings turn into an error.
Assign `Default(...)` to the record first.

## Records and routines

A function can return a record, by setting the fields of `result`, or by assigning a whole record to it:

```pascal
function MakePoint(const x, y : integer) : TPoint;
begin
  result.x := x;
  result.y := y;
end;
```

```pascal
p := MakePoint(3, 4);
p.y // => 4
```

A record can be passed to a routine in each of the modes from the [Procedures concept][concept-procedures]:

- A `const` parameter lets the routine read the fields, but not change them.
  This is the usual mode, and the compiler can pass a large record without copying it.
- A `var` parameter refers to the caller's record, so the routine can change its fields:

  ```pascal
  procedure MoveRight(var p : TPoint; const steps : integer);
  begin
    p.x := p.x + steps;
  end;
  ```

  ```pascal
  p := MakePoint(3, 4);
  MoveRight(p, 2);
  p.x // => 5
  ```

- An `out` parameter lets the routine set the record, without reading the value it had.
- A value parameter, with no mode, gives the routine its own copy, which it can change without changing the caller's record.

Changing a record through a `var` parameter, and returning a changed copy from a function, are two ways to do the same thing.
`MoveRight(p, 2)` changes `p` itself, while a function `MovedRight(p, 2)` that returns a new record leaves `p` as it was, and the caller decides whether to keep the result.

## Comparing records

`=` and `<>` do not work on records: `p = q` is the compile error `Operator is not overloaded: "TPoint" = "TPoint"`.
To compare two records, compare their fields, usually in a function:

```pascal
function SamePoint(const a, b : TPoint) : boolean;
begin
  result := (a.x = b.x) and (a.y = b.y);
end;
```

The [Operator Overloading concept][concept-operator-overloading] shows how to define `=` for a record type.

`writeln` cannot write a whole record either: `writeln(p)` is the compile error `Can't read or write variables of this type`.
Write its fields instead, as in `writeln(p.x, ', ', p.y)`.

## Record constants

A [typed constant][ref-guide-typed-constants] can be a record, with each field named, followed by a colon and its value, and the fields separated by semicolons:

```pascal
const
  Origin : TPoint = (x: 0; y: 0);
  Corners : array[1..2] of TPoint = ((x: 0; y: 0), (x: 2; y: 3));
```

Every field must be given, in the order of the declaration; leaving one out is the warning `Some fields coming after "x" were not initialized`, which the track's settings turn into an error.

This syntax works only in a constant's declaration: `p := (x: 1; y: 2)` in a statement is a compile error.
In statements, build the record with a function, such as `MakePoint` above.

In `{$mode ObjFPC}`, a typed constant can be changed by an assignment, like a variable, unless the [`{$writeableconst off}`][ref-prog-writeableconst] directive is in force.
Treat such constants as fixed values all the same.

## The `with` statement

The [`with` statement][ref-guide-with] lets a block of code name a record's fields without the record's name:

```pascal
with r.bottomRight do
  writeln(x * y);
```

`with` saves typing, but makes code harder to read: inside it, `x` could be a field of the record or a variable of the same name declared elsewhere, and the field wins without any warning.
Many Pascal programmers avoid it, and this track's examples do not use it.

## Variant records

A record can end with a *variant part*: a `case` on a field, from the [Case Statements concept][concept-case-statements], in which each value has its own fields.
The variants share the same memory, so only the fields of one variant are meaningful at a time:

```pascal
type
  TShapeKind = (skCircle, skRectangle);
  TShape = record
    centre : TPoint;
    case kind : TShapeKind of
      skCircle: (radius : double);
      skRectangle: (width, height : double);
  end;
```

Here `kind`, an enumeration from the [Enums concept][concept-enums], is called the *tag*, and records which variant is in use.
The compiler does not check it: setting `kind` to `skCircle` and reading `width` gives no error, only a meaningless value.
A variant cannot hold a string or a dynamic array.

Variant records are mostly found in older code, and in code that has to match a layout of memory used outside the program.
Classes, from the [Inheritance concept][concept-inheritance], usually model things that come in several kinds more safely.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-inheritance]: https://exercism.org/tracks/free-pascal/concepts/inheritance
[concept-operator-overloading]: https://exercism.org/tracks/free-pascal/concepts/operator-overloading
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-record-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu15.html
[ref-guide-typed-constants]: https://www.freepascal.org/docs-html/3.2.2/ref/refse10.html
[ref-guide-with]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu62.html
[ref-prog-writeableconst]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu42.html
[ref-rtl-default]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/default.html
