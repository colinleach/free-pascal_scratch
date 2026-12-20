# Introduction

## Regular Expressions

A *regular expression*, or *regex*, is a pattern that describes a set of strings.
It is used to check whether a string has a certain form, to find parts of a string, or to replace them.

Free Pascal's regular expressions come from the `RegExpr` unit, which comes with the compiler:

```pascal
uses RegExpr;
```

### Patterns

Most characters in a pattern stand for themselves: the pattern `cat` matches the string `'cat'`, anywhere in a longer string.
Some characters have special meanings:

| Pattern | Matches |
| ------- | ------- |
| `.` | any one character |
| `[abc]`, `[a-z]` | one character from a set, or from a range |
| `[^abc]` | one character not in the set |
| `\d` | a digit |
| `\w` | a "word" character: a letter, a digit or `_` |
| `\s` | a space, tab or newline |
| `\D`, `\W`, `\S` | any character that `\d`, `\w` or `\s` does not match |
| `^`, `$` | the start, and the end, of the string |
| `\b` | the edge of a word |
| `(...)` | a group |

For example, `\bcat\b` matches `'a cat sat'`, but not `'concat'`.

A *quantifier* after a character, a set or a group says how many times it may repeat:

| Quantifier | Repeats |
| ---------- | ------- |
| `*` | 0 or more times |
| `+` | 1 or more times |
| `?` | 0 or 1 time |
| `{3}` | exactly 3 times |
| `{2,4}`, `{2,}` | 2 to 4 times, or 2 or more |

A vertical bar separates alternatives: `cat|dog` matches `'cat'` or `'dog'`, and `gr(a|e)y` matches `'gray'` or `'grey'`.

To match a special character itself, put a backslash before it: `\.` matches a full stop, and `\(` a bracket.

A Pascal string does not treat the backslash specially, so a pattern is written as it is, without doubling backslashes as some languages need:

```pascal
'^\d{3}-\d{4}$' // a phone number such as '555-0123'
```

Matching is case-sensitive.
`(?i)` at the start of the pattern makes it ignore case.

### Checking and replacing

`ExecRegExpr(pattern, text)` returns `true` if the pattern matches somewhere in the text:

```pascal
ExecRegExpr('\d+', 'room 101')         // => true
ExecRegExpr('^\d+$', 'room 101')       // => false: not only digits
ExecRegExpr('(?i)^hello', 'HELLO you') // => true
```

`ReplaceRegExpr(pattern, text, replacement, useSubstitution)` replaces every match.
When `useSubstitution` is `true`, `$1` to `$9` in the replacement stand for what the first to ninth group matched, and `$0` for the whole match:

```pascal
ReplaceRegExpr('\d', 'a1b2', '#', false)                 // => 'a#b#'
ReplaceRegExpr('(\w+)@(\w+)', 'joe@home', '$2: $1', true) // => 'home: joe'
```

### `TRegExpr`

To go through the matches one at a time, or to see what each group matched, create a `TRegExpr` object, from the [Classes concept][concept-classes], and free it afterwards:

```pascal
var
  re : TRegExpr;
begin
  re := TRegExpr.Create('\d+');
  try
    if re.Exec('12 apples and 345 pears') then
      repeat
        writeln(re.Match[0]);
      until not re.ExecNext;
  finally
    re.Free;
  end;
end;
// prints 12, then 345
```

- `Exec(text)` looks for the first match, and returns `true` if there is one.
- `ExecNext` looks for the next match after it, and returns `false` when there are no more.
- `Match[0]` is the text of the match, and `Match[1]`, `Match[2]` and so on are what its groups matched.

A pattern that is not valid, such as `'('`, raises the exception `ERegExpr`, as in the [Exceptions concept][concept-exceptions].
It is raised when the pattern is first used, by `Exec`, `ExecRegExpr` or `ReplaceRegExpr`, not when the object is created.

The `RegExpr` of Free Pascal 3.2.2 does not support some features of other regex engines, such as named groups `(?<name>...)`, lookahead `(?=...)` and lookbehind `(?<=...)`.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
