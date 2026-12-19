# Introduction

## String Formatting

Joining strings with `+` and `IntToStr` works, but a long message soon becomes hard to read.
`Format`, from the `SysUtils` unit, builds a string from a *format string*, a template with placeholders, and a list of values:

```pascal
Format('%s is %d years old', ['Ada', 36]) // => 'Ada is 36 years old'
```

Each placeholder starts with `%`, and is replaced by the next value from the list.
The values go in square brackets, in the same order as the placeholders, and can be of different types.

### Placeholders

The letter at the end of a placeholder says what kind of value it takes:

| Placeholder | Value      | Example                     | Result      |
| ----------- | ---------- | --------------------------- | ----------- |
| `%s`        | a string   | `Format('Hi, %s!', ['Bo'])` | `'Hi, Bo!'` |
| `%d`        | an integer | `Format('%d cats', [3])`    | `'3 cats'`  |
| `%f`        | a real     | `Format('%f', [3.14159])`   | `'3.14'`    |
| `%%`        | no value   | `Format('%d%%', [50])`      | `'50%'`     |

`%f` writes 2 digits after the decimal point, unless the placeholder asks for another number, as below.

The value must suit its placeholder.
`Format('%d', [2.5])` compiles, but when the program runs it raises an error, `EConvertError`, with the misleading message `Invalid argument index in format "%d"`.
So does a format string with more placeholders than values.

### Precision

A dot and a number after the `%` set the *precision*.
For `%f`, it is the number of digits after the decimal point, and the value is rounded to fit:

```pascal
Format('%.1f', [23.78]) // => '23.8'
Format('%.1f', [9.96])  // => '10.0'
Format('%.0f', [2.5])   // => '3'
```

`Format` rounds a value exactly halfway, such as `2.5`, away from zero.
That is unlike `Round`, from the [Numbers concept][concept-numbers], which rounds it to the even number, `2`.

For `%d`, the precision is the smallest number of digits, and zeros are added at the front to make it up:

```pascal
Format('%.3d', [7])    // => '007'
Format('%.3d', [27])   // => '027'
Format('%.3d', [1234]) // => '1234'
```

### Width

A number straight after the `%` sets the *width*: the smallest number of characters the value takes.
A shorter value is padded with spaces at the front, or at the end if the number has a `-` before it:

```pascal
Format('[%5d]', [42])        // => '[   42]'
Format('[%-5d]', [42])       // => '[42   ]'
Format('[%8.2f]', [3.14159]) // => '[    3.14]'
```

As the last line shows, a placeholder can have both a width and a precision: `%8.2f` writes 2 digits after the decimal point, in at least 8 characters.

Width pads only with spaces: `%05d` does not add zeros, but means the same as `%5d`.
Use the precision, as in `%.5d`, for zeros.

### Repeating a character

`StringOfChar` makes a string of one character, written in quotes, repeated a number of times.
It comes from the `System` unit, which every program uses without a `uses` line:

```pascal
StringOfChar('-', 5) // => '-----'
StringOfChar('-', 0) // => ''
```

[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
