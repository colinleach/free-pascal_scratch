# About

A `string` holds a sequence of characters, such as a word, a sentence or a line of text.

With the `{$H+}` directive that every unit on this track starts with, `string` means [`AnsiString`][ref-guide-string-types]: a string of any length, which grows and shrinks as needed, and whose memory is managed for you.
Without `{$H+}`, `string` would mean the older `ShortString`, which holds at most 255 characters.

## String literals

A string literal is written between single quotes.
To put a single quote inside a string, write it twice, so `'It''s'` is the four characters `It's`:

```pascal
var
  greeting : string;
```

```pascal
greeting := 'Hello';
greeting := 'It''s'; // greeting holds It's
greeting := '';      // the empty string
```

Double quotes have no special meaning: `'Say "hi"'` is a string containing two double quotes.

Unlike C, Java, JavaScript and Python, Pascal has no escape sequences with a backslash: `'a\nb'` is four characters, including the backslash and the `n`.
To put a line break in a string, use `LineEnding`, as in `'a' + LineEnding + 'b'`.
Characters can also be written by their codes, such as `#10` for a line feed, as the [Chars concept][concept-chars] describes.

## Joining strings

`+` joins two strings into a new one:

```pascal
'Hello, ' + 'World' + '!' // => 'Hello, World!'
```

A number is not converted to a string by itself: `'Total: ' + 5` is a compile error, unlike in Java and JavaScript.

## Converting numbers and strings

These functions come from the [`SysUtils`][ref-rtl-sysutils] unit:

| Function     | Converts             | Example              | Result  |
| ------------ | -------------------- | -------------------- | ------- |
| `IntToStr`   | integer to string    | `IntToStr(42)`       | `'42'`  |
| `StrToInt`   | string to integer    | `StrToInt('42')`     | `42`    |
| `FloatToStr` | real to string       | `FloatToStr(2.5)`    | `'2.5'` |

[`StrToInt`][ref-rtl-strtoint] raises an error, `EConvertError`, if the string is not a whole number:

```text
EConvertError: "abc" is an invalid integer
```

It accepts spaces before the number, but not after it: `StrToInt(' 7')` is `7`, but `StrToInt('7 ')` raises the error.

To format numbers with a given number of decimal places, or to fit text to a width, see the [String Formatting concept][concept-string-formatting].

## Length and indexing

[`Length`][ref-rtl-length] gives the number of characters in a string:

```pascal
Length('Pascal') // => 6
Length('')       // => 0
```

The characters are numbered from **1**, not 0 as in C, Java, JavaScript and Python, so the last one is at position `Length(s)`.
`s[i]` is the character at position `i`, a `Char`, which the [Chars concept][concept-chars] covers:

```pascal
var
  word : string;
```

```pascal
word := 'Pascal';
word[1]            // => 'P'
word[Length(word)] // => 'l'
```

On this track, range checks are on, so reading a position before 1 or after `Length(s)` raises an error, `ERangeError`.

Strings can be changed in place, unlike in Java, JavaScript and Python: `word[1] := 'R'` changes `word` to `'Rascal'`.

## Finding and extracting

[`Pos`][ref-rtl-pos] finds where one string first appears inside another, and gives 0 if it does not appear:

```pascal
Pos('sc', 'Pascal') // => 3
Pos('a', 'Pascal')  // => 2
Pos('x', 'Pascal')  // => 0
```

A third argument says where to start looking: `Pos('a', 'Pascal', 3)` is `5`.

[`Copy`][ref-rtl-copy] takes part of a string: `Copy(s, start, count)` gives `count` characters, starting at position `start`.
If there are fewer than `count` characters left, it gives as many as there are, and without `count` it gives the rest of the string:

```pascal
Copy('Pascal', 2, 3)   // => 'asc'
Copy('Pascal', 4, 100) // => 'cal'
Copy('Pascal', 4)      // => 'cal'
Copy('Pascal', 10, 2)  // => ''
```

`Copy` never raises an error for positions outside the string: it gives what it can, or the empty string.

`Pos` and `Copy` are often used together, to take the part of a string between two markers:

```pascal
var
  line : string;
```

```pascal
line := '[ERROR]: Disk full';
Copy(line, 2, Pos(']', line) - 2) // => 'ERROR'
```

The procedures `Delete` and `Insert` change a string variable in place, by removing or adding characters; the [Procedures concept][concept-procedures] explains procedures.

## Changing case and trimming

These come from `SysUtils` too, and each gives a new string, leaving the original unchanged:

| Function    | Gives                                  | Example              | Result     |
| ----------- | -------------------------------------- | -------------------- | ---------- |
| `UpperCase` | in uppercase                           | `UpperCase('Hello')` | `'HELLO'`  |
| `LowerCase` | in lowercase                           | `LowerCase('Hello')` | `'hello'`  |
| `Trim`      | without spaces at either end           | `Trim('  hi  ')`     | `'hi'`     |
| `TrimLeft`  | without spaces at the start            | `TrimLeft('  hi  ')` | `'hi  '`   |
| `TrimRight` | without spaces at the end              | `TrimRight('  hi ')` | `'  hi'`   |

`UpperCase` and `LowerCase` change only the letters `A` to `Z` and `a` to `z`: `UpperCase('café')` is `'CAFé'`.

`StringReplace`, also in `SysUtils`, replaces parts of a string, and the [`StrUtils`][ref-rtl-strutils] unit has many more routines, such as `StartsStr`, `EndsStr` and `ReverseString`.

## Comparing strings

Strings are compared with the operators from the [Conditionals concept][concept-conditionals]: `=`, `<>`, `<`, `<=`, `>` and `>=`.

`=` and `<>` test whether two strings are exactly the same, and are case-sensitive:

```pascal
'abc' = 'abc' // => true
'abc' = 'ABC' // => false
```

`<` and the others compare strings character by character, using each character's code.
A string that is the start of a longer one comes first, and since every uppercase letter has a lower code than every lowercase one, uppercase words come before lowercase ones:

```pascal
'apple' < 'banana' // => true
'app' < 'apple'    // => true
'Zebra' < 'apple'  // => true
```

To compare strings ignoring case, use `SameText`, which gives a `boolean`, or `CompareText`, which gives an integer, negative, zero or positive; both are in `SysUtils`.

## Strings are copied on assignment

Assigning a string to another variable makes the two independent: changing one does not change the other.

```pascal
var
  first, second : string;
```

```pascal
first := 'cat';
second := first;
second[1] := 'b';
// first is still 'cat', and second is 'bat'
```

Behind the scenes, Free Pascal shares the characters until one of the strings is changed, so assigning a long string is fast.

## Non-ASCII text

The strings of this track hold one byte per character, which is enough for English text.
A string in UTF-8 that holds a letter such as `é` uses two bytes for it, so `Length('café')` is 5, indexing finds the bytes, and `UpperCase` changes only the ASCII letters: `UpperCase('café')` is `'CAFé'`.
Handling text in other languages properly is beyond this syllabus.

## Which unit?

`Length`, `Copy`, `Pos`, `Delete` and `Insert` are in the `System` unit, which is always available.
`IntToStr`, `StrToInt`, `FloatToStr`, `UpperCase`, `LowerCase`, `Trim`, `SameText` and `StringReplace` are in `SysUtils`, which needs a `uses SysUtils;` line, as the [Basics concept][concept-basics] describes.

[concept-basics]: https://exercism.org/tracks/free-pascal/concepts/basics
[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[concept-string-formatting]: https://exercism.org/tracks/free-pascal/concepts/string-formatting
[ref-guide-string-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu9.html
[ref-rtl-copy]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/copy.html
[ref-rtl-length]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/length.html
[ref-rtl-pos]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/pos.html
[ref-rtl-strtoint]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/strtoint.html
[ref-rtl-strutils]: https://www.freepascal.org/docs-html/3.2.2/rtl/strutils/index.html
[ref-rtl-sysutils]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/index.html
