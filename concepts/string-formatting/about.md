# About

## Format

[`Format`][ref-rtl-format], from the `SysUtils` unit, builds a string from a *format string*, a template with placeholders, and a list of values:

```pascal
Format('%s is %d years old', ['Ada', 36]) // => 'Ada is 36 years old'
```

Each placeholder starts with `%`, and is replaced by the next value from the list.
The values go in square brackets, in the same order as the placeholders, and can be of different types: the parameter is an *array of const*, which can hold any mix of strings, integers and reals.

C's `printf`, Python's `%` operator and Go's `fmt.Sprintf` work in the same way, with similar placeholders, but there are differences in the details, which the sections below point out.
The [Free Pascal wiki][ref-fpwiki-format] has more examples.

## Placeholders

A placeholder has the form `%[index:][-][width][.precision]type`, where the parts in square brackets can be left out; the square brackets themselves are not written.
The *type*, the letter at the end, says what kind of value it takes, and how to write it:

| Type | Value   | Writes                                              | Example                       | Result           |
| ---- | ------- | --------------------------------------------------- | ----------------------------- | ---------------- |
| `s`  | string  | the string                                          | `Format('%s', ['owl'])`       | `'owl'`          |
| `d`  | integer | the integer                                         | `Format('%d', [-42])`         | `'-42'`          |
| `u`  | integer | the integer as unsigned, so -42 gives 4294967254    | `Format('%u', [42])`          | `'42'`           |
| `x`  | integer | the integer in hexadecimal                          | `Format('%x', [255])`         | `'FF'`           |
| `f`  | real    | fixed point, 2 decimals unless a precision is given | `Format('%f', [3.14159])`     | `'3.14'`         |
| `n`  | real    | like `f`, with thousands separators                 | `Format('%n', [1234567.891])` | `'1,234,567.89'` |
| `e`  | real    | scientific notation                                 | `Format('%.3e', [1234.5])`    | `'1.23E+003'`    |
| `g`  | real    | the shortest of fixed and scientific                | `Format('%g', [1234.5])`      | `'1234.5'`       |

`%%` writes a single `%`, and takes no value.

### When a value does not suit its placeholder

The compiler does not check the placeholders against the values.
A value of the wrong type, such as `Format('%d', [2.5])`, raises an `EConvertError` when the program runs, and so does a format string with more placeholders than values.
The message is the same in both cases, and misleading: `Invalid argument index in format "%d"`.

Unlike C's `printf`, `%f` does not accept an integer: `Format('%f', [3])` raises the same error.
Write `3.0`, or convert the value first.

## Precision

A dot and a number after the `%`, as in `%.2f`, set the *precision*, whose meaning depends on the type:

- For `f`, `n` and `e`, it is the number of digits after the decimal point, and the value is rounded to fit.
- For `d`, `u` and `x`, it is the smallest number of digits, with zeros added at the front to make it up.
- For `s`, it is the largest number of characters, and a longer string is cut short.

```pascal
Format('%.1f', [23.78])     // => '23.8'
Format('%.1f', [9.96])      // => '10.0'
Format('%.3d', [7])         // => '007'
Format('%.3d', [-7])        // => '-007'
Format('%.3d', [1234])      // => '1234'
Format('%.3s', ['abcdef'])  // => 'abc'
```

### Rounding

`Format` rounds a value exactly halfway between two results away from zero:

```pascal
Format('%.0f', [2.5])   // => '3'
Format('%.1f', [0.25])  // => '0.3'
Format('%.1f', [-0.25]) // => '-0.3'
```

That is unlike `Round`, from the [Numbers concept][concept-numbers], which rounds halves to the even number, so that `Round(2.5)` is `2`.

Most decimal fractions, such as `2.675`, cannot be stored exactly in a `double`, so whether such a value is "exactly halfway" depends on the digits the computer really holds.
Do not rely on how a value written with many decimals rounds at its last digit.

## Width

A number straight after the `%`, or after the `-`, sets the *width*: the smallest number of characters the value takes.
A shorter value is padded with spaces at the front, so that it is aligned to the right; with a `-`, it is padded at the end, and aligned to the left.
A longer value is never cut short.

```pascal
Format('[%5d]', [42])         // => '[   42]'
Format('[%-5d]', [42])        // => '[42   ]'
Format('[%10s]', ['right'])   // => '[     right]'
Format('[%-10s]', ['left'])   // => '[left      ]'
Format('[%8.2f]', [3.14159])  // => '[    3.14]'
Format('[%5s]', ['toolong'])  // => '[toolong]'
```

Width pads only with spaces.
Unlike C, Python and Go, a `0` before the width does not pad with zeros: `%05d` means the same as `%5d`.
Use the precision for zeros, as in `%.5d`.

A `*` in place of the width or the precision takes it from the list of values, before the value itself:

```pascal
Format('[%*d]', [5, 42]) // => '[   42]'
```

## Indexes

A number and a colon at the start of a placeholder, as in `%0:s`, choose a value by its position in the list, counting from 0.
The same value can then be used more than once:

```pascal
Format('%0:s, %0:s and %1:s', ['one', 'two']) // => 'one, one and two'
```

A placeholder without an index takes the value after the one the previous placeholder used.

## Converting a real to a string

[`FloatToStr`][ref-rtl-floattostr] converts a real to a string, with as many digits as it needs, up to 15:

```pascal
FloatToStr(2.5)   // => '2.5'
FloatToStr(100.0) // => '100'
FloatToStr(1 / 3) // => '0.333333333333333'
FloatToStr(1e20)  // => '1E20'
```

[`FloatToStrF`][ref-rtl-floattostrf] takes a [format][ref-rtl-tfloatformat], a precision and a number of digits, and suits a table of numbers better:

```pascal
FloatToStrF(3.14159, ffFixed, 15, 2)       // => '3.14'
FloatToStrF(1234567.891, ffNumber, 15, 2)  // => '1,234,567.89'
FloatToStrF(1234.5, ffExponent, 4, 2)      // => '1.235E+03'
FloatToStrF(3.14159, ffGeneral, 3, 0)      // => '3.14'
```

- `ffFixed` writes the given number of digits after the decimal point, as `%f` does.
- `ffNumber` adds thousands separators, as `%n` does.
- `ffExponent` writes scientific notation, with the precision as the number of significant digits, and the digits as the smallest number of digits in the exponent.
- `ffGeneral` writes the shortest of fixed and scientific notation, with the precision as the number of significant digits.

## Str

[`Str`][ref-rtl-str], from the `System` unit, which every program uses without a `uses` line, writes a number into a string variable, `s` in the examples below.
It is a procedure: its second argument is the variable it fills.
A number after a colon sets the width, and for a real, a second number after another colon sets the digits after the decimal point:

```pascal
Str(42:5, s);        // s is '   42'
Str(3.14159:8:2, s); // s is '    3.14'
Str(3.14159:0:3, s); // s is '3.142'
```

A width of `0` means no padding at all.
`writeln` takes the same widths and precisions: `writeln(x:0:2)` prints `x` with 2 digits after the decimal point.
Without them, `Str` writes a real in scientific notation, as `writeln` does: `Str(3.14159, s)` gives `' 3.1415899999999999E+000'`.

## Separators

The decimal point and the thousands separator come from [`FormatSettings`][ref-rtl-formatsettings], a variable in `SysUtils`.
Its `DecimalSeparator` is `'.'` and its `ThousandSeparator` is `','` unless the program changes them, so the results above are the same on every computer that runs the tests.
A program that changes them, for example to write numbers the French way, changes the output of `Format`, `FloatToStr` and `FloatToStrF`, but not of `Str`, which always uses `'.'`.

## Repeating a character

[`StringOfChar`][ref-rtl-stringofchar], from the `System` unit, makes a string of one character repeated a number of times:

```pascal
StringOfChar('-', 5) // => '-----'
StringOfChar('-', 0) // => ''
```

A count of 0 or less gives an empty string.
`StringOfChar` is useful for lines, borders and padding with a character other than a space, such as the dots between a name and a page number in a table of contents:

```pascal
name := 'Basics';
name + StringOfChar('.', 12 - Length(name)) + '3' // => 'Basics......3'
```

[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[ref-fpwiki-format]: https://wiki.freepascal.org/Format_function
[ref-rtl-floattostr]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/floattostr.html
[ref-rtl-floattostrf]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/floattostrf.html
[ref-rtl-format]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/format.html
[ref-rtl-formatsettings]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/formatsettings.html
[ref-rtl-str]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/str.html
[ref-rtl-stringofchar]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/stringofchar.html
[ref-rtl-tfloatformat]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/tfloatformat.html
