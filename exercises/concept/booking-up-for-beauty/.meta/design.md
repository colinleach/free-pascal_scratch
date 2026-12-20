# Design

## Goal

The goal of this exercise is to teach the student to read, compare, take apart, format and shift dates and times, with `TDateTime` and the `SysUtils` and `DateUtils` units.

## Learning objectives

- Read a date and time from a string with `ScanDateTime`, and know that it raises `EConvertError` for a string that does not fit.
- Compare a `TDateTime` with the current moment, from `Now`.
- Take a part of a `TDateTime`, such as the hour or the year, with `HourOf` and `YearOf`.
- Format a date with `FormatDateTime`, with codes for names of days and months, and quoted text.
- Make a date with `EncodeDate`.
- Shift a date with `IncDay`, or by subtracting days.

## Out of scope

- `DecodeDate`, `DayOfWeek` and the `Between` functions, `TFormatSettings`, `ISO8601ToDate` and Unix time, which `about.md` covers.
- Time zones: `TDateTime` has none, and every appointment is in local time.

## Concepts

- `dates-times`

## Prerequisites

- `string-formatting`: building strings.
- `exceptions`: the `EConvertError` that task 1 lets through.

## Implementation notes

- Adapted from `julia/booking-up-for-beauty`, by way of the Ballerina track, which added task 6, `reminderTime`.
- Julia's task 1 reads `"07/25/2023 13:45:00"`.
  In a Free Pascal pattern, `/` stands for the date separator, which is `-` by default, so that format needs `'mm"/"dd"/"yyyy'`.
  The exercise uses `2023-07-25 13:45:00` instead, and the concept's docs explain the slash.
- The tests compare `TDateTime` values as strings, from `FormatDateTime` with `'yyyy-mm-dd hh:nn:ss'`, so that a correct solution that reaches the same moment another way, such as subtracting 1, passes.
- Task 1's error tests check the class of the exception, `EConvertError`, not its message, which depends on the error.
- Task 2's tests use the current moment, plus or minus a minute or a day, and the years 1999 and 2150.
  Task 5's tests take this year from the current date, so a run just as the year changes could fail once, and a solution that hard-codes this year passes until the year changes.
- The names of days and months come from `DefaultFormatSettings`, which holds English names in the test runner, as locally.
