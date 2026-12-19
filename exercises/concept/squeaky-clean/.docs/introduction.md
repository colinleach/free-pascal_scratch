# Introduction

## Chars

A `Char` holds a single character, such as a letter, a digit, a space or a punctuation mark.

### Character literals

A character literal is one character between single quotes, like a string of length 1:

```pascal
var
  c : Char;
```

```pascal
c := 'a';
c := '?';
c := ''''; // a single quote, written twice
```

A character can also be written by its code, after `#`, which is how characters that cannot be typed are usually written:

```pascal
#9  // a tab
#10 // a line feed, which starts a new line
#65 // 'A'
```

### Characters and strings

A string, from the [Strings concept][concept-strings], is made of characters.
`s[i]` is the character at position `i`, counting from 1, and it is a `Char`:

```pascal
var
  word : string;
```

```pascal
word := 'Pascal';
word[1] // => 'P'
```

A `Char` can be used wherever a string is expected, and `+` joins characters and strings into a string:

```pascal
word := 'abc' + 'd';   // => 'abcd'
word := c + c;         // a string of 2 characters
```

A string variable cannot be assigned to a `Char`, though, even if it holds only one character.
Take one of its characters instead, as in `c := word[1]`.

To build a string one character at a time, start with the empty string, `''`, and add each character with `+`.

### Looping over a string

A `for ... in` loop runs once for each character of a string, in order:

```pascal
word := '';
for c in 'abc' do
  word := c + word; // c is 'a', then 'b', then 'c'
// word is now 'cba'
```

A `for` loop from 1 to `Length(s)`, from the [Loops concept][concept-loops], does the same, with `s[i]` for each character.

### Character codes

Each character has a number, its *code*.
The characters used on this track are [ASCII][wiki-ascii]: the codes of `'A'` to `'Z'` are 65 to 90, those of `'a'` to `'z'` are 97 to 122, and those of `'0'` to `'9'` are 48 to 57.

`Ord` gives a character's code, and `Chr` gives the character for a code:

```pascal
Ord('A') // => 65
Chr(97)  // => 'a'
```

So `Chr(Ord(c) + 1)` is the next character after `c`.

### Comparing characters

Characters are compared by their codes, with `=`, `<>`, `<` and the other operators from the [Conditionals concept][concept-conditionals].
Since the letters and the digits have codes in order, a range of characters can be tested with two comparisons:

```pascal
(c >= 'a') and (c <= 'z') // true if c is a lowercase letter
```

Every uppercase letter has a smaller code than every lowercase one, so `'Z' < 'a'` is `true`.

`UpCase` gives the uppercase of a lowercase letter, and returns any other character unchanged:

```pascal
UpCase('a') // => 'A'
UpCase('1') // => '1'
```

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
