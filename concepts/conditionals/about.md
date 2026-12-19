# About

Conditionals choose what a program does next, from the result of a test, usually a comparison.

## Comparison operators

Pascal's [comparison operators][ref-guide-relational-operators] give a `boolean`, as in the [Booleans concept][concept-booleans]:

| Operator | Meaning                  | Example  | Result  |
| -------- | ------------------------ | -------- | ------- |
| `=`      | equal to                 | `3 = 3`  | `true`  |
| `<>`     | not equal to             | `3 <> 3` | `false` |
| `<`      | less than                | `2 < 3`  | `true`  |
| `<=`     | less than or equal to    | `3 <= 3` | `true`  |
| `>`      | greater than             | `2 > 3`  | `false` |
| `>=`     | greater than or equal to | `2 >= 3` | `false` |

"Equal to" is a single `=`, and "not equal to" is `<>`, where C, Java, JavaScript and Python use `==` and `!=`.
Assignment is `:=`, so the two cannot be confused: `if count := 3 then` is a syntax error.

### Comparing different types

An integer can be compared with a real: the integer is converted to a real first, as in the [Numbers concept][concept-numbers].

```pascal
2 < 2.5  // => true
3 = 3.0  // => true
```

Booleans can be compared too, with `false` coming before `true`, so `false < true` is `true`.
Characters, strings and other types have their own order, covered in the [Chars concept][concept-chars] and the [Strings concept][concept-strings].

### Comparing reals

Real numbers are usually approximations, so two calculations that should give the same answer may differ in their last digits:

```pascal
var
  a, b : double;
```

```pascal
a := 0.1;
b := 0.2;
a + b = 0.3                // => false
Abs(a + b - 0.3) < 1e-9    // => true
```

To test whether two reals are equal, check that their difference is tiny, as the second line does.
The `Math` unit's [`SameValue`][ref-rtl-samevalue] does the same.

## Combining comparisons

Comparisons are combined with `and`, `or` and `not`.
These are applied *before* comparisons, as the [Booleans concept][concept-booleans] explains, so each comparison needs parentheses:

```pascal
(speed >= 5) and (speed <= 8)
```

Without them, in `speed >= 5 and speed <= 8`, the `and` is applied first, to `5 and speed`, leaving comparisons that do not fit together.
The compiler rejects it with a confusing message:

```text
Error: Incompatible types: got "Boolean" expected "Int64"
```

C, Java, JavaScript and Python apply comparisons first, so this is a common mistake for programmers coming from those languages.

### Booleans need no comparison

A `boolean` can be used as a condition directly.
Write `if isOpen then`, not `if isOpen = true then`, and `if not isOpen then`, not `if isOpen = false then`.

In the same way, a function that returns a `boolean` can assign a comparison to its result directly, rather than using an `if`:

```pascal
result := speed > 8;
```

## The `if` statement

The [`if` statement][ref-guide-if] runs a statement only when a condition is `true`:

```pascal
if speed > 8 then
  penalty := 100;
```

The condition must be a `boolean`.
If `count` is an `integer`, `if count then` is a compile error, although C, JavaScript and Python would accept it.
Parentheses around the condition are allowed, but not needed.

### `else` and `else if`

An `else` part runs when the condition is `false`:

```pascal
if count mod 2 = 0 then
  parity := 0
else
  parity := 1;
```

Pascal has no separate `elseif` keyword.
An `else if` chain is an `if` statement inside the `else` part of another, which tests the conditions in turn:

```pascal
function FuelUse(const speed : integer) : double;
begin
  if speed = 0 then
    result := 0.0
  else if speed <= 4 then
    result := 1.5
  else
    result := 2.5;
end;
```

```pascal
FuelUse(0) // => 0.0
FuelUse(4) // => 1.5
FuelUse(7) // => 2.5
```

Only the first part whose condition is `true` runs, so a later condition can rely on the earlier ones being `false`: the second test above need not check that `speed` is not 0.

When the choice depends on the value of a single integer or character, a `case` statement, from the [Case Statements concept][concept-case-statements], is often clearer than a long chain.

### No semicolon before `else`

In Pascal, a semicolon *separates* statements rather than ending each one.
The whole of `if ... then ... else ...` is one statement, so there is **no semicolon** before `else`.
A semicolon there ends the `if` statement early, and the compiler stops with:

```text
Fatal: Syntax error, ";" expected but "ELSE" found
```

## Compound statements

`then` and `else` are each followed by a single statement.
To run several statements, group them between `begin` and `end`, which makes a [*compound statement*][ref-guide-compound]:

```pascal
if speed > 8 then
begin
  penalty := 100;
  warnings := warnings + 1;
end
else
  penalty := 0;
```

There is no semicolon after the `end` that comes before `else`, for the same reason as above.

Without `begin` and `end`, only the first statement belongs to the `if`, whatever the indentation says:

```pascal
count := 3;
if count > 5 then
  count := 10;
  count := count + 1; // always runs
// count is now 4
```

Some programmers use `begin` and `end` around every branch, even a single statement, so that adding a statement later cannot cause this mistake.

### Which `if` an `else` belongs to

When one `if` is inside another, an `else` belongs to the nearest `if` that does not already have one:

```pascal
result := 0;
if x > 0 then
  if x > 10 then
    result := 2
  else
    result := 1; // runs when x is from 1 to 10, but not when x is 0 or less
```

Use `begin` and `end` around the inner `if` to attach the `else` to the outer one instead.

## Setting the result on every path

A function's `result` should be set on every path through the function.
If it ends with an `if` that has no `else`, and every condition is `false`, `result` is never set, and the function returns whatever value happens to be there.
The compiler does not always warn about this, so make sure the last branch is an `else`, or set `result` before the `if`.

## No conditional expression

Free Pascal 3.2.2 has no conditional expression, such as `condition ? a : b` in C, Java and JavaScript, or `a if condition else b` in Python.
Use an `if` statement instead.

The [`Math`][ref-rtl-math] unit's `IfThen` function chooses between two numbers, as in `IfThen(x > y, x, y)`, but unlike a conditional expression it always works out both values first.

[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-compound]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu55.html
[ref-guide-if]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu57.html
[ref-guide-relational-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu50.html
[ref-rtl-math]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/index.html
[ref-rtl-samevalue]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/samevalue.html
