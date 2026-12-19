# Hints

## General

- There are four [boolean operators][ref-guide-boolean-operators]: `not`, `and`, `or` and `xor`.
- Several operators can be combined in a single expression.
- Each function can assign a single boolean expression to `result`.

## 1. Check if the 'Fast Attack' option should be shown

- Which operator turns `true` into `false`, and `false` into `true`?

## 2. Check if the 'Spy' option should be shown

- Which operator gives `true` when *either* of its operands is `true`?
- An operator can be used more than once in an expression.

## 3. Check if the 'Signal Prisoner' option should be shown

- Two things must both be true, and one of them is about someone *not* being awake.

## 4. Check if the 'Free Prisoner' option should be shown

- Write one expression for each of the two ways of freeing the prisoner, then combine them.
- `not` is applied first, then `and`, then `or`.
  Parentheses make the meaning of a long expression clearer.

[ref-guide-boolean-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu46.html
