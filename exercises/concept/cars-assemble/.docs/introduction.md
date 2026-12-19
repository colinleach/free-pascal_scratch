# Introduction

## Conditionals

Conditionals choose what a program does next, from the result of a test, usually a comparison.

### Comparison operators

Pascal's comparison operators give a `boolean`, as in the [Booleans concept][concept-booleans]:

| Operator | Meaning                  | Example  | Result  |
| -------- | ------------------------ | -------- | ------- |
| `=`      | equal to                 | `3 = 3`  | `true`  |
| `<>`     | not equal to             | `3 <> 3` | `false` |
| `<`      | less than                | `2 < 3`  | `true`  |
| `<=`     | less than or equal to    | `3 <= 3` | `true`  |
| `>`      | greater than             | `2 > 3`  | `false` |
| `>=`     | greater than or equal to | `2 >= 3` | `false` |

Notice that "equal to" is a single `=`, while assignment is `:=`.

An integer can be compared with a real, as in `2 < 2.5`, which is `true`: the integer is converted, as in the [Numbers concept][concept-numbers].

### Combining comparisons

`and` and `or` are applied *before* comparisons, so each comparison they combine needs parentheses:

```pascal
(speed >= 5) and (speed <= 8)
```

Without them, `speed >= 5 and speed <= 8` would try to work out `5 and speed` first, and the compiler reports an error.

### The `if` statement

An `if` statement runs a statement only when a condition is `true`:

```pascal
if speed > 8 then
  penalty := 100;
```

The condition must be a `boolean`.
Parentheses around it are allowed, but not needed.

An `else` part runs when the condition is `false`, and `else if` tests further conditions in turn:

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

Only the first part whose condition is `true` runs.

When a function's result is set in an `if` statement, end the chain with a plain `else`, so that `result` is set whatever the value.

#### No semicolon before `else`

The whole of `if ... then ... else ...` is one statement, so there is **no semicolon** before `else`.
A semicolon there ends the `if` statement early, and the compiler stops with:

```text
Fatal: Syntax error, ";" expected but "ELSE" found
```

#### Several statements in one branch

`then` and `else` are each followed by a single statement.
To run several statements, group them between `begin` and `end`, which makes a *compound statement*:

```pascal
if speed > 8 then
begin
  penalty := 100;
  warnings := warnings + 1;
end
else
  penalty := 0;
```

Again, there is no semicolon after the `end` that comes before `else`.

[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
