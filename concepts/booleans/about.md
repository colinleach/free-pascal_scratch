# About

## The `boolean` type

[`boolean`][ref-guide-ordinal-types] is Pascal's type for true-or-false values.
It has exactly two values, `true` and `false`:

```pascal
var
  isOpen, isFinished : boolean;
```

```pascal
isOpen := true;
isFinished := false;
```

Pascal ignores case in `true`, `false` and `boolean`, as in every name: `True` and `TRUE` are the same value, and you will often see `Boolean` and `True` in other code.

`boolean` is an *ordinal* type, whose values come in order: `false` comes before `true`.
The [Enums concept][concept-enums] covers ordinal types.

## Boolean operators

Pascal's [boolean operators][ref-guide-boolean-operators] are words, not symbols:

| Operator | Meaning      | Result is `true` when      |
| -------- | ------------ | -------------------------- |
| `not`    | negation     | its operand is `false`     |
| `and`    | conjunction  | both operands are `true`   |
| `or`     | disjunction  | either operand is `true`   |
| `xor`    | exclusive or | exactly one operand is `true` |

```pascal
not true       // => false
true and false // => false
true or false  // => true
true xor true  // => false
```

C, Java and JavaScript write `not`, `and` and `or` as `!`, `&&` and `||`, while Python uses the same words as Pascal.
None of these four has a word for exclusive or, but in all of them `a != b` gives the same result for two booleans.

### Truth table

| `a`     | `b`     | `a and b` | `a or b` | `a xor b` |
| ------- | ------- | --------- | -------- | --------- |
| `false` | `false` | `false`   | `false`  | `false`   |
| `false` | `true`  | `false`   | `true`   | `true`    |
| `true`  | `false` | `false`   | `true`   | `true`    |
| `true`  | `true`  | `true`    | `true`   | `false`   |

## Precedence

Pascal has only four levels of [precedence][ref-guide-expressions], from highest to lowest:

1. `not`, and the other *unary* operators, which have one operand;
2. `and`, with `*`, `div` and `mod`;
3. `or` and `xor`, with `+` and `-`;
4. the comparison operators, such as `=` and `<`.

Operators on the same level are applied from left to right:

```pascal
true or true and false   // => true
(true or true) and false // => false
not false and false      // => false
not (false and false)    // => true
```

The most surprising rule is the last one: comparisons come *after* `and` and `or`.
In C, Java, JavaScript and Python, `a > 0 and b > 0` (with `&&` in the first three) would compare first; in Pascal, it means `a > (0 and b) > 0`, which does not compile.
Put parentheses around each comparison: `(a > 0) and (b > 0)`.
The [Conditionals concept][concept-conditionals] covers comparisons.

Parentheses also make any expression with mixed operators easier to read, even when they are not needed.

## Short-circuit evaluation

By default, Free Pascal evaluates `and` and `or` from left to right, and stops as soon as the result is known.
In `a and b`, if `a` is `false`, the result must be `false`, so `b` is never evaluated.
In `a or b`, if `a` is `true`, `b` is never evaluated.
This is called *short-circuit evaluation*, and C, Java, JavaScript and Python do the same.

It matters when the right-hand side would be slow, or would fail:

```pascal
(count > 0) and (total div count > 10)
```

Here, `total div count` is never evaluated when `count` is `0`, so there is no division by zero.
`div` is whole-number division, from the [Numbers concept][concept-numbers].

`xor` always evaluates both sides, since its result depends on both.

The compiler directive `{$B+}` turns short-circuit evaluation off, so that both sides are always evaluated.
`{$B-}`, the default, turns it back on.
Code rarely needs it.

## Functions with boolean results

A function that answers a yes-or-no question returns a `boolean`:

```pascal
function CanVote(const isAdult : boolean; const isCitizen : boolean) : boolean;
begin
  result := isAdult and isCitizen;
end;
```

```pascal
CanVote(true, false) // => false
```

Assign the boolean expression directly to `result`.
There is no need to test it with `if`, from the [Conditionals concept][concept-conditionals], and assign `true` or `false` in each branch.

A name that reads as a yes-or-no question, such as `isAdult`, `HasKey` or `CanVote`, makes the meaning of a boolean clear.

## Converting booleans

`writeln` prints a boolean in capitals:

```pascal
writeln(true and false); // prints FALSE
```

The [`BoolToStr`][ref-rtl-booltostr] function from `SysUtils` converts a boolean to a string; with `true` as its second argument, it gives `'True'` or `'False'`:

```pascal
BoolToStr(true, true) // => 'True'
```

Without the second argument, it gives `'-1'` for `true` and `'0'` for `false`, which is rarely what you want.

`Ord` gives a boolean's position among the values of its type, `0` for `false` and `1` for `true`:

```pascal
Ord(true) // => 1
```

## `and`, `or`, `xor` and `not` on integers

The same four words also work on integers, where they combine the bits of two numbers: `6 and 3` is `2`.
The [Bitwise Operations concept][concept-bitwise-operations] covers them.
The compiler chooses between the two meanings from the types of the operands.

[concept-bitwise-operations]: https://exercism.org/tracks/free-pascal/concepts/bitwise-operations
[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[ref-guide-boolean-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu46.html
[ref-guide-expressions]: https://www.freepascal.org/docs-html/3.2.2/ref/refch12.html
[ref-guide-ordinal-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu4.html
[ref-rtl-booltostr]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/booltostr.html
