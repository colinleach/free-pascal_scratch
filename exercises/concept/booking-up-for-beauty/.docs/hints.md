# Hints

## General

- Most of the routines you need are in the `DateUtils` unit; add it to the `uses` clause, beside `SysUtils`.
- A `TDateTime` is a number of days, so it can be compared with `<` and `>`.

## 1. Parse an appointment date

- `ScanDateTime` reads a string with a pattern, and raises an `EConvertError` by itself when the string does not fit.
- In a pattern, `nn` is the minute and `ss` the second.

## 2. Check if an appointment has already passed

- `Now` gives the current date and time.

## 3. Check if an appointment is in the afternoon

- `HourOf` gives the hour of a `TDateTime`, from 0 to 23.

## 4. Describe the time and date of the appointment

- `FormatDateTime` can build the whole description from one pattern.
- `dddd` gives the name of the day, `mmmm` the name of the month, and `d` the day without a leading zero.
- Letters outside double quotes are read as codes, so put the words of the description in double quotes.

## 5. Return the anniversary date

- `YearOf` gives the year of a `TDateTime`.
- `EncodeDate` makes a date at midnight.

## 6. Send a reminder

- `DateUtils` has a function that adds or subtracts whole days.
