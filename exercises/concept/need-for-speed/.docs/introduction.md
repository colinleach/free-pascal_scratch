# Introduction

## Records

A *record* groups several values, called *fields*, into a single value.
It is much like a `struct` in C or Go, or a class with only data in Python or Java.

### Declaring a record type

A record type is declared in a `type` section, with each field declared like a variable, between `record` and `end`:

```pascal
type
  TPoint = record
    x : integer;
    y : integer;
  end;
```

A variable of the type is declared like any other:

```pascal
var
  p : TPoint;
```

### Fields

A dot picks out a field, which can be read or changed like a variable:

```pascal
p.x := 3;
p.y := 4;
p.x + p.y // => 7
```

The compiler does not check that every field has been set: a field that has not been given a value holds whatever value happens to be in memory.
`Default(TPoint)` gives a record of the type with every number field 0 and every `boolean` field `false`, which makes a safe start:

```pascal
p := Default(TPoint);
p.x // => 0
```

### Records are values

Assigning a record copies all its fields.
The copy is a separate value, so changing one does not change the other:

```pascal
p.x := 3;
q := p;
q.x := 10;
p.x // => 3
```

### Records and routines

A function can return a record, by setting every field of `result`; the compiler does not check that it does:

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

A `const` parameter, as in the [Procedures concept][concept-procedures], lets a routine read a record's fields.
A `var` parameter lets it change the caller's record:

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

A local variable passed to a `var` parameter must have been given a value first: otherwise the compiler gives a hint, `Local variable "p" does not seem to be initialized` (or `Variable "p" ...` for a variable of the main program), which the track's settings turn into an error.
`Default` is an easy way to give it one.

### Comparing records

`=` does not work on records: `p = q` is a compile error, `Operator is not overloaded`.
To compare two records, compare their fields:

```pascal
(p.x = q.x) and (p.y = q.y) // => true if p and q are the same point
```

`writeln` cannot write a whole record either, only its fields.

[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
