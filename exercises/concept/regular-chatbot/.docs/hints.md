# Hints

## General

- Each task needs the `RegExpr` unit, in a `uses` clause in the `implementation` section.
- Write each pattern in a Pascal string as it is: backslashes do not need doubling.
- If a pattern does not do what you expect, try it on short strings first, one part at a time.

## 1. Check a valid command

- An anchor makes the pattern match only at the start of the string.
- A modifier at the start of the pattern makes it ignore case.
- `\b` matches at the edge of a word, so that `Chatbot` is not just the start of a longer word.
- `ExecRegExpr` gives `true` or `false`.

## 2. Remove encrypted emojis

- `ReplaceRegExpr` replaces every match, here with an empty string.
- An emoji's id has at least one digit: choose the quantifier that needs at least one.

## 3. Check a valid phone number

- Brackets and `+` are special characters in a pattern, so they need a backslash to match themselves.
- `{n}` repeats the character before it exactly `n` times.
- Anchor both ends, so that nothing comes before or after the number.

## 4. Get website links

- A full stop is a special character too.
- A group followed by a quantifier repeats the whole group, such as each word and its full stop.
- A `TRegExpr` object goes through the matches one at a time, with `Exec`, then `ExecNext`; remember to free it, as in the [Classes concept][concept-classes].
- `Match[0]` is the text of the current match.
- Only put the separator between two links, not before the first one.

## 5. Greet the user

- Capture the surname and the first name in two groups.
- With substitution turned on, `ReplaceRegExpr` can put the groups back in a different order.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
