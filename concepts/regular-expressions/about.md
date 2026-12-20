# About

A [*regular expression*][wiki-regex], or *regex*, is a pattern that describes a set of strings.
Regular expressions check whether a string has a certain form, find parts of it, and replace them.

Free Pascal's regular expressions come from the `RegExpr` unit, which comes with the compiler.
Its main class is `TRegExpr`, written by Andrey Sorokin, and it supports [a subset of Perl's regular expressions][web-tregexpr-syntax].
The [Free Pascal wiki][ref-fpwiki-regex-packages] describes it, and the other, older engines in the same package.

```pascal
uses RegExpr;
```

## Pattern syntax

### Characters and sets

| Pattern | Matches |
| ------- | ------- |
| `a`, `7`, `-` | the character itself |
| `.` | any one character, including a newline (see Modifiers, below) |
| `[abc]`, `[a-z0-9]` | one character from a set, or from ranges |
| `[^abc]` | one character not in the set |
| `\d` / `\D` | a digit / anything else |
| `\w` / `\W` | a letter, digit or `_` / anything else |
| `\s` / `\S` | a space, tab, newline or other white space / anything else |
| `\t`, `\n`, `\r` | a tab, a line feed, a carriage return |
| `\.`, `\\`, `\(` | the special character itself |

`\w` and `[a-z]` work on bytes, and know only the ASCII letters: in a UTF-8 string, `\w` does not match `é`.

`QuoteRegExprMetaChars(s)` puts a backslash before every special character of `s`, so that it can be put in a pattern to match itself:

```pascal
QuoteRegExprMetaChars('1+1=2?') // => '1\+1=2\?'
```

### Anchors

| Pattern | Matches at |
| ------- | ---------- |
| `^` | the start of the string (or of a line, with `(?m)`) |
| `$` | the end of the string (or of a line, with `(?m)`) |
| `\b` | the edge of a word, between `\w` and `\W` |
| `\B` | anywhere but the edge of a word |

Without anchors, a pattern can match anywhere in the string: `ExecRegExpr('\d', 'room 101')` is `true`.
To check that a whole string has a form, anchor both ends, as in `'^\d+$'`.

### Quantifiers

| Quantifier | Repeats |
| ---------- | ------- |
| `*` | 0 or more times |
| `+` | 1 or more times |
| `?` | 0 or 1 time |
| `{n}` | exactly `n` times |
| `{n,}` | `n` or more times |
| `{n,m}` | `n` to `m` times |

Quantifiers are *greedy*: they match as much as they can, while the rest of the pattern still matches.
A `?` after a quantifier makes it *lazy*, matching as little as it can:

```pascal
ReplaceRegExpr('<.+>', '<a> x <b>c', '', false)  // => 'c': one match, from the first < to the last >
ReplaceRegExpr('<.+?>', '<a> x <b>c', '', false) // => ' x c': two matches, <a> and <b>
```

### Groups and alternatives

| Pattern | Meaning |
| ------- | ------- |
| `(...)` | a group, whose match is kept |
| `(?:...)` | a group whose match is not kept |
| `\1`, `\2` | what group 1 or 2 matched, again |

A vertical bar separates alternatives: `cat|dog` matches `'cat'` or `'dog'`.
It applies to everything on each side, up to the edges of the group, so `^cat|dog$` means "`cat` at the start, or `dog` at the end", and `^(cat|dog)$` means "exactly `cat` or `dog`".

Groups are numbered by their opening brackets, from left to right.
A group inside a quantifier keeps only its last match: with `(\w+\.)+\w+` on `'www.exercism.org'`, group 1 is `'exercism.'`.

### Modifiers

Modifiers change how a pattern matches.
They can be put in the pattern, as `(?i)` to turn one on and `(?-i)` to turn it off from that point, or set as properties of a `TRegExpr` object:

| Modifier | Property | Default | When on |
| -------- | -------- | ------- | ------- |
| `i` | `ModifierI` | off | letters match in either case |
| `m` | `ModifierM` | off | `^` and `$` also match at the start and end of each line |
| `s` | `ModifierS` | **on** | `.` also matches a newline |
| `g` | `ModifierG` | on | quantifiers are greedy; off makes them all lazy |
| `x` | `ModifierX` | off | spaces and `#` comments in the pattern are ignored |

`.` matching a newline by default is unlike Perl, Python, Java and JavaScript, where it does not unless asked.

### Not supported

The `RegExpr` of Free Pascal 3.2.2 is older than the one its website documents, and does not support:

- named groups, `(?<name>...)`;
- lookahead and lookbehind, `(?=...)`, `(?!...)`, `(?<=...)` and `(?<!...)`;
- Unicode properties, such as `\p{L}`;
- POSIX classes, such as `[[:digit:]]`, which do not match as expected.

All but the last raise `ERegExpr` when the pattern is used, with a message such as `unrecognized modifier` or `incorrect {} braces`.
Newer versions of Free Pascal include a newer `RegExpr`, with more of these.

## Writing patterns in Pascal strings

A Pascal string treats only the single quote specially, which is doubled: `'it''s'`.
Backslashes need no doubling, as they do in C, Java and (without raw strings) Python, so a pattern is written in a Pascal string just as it appears in a regex reference:

```pascal
'^\(\+\d{2}\) \d{3}$' // matches '(+34) 659'
```

## Routines

`ExecRegExpr` and `ReplaceRegExpr` create a `TRegExpr` object, use it once, and free it.

```pascal
ExecRegExpr('^\d+$', '2024')                              // => true
ReplaceRegExpr('\s+', 'a   b  c', ' ', false)              // => 'a b c'
ReplaceRegExpr('(\w+), (\w+)', 'Smith, John', '$2 $1', true) // => 'John Smith'
```

`ReplaceRegExpr` replaces every match.
Its last argument, `useSubstitution`, says whether the replacement is a template:

- `$0` stands for the whole match, and `$1` to `$9` for what each group matched;
- `${10}` and up need braces, as does a group number followed by a digit, as in `${1}0`;
- `\$` is a dollar sign, and `\n` and `\t` a newline and a tab.

When `useSubstitution` is `false`, the replacement is used as it is.

`SplitRegExpr(pattern, text, list)` splits the text at each match, into a `TStringList` (see the [String Lists concept][concept-string-lists]):

```pascal
SplitRegExpr(',\s*', 'a, b,c', parts); // parts holds 'a', 'b' and 'c'
```

## `TRegExpr`

A `TRegExpr` object holds a pattern, and the results of its last match.
It is a class, from the [Classes concept][concept-classes], so it must be freed:

```pascal
var
  re : TRegExpr;
begin
  re := TRegExpr.Create('(\d+)-(\d+)');
  try
    if re.Exec('call 555-0123 now') then
    begin
      re.Match[0]          // => '555-0123'
      re.Match[1]          // => '555'
      re.Match[2]          // => '0123'
      re.MatchPos[0]       // => 6, the position of the match in the string, from 1
      re.MatchLen[0]       // => 8
      re.SubExprMatchCount // => 2, the number of groups that matched
    end;
  finally
    re.Free;
  end;
end;
```

| Member | Does |
| ------ | ---- |
| `Create(pattern)` | creates the object; `Create` alone leaves the pattern empty |
| `Expression` | the pattern, which can be changed |
| `Exec(text)` | looks for the first match; `true` if there is one |
| `ExecNext` | looks for the next match, after the last one; `false` if there is none |
| `ExecPos(position)` | looks for a match from that position on |
| `Match[n]`, `MatchPos[n]`, `MatchLen[n]` | the text, position and length of group `n` in the last match, or of the whole match for `0` |
| `SubExprMatchCount` | the number of the last group that matched |
| `Replace(text, replacement, useSubstitution)` | as `ReplaceRegExpr`, with this object's pattern and modifiers |
| `Split(text, list)` | as `SplitRegExpr` |
| `ModifierI`, `ModifierM`, ... | the modifiers above |

`Exec` with `ExecNext` goes through every match in turn:

```pascal
if re.Exec(text) then
  repeat
    writeln(re.Match[0]);
  until not re.ExecNext;
```

After a failed `Exec`, `Match[n]` is `''` and `MatchPos[n]` is `-1`.

Using one object for many strings is faster than calling `ExecRegExpr` many times, since the pattern is compiled only once.

### Errors

A pattern that is not valid raises `ERegExpr`, from the [Exceptions concept][concept-exceptions], not when the object is created, but when the pattern is first used, by `Exec` or `Replace`:

```pascal
ExecRegExpr('(', 'x') // raises ERegExpr: TRegExpr compile: ParseReg: unmatched () (pos 1)
```

`Exec` on an object whose pattern is empty raises `ERegExpr` too, `empty expression`.

## Regular expressions in other languages

- Perl, Python's `re`, Java's `java.util.regex` and JavaScript all support the syntax above, and also named groups and lookaround.
- Python and JavaScript have raw strings or regex literals, so that backslashes need no doubling; Pascal strings need none either.
- Go's `regexp` package, like Free Pascal 3.2.2, has no lookaround, though it does have named groups.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-string-lists]: https://exercism.org/tracks/free-pascal/concepts/string-lists
[ref-fpwiki-regex-packages]: https://wiki.freepascal.org/RegEx_packages
[web-tregexpr-syntax]: https://regex.sorokin.engineer/regular_expressions/
[wiki-regex]: https://en.wikipedia.org/wiki/Regular_expression
