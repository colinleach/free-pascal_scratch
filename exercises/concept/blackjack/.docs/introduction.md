# Introduction

## Case Statements

A `case` statement chooses what to do from the value of a single expression.
It is often clearer than a long chain of `if` and `else if`, from the [Conditionals concept][concept-conditionals].

### The `case` statement

The expression after `case` is compared with the *labels*, and the statement after the first label that matches runs.
Here, the days of the week are numbered from 1, Sunday, to 7, Saturday:

```pascal
function DayType(const day : integer) : integer;
begin
  case day of
    1, 7: result := 0;  // a weekend day
    2..6: result := 1;  // a weekday
  else
    result := -1;       // not a day
  end;
end;
```

```pascal
DayType(7)  // => 0
DayType(3)  // => 1
DayType(10) // => -1
```

A label can be:

- a single value, such as `1`;
- a list of values, separated by commas, such as `1, 7`;
- a range, with both ends included, such as `2..6`.

Labels must be constants, and each value can appear in only one label: a value in two labels, even through a range, is a compile error.

The `else` part runs when no label matches.
It is optional, but without it, nothing at all happens for a value that matches no label.
In a function, end with an `else` so that `result` is always set.

Unlike the `else` of an `if` statement, the `else` of a `case` can follow a semicolon, as in the example above.
Keep that semicolon when the last label's statement is an `if`: without it, the `else` would belong to the `if` instead of the `case`.

The `case` statement ends with its own `end;`, even though it has no `begin`.

Only one label's statement runs.
Unlike a `switch` statement in C, Java and JavaScript, there is no falling through to the next label, so no `break` is needed.

### Several statements

Each label is followed by a single statement, so group several statements between `begin` and `end`:

```pascal
case day of
  1, 7:
    begin
      weekends := weekends + 1;
      result := 0;
    end;
  2..6: result := 1;
end;
```

### Strings

Free Pascal also allows `case` on a `string`, from the [Strings concept][concept-strings], with string constants as the labels:

```pascal
case color of
  'red': result := 1;
  'green', 'blue': result := 2;
else
  result := 0;
end;
```

As with `=`, the comparison is case-sensitive: `'Red'` does not match `'red'`.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
