# Introduction

## Operator Overloading

Operators such as `=` and `+` work on numbers and strings, but not on records: comparing two records with `=` is a compile error.
*Operator overloading* gives an operator a meaning for a new type.

### Declaring an operator

An operator is declared like a function, with `operator` instead of `function`, and the operator's symbol instead of a name.
These give `+` and `=` a meaning for the `TPoint` record from the [Records concept][concept-records]:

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

operator = (const p, q : TPoint) : boolean;
begin
  result := (p.x = q.x) and (p.y = q.y);
end;
```

```pascal
a.x := 1; // a and b are TPoint variables
a.y := 2;
b.x := 10;
b.y := 20;

(a + b).x     // => 11
a + b = b + a // => true
```

An operator with two operands takes two parameters: the left operand first, then the right one.
As in a function, the body sets `result`, whose type comes after the parameters.
Every use of the operator calls this body, so `a + b` is a call to the `+` operator with `a` and `b`.
Operators keep their usual precedence: `a + b = b + a` adds before it compares, and `a + b * 2` would multiply before it adds.

Arithmetic operators, such as `+`, `-`, `*` and `/`, can return any type.
Comparison operators, such as `=`, `<` and `>`, return a `boolean`.

### One operator for each case

The compiler does not combine operators, or swap their operands:

- `<>` is the one exception: without its own operator, `p <> q` is `not (p = q)`.
- `<=` is not worked out from `<` and `=`, nor `>=` from `>` and `=`: each needs its own operator.
- `p * 2` and `2 * p` are different operators, since their operands come in a different order.
  Each order that should work needs its own operator.

An operator can have several versions, with different parameter types, as overloaded routines from the [Overloading concept][concept-overloading] do:

```pascal
operator * (const p : TPoint; const factor : integer) : TPoint;
begin
  result.x := p.x * factor;
  result.y := p.y * factor;
end;

operator * (const factor : integer; const p : TPoint) : TPoint;
begin
  result := p * factor;
end;
```

```pascal
(a * 3).y // => 6
(3 * a).y // => 6
```

The second version calls the first, which is often the simplest way to write the other order.

### Converting with `:=`

The *assignment operator*, `:=`, converts a value of one type into another.
It takes one parameter, the value on the right of an assignment, and its result type is the type on the left:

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

The compiler also uses it to pass a value to a parameter of the result type: with the operator above, a point can be passed to a routine whose parameter is a `string`.

### Operators in a unit

In a unit, an operator declared in the `interface` can be used by any unit that uses it.
An operator declared only in the `implementation` can be used only inside that unit.

[concept-overloading]: https://exercism.org/tracks/free-pascal/concepts/overloading
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
