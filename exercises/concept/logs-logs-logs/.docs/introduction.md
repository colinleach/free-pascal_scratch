# Introduction

## Enums

An *enumeration*, or *enum*, is a type whose values are a fixed list of names:

```pascal
type
  TLogLevel = (llUnknown, llTrace, llDebug, llInfo, llWarning, llError, llFatal);

var
  level : TLogLevel;
```

```pascal
level := llWarning;
```

A variable of type `TLogLevel` can hold only one of these seven values.
Each name can belong to only one enumeration in a unit, so names often start with a short prefix, such as `ll` for log level, to keep them apart from other names.

### Enumerations are ordinal

The values of an enumeration are in order, and each has a position, numbered from 0.
A type like this, whose values are in order, is called *ordinal*.
These routines work on enumerations:

- `Ord` gives a value's position;
- `Succ` and `Pred` give the next and the previous value;
- `Low` and `High` give the first and last values of a type.

```pascal
Ord(llTrace)        // => 1
Succ(llInfo)        // => llWarning
Pred(llInfo)        // => llDebug
Low(TLogLevel)      // => llUnknown
High(TLogLevel)     // => llFatal
llError > llWarning // => true
```

`Succ` of the last value, or `Pred` of the first, is an error: it raises an `ERangeError`, an error that stops the program, when it runs; a constant such as `Succ(llFatal)` does not compile.

An enumeration is not an integer, though: `level := 2` and `level = 0` are compile errors.
`TLogLevel(2)` converts an integer to the value at that position, `llDebug`.

### Enumerations in `case`

An enumeration makes a good selector for a `case` statement, from the [Case Statements concept][concept-case-statements], with single values, lists or ranges in its labels:

```pascal
case level of
  llUnknown: result := 'unknown';
  llTrace..llInfo: result := 'low';
else
  result := 'high';
end;
```

### Names as strings

`writeln` writes an enumeration value as its name, `llWarning`.
`WriteStr` writes it into a string variable instead:

```pascal
WriteStr(name, llWarning); // name is now 'llWarning'
```

[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
