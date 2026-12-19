# Hints

## General

- The [Free Pascal wiki's page on `Char`][ref-fpwiki-char] shows characters in use.
- The tests of tasks 1 to 4 all call `Transform`, so once you have started it, they all run: change it one task at a time, and watch more of them pass.

## 1. Replace hyphens with underscores

- A `Char` can be compared with a character literal, using `=`.
- A `Char` can be used wherever a string is expected, so it can be assigned to `result` as it is.

## 2. Remove white space

- A tab is written as its code, `#9`.

## 3. Convert camelCase to kebab-case

- Characters are compared by their codes, so two comparisons tell you whether a character is between `'A'` and `'Z'`.
- Each lowercase letter's code is 32 more than its capital's: `Ord` and `Chr` convert between a character and its code.
- `+` joins a character to a string.

## 4. Omit digits

- The digits `'0'` to `'9'` have codes in order, like the letters.

## 5. Clean an identifier

- A `for ... in` loop visits each character of a string in turn.
- Start with the empty string, and add the result of `Transform` for each character.

## 6. Check whether an identifier is clean

- Look at each character in turn: a single character that is not allowed makes the whole identifier not clean.
- An empty identifier has no characters to look at, so it is clean.
- `and`, `or` and `not` combine the comparisons, as in the [Booleans concept][concept-booleans]; remember the parentheses around each comparison.

[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[ref-fpwiki-char]: https://wiki.freepascal.org/Char
