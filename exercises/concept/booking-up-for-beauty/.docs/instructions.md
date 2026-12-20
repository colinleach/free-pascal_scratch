# Instructions

In this exercise, you will be working on an appointment scheduler for a beauty salon that opened on September 15th, 2012.

You have six tasks, which all involve appointment dates.
Times use the 24-hour clock, without AM and PM, and are all in the salon's local time.

## 1. Parse an appointment date

The salon's website sends each appointment as a string, with the date and time in this format: `2023-07-25 13:45:00`.

Write the function `ScheduleAppointment`, which takes an appointment, a `string`, and returns it as a `TDateTime`.
If the string is not a valid date and time in that format, it raises an `EConvertError`.

```pascal
ScheduleAppointment('2023-07-25 13:45:00')
// => July 25th, 2023, at 13:45
```

## 2. Check if an appointment has already passed

Write the function `HasPassed`, which takes an appointment, a `TDateTime`, and returns `true` if it is earlier than the current moment, and `false` otherwise.

```pascal
HasPassed(EncodeDateTime(1999, 12, 31, 9, 0, 0, 0)) // => true
```

## 3. Check if an appointment is in the afternoon

Write the function `IsAfternoonAppointment`, which takes an appointment, a `TDateTime`, and returns `true` if it is in the afternoon, from 12:00 up to, but not including, 18:00, and `false` otherwise.

```pascal
IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 15, 0, 0, 0)) // => true
```

## 4. Describe the time and date of the appointment

Write the function `Description`, which takes an appointment, a `TDateTime`, and returns a description of its date and time, as a `string`.
The hour and the minute always have two digits each, but the day of the month has no leading zero.

```pascal
Description(EncodeDateTime(2023, 3, 29, 15, 0, 0, 0))
// => 'You have an appointment on Wednesday, March 29, 2023 at 15:00'

Description(EncodeDateTime(2019, 7, 6, 9, 5, 0, 0))
// => 'You have an appointment on Saturday, July 6, 2019 at 09:05'
```

## 5. Return the anniversary date

Write the function `AnniversaryDate`, which returns this year's anniversary of the salon's opening, September 15th, at midnight, as a `TDateTime`.
Take this year from the current date.

```pascal
AnniversaryDate // => September 15th, 2026, at 00:00, if run during 2026
```

## 6. Send a reminder

The salon sends each customer a reminder exactly 24 hours before their appointment.

Write the function `ReminderTime`, which takes an appointment, a `TDateTime`, and returns the time to send its reminder, as a `TDateTime`.

```pascal
ReminderTime(EncodeDateTime(2023, 3, 1, 10, 15, 0, 0))
// => February 28th, 2023, at 10:15
```
