# Introduction

## Dates and Times

Free Pascal keeps a date and time in one value, of type `TDateTime`.
The routines for it are in two units: `SysUtils`, and `DateUtils`, which adds many more.

```pascal
uses SysUtils, DateUtils;
```

### `TDateTime`

A `TDateTime` is a `double`: the number of days since midnight at the start of December 30th, 1899.
The whole part is the date, and the fraction is the time of day, so `0.5` is noon and `0.75` is 18:00.

`TDateTime` has no time zone: it is whatever the program says it is.

### Making dates and times

| Routine | Returns |
| ------- | ------- |
| `EncodeDate(year, month, day)` | the date, at midnight |
| `EncodeDateTime(year, month, day, hour, minute, second, millisecond)` | the date and time, from `DateUtils` |
| `Now` | the current date and time, from the computer's clock |
| `Date` | today's date, at midnight |

```pascal
EncodeDateTime(2023, 7, 25, 13, 45, 0, 0) // => 45132.572917: July 25th, 2023, at 13:45
```

A date that does not exist, such as `EncodeDate(2023, 2, 30)`, raises an `EConvertError` exception, from the [Exceptions concept][concept-exceptions].

### Taking dates and times apart

`DateUtils` has a function for each part:

```pascal
var
  t : TDateTime;

t := EncodeDateTime(2023, 7, 25, 13, 45, 0, 0);
YearOf(t)   // => 2023
MonthOf(t)  // => 7
DayOf(t)    // => 25
HourOf(t)   // => 13
MinuteOf(t) // => 45
```

`DayOfWeek(t)`, from `SysUtils`, gives the day of the week as a number, from `1` for Sunday to `7` for Saturday.

### Comparing and changing dates

A `TDateTime` is a number, so `<`, `=` and `>` compare two of them: an earlier moment is smaller.

Adding `1` adds a day, but `DateUtils` has functions that say what they do:

```pascal
IncDay(t, 1)     // => the next day, at 13:45
IncHour(t, -3)   // => the same day, at 10:45
IncMinute(t, 30) // => the same day, at 14:15
```

`IncMonth` and `IncYear` exist too.

### Formatting

`FormatDateTime(pattern, t)` turns a `TDateTime` into a string, following a pattern in which letters stand for the parts:

| Pattern | Gives | For July 5th, 2023, at 09:05 |
| ------- | ----- | ---------------------------- |
| `yyyy`, `yy` | the year | `2023`, `23` |
| `m`, `mm` | the month | `7`, `07` |
| `mmm`, `mmmm` | the month's name | `Jul`, `July` |
| `d`, `dd` | the day | `5`, `05` |
| `ddd`, `dddd` | the day of the week | `Wed`, `Wednesday` |
| `h`, `hh` | the hour, on the 24-hour clock | `9`, `09` |
| `n`, `nn` | the minute | `5`, `05` |
| `s`, `ss` | the second | `0`, `00` |

Other characters, such as spaces, commas, `-` and `:`, appear as they are.
Letters, though, are read as codes: some are not codes and raise an `EConvertError`, and others silently become something else.
For example, the `a` of `at` starts the `am/pm` codes, and `FormatDateTime('hh:nn at', ...)` raises an `EConvertError`, while `'hh the'` gives a wrong result with no error.
Put text in double quotes, so that it appears as it is:

```pascal
FormatDateTime('yyyy-mm-dd hh:nn', t) // => '2023-07-25 13:45'
FormatDateTime('dddd, mmmm d', t)     // => 'Tuesday, July 25'
FormatDateTime('"Lunch at" hh:nn', t) // => 'Lunch at 13:45'
```

`/` is special: it stands for the *date separator*, which is `-` unless the program changes it.
To get a slash, put it in double quotes, as in `'dd"/"mm"/"yyyy'`.

### Reading dates from strings

`ScanDateTime(pattern, s)`, from `DateUtils`, does the opposite of `FormatDateTime`: it reads a string, following the same kind of pattern, and returns a `TDateTime`.

```pascal
ScanDateTime('yyyy-mm-dd hh:nn', '2023-07-25 13:45') // => July 25th, 2023, at 13:45
```

If the string does not match the pattern, or is not a valid date, it raises an `EConvertError`.

[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
