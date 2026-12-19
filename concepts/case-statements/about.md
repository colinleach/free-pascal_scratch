# About

A [`case` statement][ref-guide-case] chooses what to do from the value of a single expression, the *selector*.
It is often clearer than a long chain of `if` and `else if`, from the [Conditionals concept][concept-conditionals].

## The `case` statement

The selector is compared with the *labels*, and the statement after the first label that matches runs.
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

The `case` statement ends with its own `end;`, even though it has no `begin`.

### Labels

A label can be:

- a single value, such as `1`;
- a list of values, separated by commas, such as `1, 7`;
- a range, with both ends included, such as `2..6`;
- a mixture of these, such as `1, 3, 10..20`.

The compiler checks the labels:

- Each label must be a constant: `case n of limit:`, where `limit` is a variable, is a compile error, `Constant Expression expected`.
  A constant declared in a `const` section can be used.
- Each value can appear in only one label.
  A value in two labels, even when one of them is a range, as in `1..5` and `3`, is a compile error, `duplicate case label`.

### The `else` part

The `else` part runs when no label matches.
Free Pascal also accepts `otherwise` in its place, as some other Pascal compilers do.

The `else` part is optional.
Without it, nothing happens for a value that matches no label, and the compiler does not warn.
In a function, end with an `else` so that `result` is always set.

Unlike the labels' statements, the `else` part can hold several statements without `begin` and `end`, up to the `end` of the `case`.

### A semicolon before `else`

Unlike the `else` of an `if` statement, the `else` of a `case` can follow a semicolon, and usually does.
The semicolon matters when the last label's statement is an `if`:

```pascal
case n of
  1:
    if isOpen then
      result := 1;  // this semicolon ends the label
else
  result := 9;      // runs only when n is not 1
end;
```

Without that semicolon, the `else` would belong to the `if`, and would run when `n` is 1 and `isOpen` is `false`, which is not what the layout suggests.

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

### No falling through

Only one label's statement runs, and then the `case` statement ends.
There is no need for a `break`, as there is in a `switch` statement in C, Java and JavaScript, where control would otherwise *fall through* into the next label's code.
To run the same code for several values, list them in one label.

## Selector types

The selector must have an ordinal type, or be a string:

- integers, as above;
- characters, as in `case c of 'a'..'z': ...`, from the [Chars concept][concept-chars];
- `boolean`;
- enumerations, from the [Enums concept][concept-enums], where `case` is especially common;
- strings, below.

A real, such as a `double`, cannot be a selector: `case x of`, where `x` is a `double`, is a compile error, `Ordinal or string expression expected`.
To choose by ranges of reals, use an `if` chain.

## Strings

Free Pascal allows `case` on a `string`, from the [Strings concept][concept-strings], with string constants as the labels:

```pascal
case color of
  'red': result := 1;
  'green', 'blue': result := 2;
else
  result := 0;
end;
```

This is a Free Pascal extension: standard Pascal and Delphi allow only ordinal selectors.

As with `=`, the comparison is case-sensitive: `'Red'` does not match `'red'`.
To ignore case, convert the selector first, as in `case LowerCase(color) of`.

String labels can be ranges too, as in `'a'..'m'`, compared in the same order as `<`.
A range of strings is rarely what you want, though, since it also includes every longer string in between, such as `'apple'`.

## `case` or `if`?

Use `case` when the choice depends on the value of a single ordinal expression or string, compared with constants.
Use `if` when the conditions compare different things, compare with variables, or test reals.

[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-case]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu56.html
