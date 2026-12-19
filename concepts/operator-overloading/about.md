# About

## Operators for new types

Operators such as `=` and `+` work on numbers and strings, but not on records.
Comparing two records with `=`, as the [Records concept][concept-records] shows, is the compile error `Operator is not overloaded`.
[*Operator overloading*][ref-guide-operator-overloading] gives an operator a meaning for a new type, so that code using the type reads like arithmetic.

C++, C#, Python and Rust also let a program define operators for its own types.
C, Go, Java and JavaScript do not: there, such operations are written as functions or methods, such as `a.add(b)`.

## Declaring an operator

An [operator declaration][ref-guide-operator-declarations] looks like a function's, with `operator` instead of `function`, and the operator's symbol instead of a name:

```pascal
type
  TPoint = record
    x : integer;
    y : integer;
  end;

operator + (const p, q : TPoint) : TPoint;
begin
  result.x := p.x + q.x;
  result.y := p.y + q.y;
end;
```

```pascal
a.x := 1;
a.y := 2;
b.x := 10;
b.y := 20;

(a + b).x // => 11
(a + b).y // => 22
```

- An operator with two operands takes two parameters: the left operand first, then the right one.
- A unary operator, such as `-` in `-p`, takes one parameter.
- The result type comes after the parameters, and the body sets `result`, as a function's does.

Older code, and the Reference Guide, often name the result instead, between the parameters and the result type:

```pascal
operator + (const p, q : TPoint) total : TPoint;
begin
  total.x := p.x + q.x;
  total.y := p.y + q.y;
end;
```

Both forms work in `{$mode ObjFPC}`.

Each use of an operator is a call: `a + b` calls the `+` operator above, with `p` as `a` and `q` as `b`.
Operators keep their usual [precedence][ref-guide-expressions], whatever they do: `a + b * 2` multiplies before it adds, and `a + b = c` adds before it compares.

## Arithmetic operators

The [arithmetic operators][ref-guide-arithmetic-operators] `+`, `-`, `*` and `/` can be overloaded with any parameter and result types:

```pascal
operator - (const p : TPoint) : TPoint;
begin
  result.x := -p.x;
  result.y := -p.y;
end;

operator * (const p : TPoint; const factor : integer) : TPoint;
begin
  result.x := p.x * factor;
  result.y := p.y * factor;
end;
```

```pascal
(-a).x      // => -1
(a * 3).y   // => 6
```

The compiler never swaps the operands, so `3 * a` is a compile error, `Operator is not overloaded: "ShortInt" * "TPoint"`, until an operator with the operands in that order exists.
(`ShortInt` is the smallest integer type, which the compiler gives a small literal such as `3`.)

```pascal
operator * (const factor : integer; const p : TPoint) : TPoint;
begin
  result := p * factor;
end;
```

Writing one order in terms of the other, as here, keeps the two in step.

Like routines in the [Overloading concept][concept-overloading], an operator can have several versions with different parameter types, and the compiler chooses one by the operands.
With the `integer` version above, `a * 2.5` is a compile error; a version that takes a `double` makes it work.

## Comparison operators

The [comparison operators][ref-guide-comparison-operators] `=`, `<>`, `<`, `>`, `<=` and `>=` can be overloaded too, and return a `boolean`:

```pascal
operator = (const p, q : TPoint) : boolean;
begin
  result := (p.x = q.x) and (p.y = q.y);
end;
```

```pascal
a = b  // => false
a <> b // => true
```

The compiler works out only one comparison from another: without its own `<>` operator, `p <> q` is `not (p = q)`.
Every other comparison needs its own operator:

- `<=` is not worked out from `<` and `=`, nor `>=` from `>` and `=`;
- `=` is not worked out from `<>`.

Writing `<=` as `not (p > q)` is tempting, but it is wrong for values that cannot be compared at all, such as amounts of money in different currencies.
For them, `<`, `>` and `<=` should all be false, but `not (p > q)` is true.
Writing it as `(p < q) or (p = q)` follows its meaning.

## Converting with `:=`

The [assignment operator][ref-guide-assignment-operators], `:=`, converts a value of one type into another.
It takes one parameter, the value on the right of the assignment, and its result type is the type on the left:

```pascal
operator := (const p : TPoint) : string;
begin
  result := '(' + IntToStr(p.x) + ', ' + IntToStr(p.y) + ')';
end;
```

```pascal
text := a; // text is a string
text       // => '(1, 2)'
```

The compiler uses it wherever a value of one type is needed and the other is given, so it also converts an argument passed to a parameter of the result type.
It works in one direction only: converting a string into a point would need a second operator, `operator := (const s : string) : TPoint`.

An `explicit` operator converts only where the code asks for it, with a *typecast*: the type's name used like a function, as in `integer(a)`.

```pascal
operator explicit (const p : TPoint) : integer;
begin
  result := p.x + p.y;
end;
```

```pascal
integer(a) // => 3
```

A `:=` operator also allows the typecast, so `string(a)` gives `'(1, 2)'` as well.

## Operators in a unit

In a unit, an operator declared in the `interface` can be used by every unit that uses it.
An operator declared only in the `implementation` can be used only inside that unit.

In a program, an operator that is declared but never used gives a hint, which the track's settings turn into an error.
The hint names the operator by its internal name, as in `Local proc "$equal" is not used` for `=`, or `Local proc "$plus" is not used` for `+`.
In the `implementation` of a unit, an unused operator gives no hint.

## Limits

- Operators on the built-in types cannot be changed: `operator + (const a, b : integer) : integer` is the compile error `Impossible operator overload`.
- `+` and `-` cannot be defined on enumerations.
- Only the operators that the Reference Guide lists can be overloaded, so there is no way to make a new symbol, such as `+++`.
  The list includes `**`, which has no meaning of its own for records, but can be given one, such as raising to a power.

## Operators inside a record

Delphi declares operators inside the record, as `class operator`, which needs `{$modeswitch advancedrecords}` in `{$mode ObjFPC}`:

```pascal
{$modeswitch advancedrecords}

type
  TPoint = record
    x : integer;
    y : integer;
    class operator + (const p, q : TPoint) : TPoint;
  end;

class operator TPoint.+ (const p, q : TPoint) : TPoint;
begin
  result.x := p.x + q.x;
  result.y := p.y + q.y;
end;
```

Both kinds of operator work the same way when used.
This track uses `operator` outside the record, which `{$mode ObjFPC}` supports without a mode switch.

[concept-overloading]: https://exercism.org/tracks/free-pascal/concepts/overloading
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[ref-guide-arithmetic-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refse105.html
[ref-guide-assignment-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refse104.html
[ref-guide-comparison-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refse106.html
[ref-guide-expressions]: https://www.freepascal.org/docs-html/3.2.2/ref/refch12.html
[ref-guide-operator-declarations]: https://www.freepascal.org/docs-html/3.2.2/ref/refse103.html
[ref-guide-operator-overloading]: https://www.freepascal.org/docs-html/3.2.2/ref/refch15.html
