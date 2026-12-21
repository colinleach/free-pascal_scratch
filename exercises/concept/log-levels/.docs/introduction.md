# Introduction

## Strings

A `string` holds a sequence of characters, such as a word, a sentence or a line of text.

### String literals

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

### Joining strings

`+` joins two strings into a new one:

```pascal
'Hello, ' + 'World' + '!' // => 'Hello, World!'
```

A number is not converted to a string by itself: `'Total: ' + 5` is a compile error.
`IntToStr` converts an integer to a string, and `StrToInt` converts back:

```pascal
'Total: ' + IntToStr(5) // => 'Total: 5'
StrToInt('42') + 1      // => 43
```

`StrToInt` raises an error, `EConvertError`, if the string is not a whole number: the program stops with that error.

### Length and positions

`Length` gives the number of characters in a string.
The characters are numbered from **1**, not 0, so the last one is at position `Length(s)`:

```pascal
Length('Pascal') // => 6
Length('')       // => 0
```

`Pos` finds where one string first appears inside another, and gives 0 if it does not appear:

```pascal
Pos('sc', 'Pascal') // => 3
Pos('a', 'Pascal')  // => 2
Pos('x', 'Pascal')  // => 0
```

`Copy` takes part of a string: `Copy(s, start, count)` gives `count` characters, starting at position `start`.
If there are fewer than `count` characters left, it gives as many as there are, and without `count` it gives the rest of the string:

```pascal
Copy('Pascal', 2, 3)   // => 'asc'
Copy('Pascal', 4, 100) // => 'cal'
Copy('Pascal', 4)      // => 'cal'
```

### Changing case and trimming

`UpperCase` and `LowerCase` give a copy of a string in uppercase or lowercase, and `Trim` gives a copy without spaces at either end:

```pascal
UpperCase('Hello') // => 'HELLO'
LowerCase('Hello') // => 'hello'
Trim('  hi  ')     // => 'hi'
```

### Comparing strings

Strings are compared with the same operators as numbers, from the [Conditionals concept][concept-conditionals].
`=` and `<>` test whether two strings are the same, and the comparison is case-sensitive:

```pascal
'abc' = 'abc' // => true
'abc' = 'ABC' // => false
```

### The `SysUtils` unit

`Length`, `Copy` and `Pos` are always available.
`IntToStr`, `StrToInt`, `UpperCase`, `LowerCase` and `Trim` come from the `SysUtils` unit, which needs a `uses SysUtils;` line, as in the [Basics concept][concept-basics].

[concept-basics]: https://exercism.org/tracks/free-pascal/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
