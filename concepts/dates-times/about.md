# About

Free Pascal keeps a date and time in a single value, of type [`TDateTime`][ref-rtl-tdatetime].
The routines that work with it are in two units:

- [`SysUtils`][ref-rtl-sysutils-datetime], which has the basics: `EncodeDate`, `DecodeDate`, `Now`, `FormatDateTime` and `DayOfWeek`;
- [`DateUtils`][ref-rtl-dateutils], which adds many more: the parts of a date, adding and subtracting, differences, and reading strings with `ScanDateTime`.

```pascal
uses SysUtils, DateUtils;
```

## `TDateTime`

A `TDateTime` is a `double`, counting days from midnight at the start of December 30th, 1899:

- the whole part is the date: `1` is December 31st, 1899, and `45132` is July 25th, 2023;
- the fraction is the time of day: `0.5` is noon, `0.25` is 06:00, and `1 / 24` is one hour.

```pascal
EncodeDateTime(2023, 7, 25, 13, 45, 0, 0) // => 45132.572917
Trunc(t)                                  // => 45132, the date at midnight
Frac(t)                                   // => 0.572917, the time of day
```

The odd starting point makes the numbers match those of spreadsheets such as Excel.

`TDateTime` has **no time zone**.
`Now` gives the computer's local time, and a value made with `EncodeDateTime` is whatever the program means by it.
Converting between local time and UTC needs routines such as `LocalTimeToUniversal`, from `DateUtils`, which this syllabus does not cover.

### Precision

Since a `TDateTime` is a `double`, most times are not stored exactly.
Two ways of reaching the same moment, such as adding a minute 1440 times and adding a day once, can differ in the last digits, and then `=` says they are different.
`SameDateTime(a, b)`, from `DateUtils`, compares to the nearest millisecond, which is safer.

## Making dates and times

| Routine | Unit | Returns |
| ------- | ---- | ------- |
| `EncodeDate(y, m, d)` | `SysUtils` | the date, at midnight |
| `EncodeTime(h, n, s, ms)` | `SysUtils` | the time of day, as a fraction |
| `EncodeDateTime(y, m, d, h, n, s, ms)` | `DateUtils` | the date and time |
| `Now` | `SysUtils` | the current date and time |
| `Date`, `Time` | `SysUtils` | today's date at midnight, and the current time of day |
| `Today`, `Yesterday`, `Tomorrow` | `DateUtils` | dates at midnight |

Each `Encode...` routine raises `EConvertError` for a date or time that does not exist:

```pascal
EncodeDate(2023, 2, 30) // raises EConvertError: 2023-2-30 is not a valid date specification
```

`IsValidDate(y, m, d)` checks without raising, and `IsLeapYear(y)` and `DaysInAMonth(y, m)` help with the calendar.

## Taking dates and times apart

`DecodeDate(t, y, m, d)` and `DecodeTime(t, h, n, s, ms)` set their `out` parameters, from the [Procedures concept][concept-procedures], to the parts.
The parameters are of type `word`, from the [Integer Types concept][concept-integer-types].
`DateUtils` has a function for each part, which is often simpler:

| Function | For 13:45 on Tuesday, July 25th, 2023 |
| -------- | ------------------------------------- |
| `YearOf(t)` | `2023` |
| `MonthOf(t)` | `7` |
| `DayOf(t)` | `25` |
| `HourOf(t)` | `13` |
| `MinuteOf(t)` | `45` |
| `SecondOf(t)` | `0` |
| `DayOfWeek(t)` | `3`: from `1` for Sunday to `7` for Saturday, from `SysUtils` |
| `DayOfTheWeek(t)` | `2`: from `1` for Monday to `7` for Sunday, the ISO 8601 order |

Note the two numberings of the days of the week.

## Arithmetic

| Function | Does |
| -------- | ---- |
| `IncYear(t, n)`, `IncMonth(t, n)`, `IncWeek(t, n)`, `IncDay(t, n)` | adds `n` of the unit, or subtracts for a negative `n` |
| `IncHour(t, n)`, `IncMinute(t, n)`, `IncSecond(t, n)` | the same for times |
| `DaysBetween(a, b)`, `HoursBetween(a, b)`, ... | the number of *whole* units between two moments, always positive |
| `CompareDateTime(a, b)` | `-1`, `0` or `1` |
| `SameDate(a, b)` | `true` if both are on the same day, whatever the time |

```pascal
IncMonth(EncodeDate(2024, 1, 31), 1) // => February 29th, 2024: the last day of the month
IncYear(EncodeDate(2024, 2, 29), 1)  // => February 28th, 2025
DaysBetween(EncodeDate(2024, 1, 1), EncodeDate(2024, 3, 1)) // => 60
```

Since a `TDateTime` is a number, `t + 1` is also the next day, and `b - a` is the difference in days, as a real.

## Formatting

[`FormatDateTime(pattern, t)`][ref-rtl-formatdatetime] builds a string from a pattern:

| Pattern | Gives | For July 5th, 2023, at 09:05:00 |
| ------- | ----- | ------------------------------- |
| `yyyy`, `yy` | the year | `2023`, `23` |
| `m`, `mm` | the month | `7`, `07` |
| `mmm`, `mmmm` | the month's name | `Jul`, `July` |
| `d`, `dd` | the day | `5`, `05` |
| `ddd`, `dddd` | the day of the week | `Wed`, `Wednesday` |
| `h`, `hh` | the hour | `9`, `09` |
| `n`, `nn` | the minute | `5`, `05` |
| `s`, `ss` | the second | `0`, `00` |
| `am/pm` | `am` or `pm`, and makes `h` use the 12-hour clock | `am` |
| `/` | the date separator | `-` |
| `:` | the time separator | `:` |
| `c` | the date and time in the short format | `5-7-23 09:05:00` |
| `"text"`, `'text'` | the text as it is | |

Some pitfalls:

- `m` and `mm` mean the *minute* when they come straight after `h` or `hh`, as in `'hh:mm'`; `n` and `nn` always mean the minute, so they are clearer.
- `/` is replaced by the date separator, from `DefaultFormatSettings.DateSeparator`, which is `-` in Free Pascal unless the program changes it: `FormatDateTime('dd/mm/yyyy', t)` gives `'05-07-2023'`.
  Write `'dd"/"mm"/"yyyy'` for a slash.
- Letters outside quotes are read as codes, and not every code is listed here: the `a` of `at` starts the `am/pm` codes, so `'hh:nn at'` raises `EConvertError: Illegal character in format string`, and `'hh the'` gives `13 13:4513E` with no error, because the `t` and `e` are read as codes too.
  Put text in double quotes, as in `'hh:nn "at the latest"'`.

The names of days and months come from `DefaultFormatSettings`, which holds English names unless the program uses the `clocale` unit or changes them.
`DateToStr`, `TimeToStr` and `DateTimeToStr` format with the default short formats, such as `25-7-23 13:45:00`.

Each routine also has a version that takes a `TFormatSettings` record as its last argument, to use other separators or names without changing the defaults:

```pascal
fs := DefaultFormatSettings;
fs.DateSeparator := '/';
FormatDateTime('mm/dd/yyyy', t, fs) // => '07/25/2023'
```

## Reading dates from strings

[`ScanDateTime(pattern, s)`][ref-rtl-scandatetime] reads a string with a pattern like `FormatDateTime`'s:

```pascal
ScanDateTime('yyyy-mm-dd hh:nn:ss', '2023-07-25 13:45:00')
ScanDateTime('mm"/"dd"/"yyyy', '07/25/2023')
```

- It raises `EConvertError` when the string does not match the pattern, or is too short, or the date does not exist, as in `'2023-02-30'`.
- `/` in the pattern stands for the date separator here too: `ScanDateTime('mm/dd/yyyy', '07/25/2023')` raises `EConvertError: Mismatch char "/" <> "-"`.
- It is lenient in other ways: text after the end of the pattern is ignored, a one-digit month matches `mm`, and an hour of `25` rolls over into the next day.

`StrToDate`, `StrToTime` and `StrToDateTime` read the default short formats, and `ISO8601ToDate` reads ISO 8601 strings such as `'2023-07-25T13:45:00Z'`.
Each has a `...Def` version, such as `StrToDateDef`, that returns a default instead of raising.

## Unix time

Many other systems count seconds since January 1st, 1970, in UTC.
`DateTimeToUnix` and `UnixToDateTime` convert:

```pascal
DateTimeToUnix(EncodeDate(1970, 1, 2)) // => 86400
```

## Dates and times in other languages

- Python's `datetime`, Java's `java.time` and C#'s `DateTime` have separate types for dates, times and moments, and know about time zones.
- Delphi and Free Pascal count days the same way, and so does Excel for dates from March 1900 on, so a date has the same number in all three.
- Python's `strftime` and C's `strftime` use `%`-codes, such as `%Y-%m-%d`, where Free Pascal uses letters.

[concept-integer-types]: https://exercism.org/tracks/free-pascal/concepts/integer-types
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-rtl-dateutils]: https://www.freepascal.org/docs-html/3.2.2/rtl/dateutils/index.html
[ref-rtl-formatdatetime]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/formatdatetime.html
[ref-rtl-scandatetime]: https://www.freepascal.org/docs-html/3.2.2/rtl/dateutils/scandatetime.html
[ref-rtl-sysutils-datetime]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/datetimeroutines.html
[ref-rtl-tdatetime]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/tdatetime.html
