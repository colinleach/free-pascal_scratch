# About

An [*enumeration*][ref-guide-enumerations], or *enum*, is a type whose values are a fixed list of names:

```pascal
type
  TLogLevel = (llUnknown, llTrace, llDebug, llInfo, llWarning, llError, llFatal);

var
  level : TLogLevel;
```

```pascal
level := llWarning;
```

A variable of type `TLogLevel` can hold only one of these seven values, and the compiler checks every assignment.
Enumerations make code clearer than numbers or strings standing for a choice, such as `3` or `'info'` for a log level: a typing mistake in a name is a compile error, not a wrong result.

## Naming the values

The names of an enumeration's values belong to the scope where the type is declared, the whole unit for a type in its `interface`.
So each name can belong to only one enumeration: declaring `TColor = (Red, Green)` and `TLight = (Red, Amber)` in one unit is the compile error `Duplicate identifier "Red"`.

By convention, the names start with a short lowercase prefix taken from the type's name, such as `ll` for `TLogLevel`, which keeps them apart from other names.
The run-time library does the same: the `SysUtils` unit has `TFloatFormat = (ffGeneral, ffExponent, ffFixed, ...)`.
`{$scopedenums on}` makes the names belong to the type instead, so that they are written `TLogLevel.Info`; this track does not use it.

## Enumerations are ordinal

The values of an enumeration are in order, and each has a position, numbered from 0.
Like integers, characters (from the [Chars concept][concept-chars]) and booleans, enumerations are *ordinal* types, so the same routines work on them:

| Expression            | Result      |
| --------------------- | ----------- |
| `Ord(llTrace)`        | `1`         |
| `Succ(llInfo)`        | `llWarning` |
| `Pred(llInfo)`        | `llDebug`   |
| `Low(TLogLevel)`      | `llUnknown` |
| `High(TLogLevel)`     | `llFatal`   |
| `llError > llWarning` | `true`      |

Values can be compared with `=`, `<>`, `<`, `<=`, `>` and `>=`, by their positions.

`Succ` of the last value, or `Pred` of the first, is out of range.
If the compiler can see it, as in `Succ(llFatal)`, it is a compile error; otherwise, with the track's range checks, it raises an `ERangeError` when the program runs.

### Enumerations and integers

An enumeration is not an integer: `level := 2` and `level = 0` are compile errors (`Incompatible types`).
`Ord` converts a value to its position, and a *typecast* converts a position back: `TLogLevel(2)` is `llDebug`.
A typecast does not check its argument, so make sure that the position is in range.

### Assigned values

Values can be given positions of their own, as in C:

```pascal
type
  TShortCode = (scUnknown = 0, scTrace = 1, scDebug = 2, scInfo = 4, scWarning = 5, scError = 6, scFatal = 42);
```

`Ord(scFatal)` is then `42`.
Such an enumeration loses some of its ordinal behaviour: `Succ` and `Pred` are the compile error `succ or pred on enums with assignments not possible`, and a `for` loop over it visits the gaps too, as positions with no name.
Assigned values suit an enumeration that must match numbers used outside the program; otherwise, leave the positions to the compiler.

## Looping over an enumeration

A `for` loop, from the [Loops concept][concept-loops], can count through the values of an enumeration:

```pascal
count := 0;
for level := llTrace to llFatal do
  count := count + 1;
// count is now 6
```

`for level in TLogLevel do` visits every value of the type, as does `for level := Low(TLogLevel) to High(TLogLevel) do`.

## Enumerations in `case`

An enumeration makes a good selector for a `case` statement, from the [Case Statements concept][concept-case-statements], with single values, lists or ranges in its labels:

```pascal
case level of
  llUnknown: result := 'unknown';
  llTrace..llInfo: result := 'low';
else
  result := 'high';
end;
```

Free Pascal 3.2.2 does not warn when a `case` statement leaves out some values of an enumeration and has no `else`.
In a function, end with an `else`, or list every value, so that `result` is always set.

## Arrays indexed by an enumeration

An enumeration can be the index type of a static array, from the [Arrays concept][concept-arrays], which gives each value its own entry:

```pascal
const
  Codes : array[TLogLevel] of string = ('???', 'TRC', 'DBG', 'INF', 'WRN', 'ERR', 'FTL');
```

```pascal
Codes[llInfo] // => 'INF'
```

The compiler checks that the constant has exactly one entry for each value, so adding a value to the enumeration without adding an entry is a compile error.

## Names as strings

`writeln` writes an enumeration value as its name, as declared: `writeln(llWarning)` writes `llWarning`.

[`WriteStr`][ref-rtl-writestr] writes into a string variable instead, and [`ReadStr`][ref-rtl-readstr] reads a name back into an enumeration variable:

```pascal
WriteStr(name, llWarning); // name is now 'llWarning'
ReadStr('llError', level); // level is now llError
```

`ReadStr` with a string that is not one of the names raises an `EInOutError`, with the message `Invalid input`.
The [Exceptions concept][concept-exceptions] shows how to handle it.

## Subrange types

A *subrange* type is a range of values of an ordinal type, written with `..`:

```pascal
type
  TDigit = 0..9;
  TLowercase = 'a'..'z';
  TProblemLevel = llWarning..llFatal;
```

A subrange variable holds only values in its range.
With the track's range checks, assigning a value outside it is an error: a compile error for a constant, such as `digit := 10`, and an `ERangeError` for a value worked out when the program runs.

A subrange works wherever its base type does, and makes a good index type for a static array, as in `array[TDigit] of integer`.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[ref-guide-enumerations]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu4.html
[ref-rtl-readstr]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/readstr.html
[ref-rtl-writestr]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/writestr.html
