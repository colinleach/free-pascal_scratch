# About

A [`Char`][ref-guide-char] holds a single character, such as a letter, a digit, a space or a punctuation mark.
It is one byte, so it has 256 possible values, numbered 0 to 255.

## Character literals

A character literal is one character between single quotes:

```pascal
var
  c : Char;
```

```pascal
c := 'a';
c := '?';
c := ''''; // a single quote, written twice
```

There is no separate syntax for characters, as there is in C and Java, where `'a'` is a character and `"a"` a string: in Pascal, `'a'` is a character or a string of length 1, depending on where it is used.

A character can also be written by its code, after `#`:

| Literal | Character         |
| ------- | ----------------- |
| `#9`    | tab               |
| `#10`   | line feed         |
| `#13`   | carriage return   |
| `#32`   | space             |
| `#65`   | `'A'`             |

Codes can be joined to each other and to quoted strings without `+`, as in `'a'#9'b'`, a string of three characters, or `#65#66`, which is `'AB'`.

## Characters and strings

A string, from the [Strings concept][concept-strings], is made of characters.
`s[i]` is the character at position `i`, counting from 1, and it is a `Char`:

```pascal
var
  word : string;
```

```pascal
word := 'Pascal';
word[1]            // => 'P'
word[Length(word)] // => 'l'
word[1] := 'R';    // word is now 'Rascal'
```

A `Char` can be used wherever a string is expected, so `+` joins characters and strings into a string.
A string cannot be assigned to a `Char`, even one of length 1:

| Assignment       | Result                                                  |
| ---------------- | ------------------------------------------------------- |
| `word := c`      | a string of length 1                                    |
| `c := 'ab'`      | compile error: `got "Constant String" expected "Char"`  |
| `c := ''`        | compile error, since a `Char` cannot be empty           |
| `c := word`      | compile error: `got "AnsiString" expected "Char"`       |
| `c := word[1]`   | the first character of `word`                           |

To build a string one character at a time, start with the empty string, `''`, and add each character with `+`.

## Looping over a string

A `for ... in` loop runs once for each character of a string, in order:

```pascal
word := '';
for c in 'abc' do
  word := c + word; // c is 'a', then 'b', then 'c'
// word is now 'cba'
```

A `for` loop over the positions, from the [Loops concept][concept-loops], does the same, and also gives the position of each character:

```pascal
word := 'abc';
count := 0;
for i := 1 to Length(word) do
  if word[i] <> 'b' then
    count := count + i; // adds the positions of 'a' and 'c'
// count is now 4
```

Counting down, with `downto`, visits the characters from last to first.

## Character codes

Each character has a number, its *code*.
Codes 0 to 127 are those of [ASCII][wiki-ascii]:

| Characters   | Codes     |
| ------------ | --------- |
| `'0'`..`'9'` | 48 to 57  |
| `'A'`..`'Z'` | 65 to 90  |
| `'a'`..`'z'` | 97 to 122 |
| space        | 32        |

[`Ord`][ref-rtl-ord] gives a character's code, and [`Chr`][ref-rtl-chr] gives the character for a code:

```pascal
Ord('A')         // => 65
Chr(97)          // => 'a'
Chr(Ord('Q') + 32) // => 'q'
```

Each lowercase letter's code is 32 more than its uppercase letter's.
A digit's value is its code minus the code of `'0'`: `Ord('7') - Ord('0')` is `7`.

`Succ(c)` and `Pred(c)` give the next and previous characters: `Succ('a')` is `'b'`.

### Characters are ordinal

`Char` is an *ordinal* type, like `integer` and `boolean`: its values are in order, and each has a position, its code.
So characters can be:

- compared, with `=`, `<>`, `<`, `<=`, `>` and `>=`;
- counted over in a `for` loop, as in `for c := 'a' to 'z' do`;
- used as the selector of a `case` statement, with ranges such as `'a'..'z'`, as in the [Case Statements concept][concept-case-statements];
- tested against a set, as in `c in ['a'..'z', '_']`, from the [Sets concept][concept-sets].

## Comparing characters

Characters are compared by their codes.
Since the letters and the digits have codes in order, a range of characters can be tested with two comparisons:

```pascal
(c >= 'a') and (c <= 'z') // true if c is a lowercase letter
(c >= '0') and (c <= '9') // true if c is a digit
```

Every uppercase letter has a smaller code than every lowercase one, so `'Z' < 'a'` is `true`.

## Changing case

[`UpCase`][ref-rtl-upcase] gives the uppercase of a lowercase letter, and returns any other character unchanged:

```pascal
UpCase('a') // => 'A'
UpCase('1') // => '1'
```

`LowerCase`, from the `SysUtils` unit, works on a single character as well as on a string.
Both change only the ASCII letters `a` to `z` and `A` to `Z`.

## Beyond ASCII

A `Char` is a single byte, but most characters outside ASCII, such as `é`, `Ω` or an emoji, take two to four bytes in the UTF-8 that source files and the test runner use.
Such a character is several `Char`s in a string: `Length('é')` is `2`.
This track keeps to ASCII.
Free Pascal has other types for wider characters, `WideChar` and `UnicodeString`, which this syllabus does not cover.

[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[concept-sets]: https://exercism.org/tracks/free-pascal/concepts/sets
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-char]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu6.html
[ref-rtl-chr]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/chr.html
[ref-rtl-ord]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/ord.html
[ref-rtl-upcase]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/upcase.html
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
