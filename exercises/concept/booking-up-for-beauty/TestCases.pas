unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  BookingUpForBeautyTest = class(TTestCase)
  published
    // Task 1: Parse an appointment date
    procedure parse_an_afternoon_appointment;
    procedure parse_a_morning_appointment;
    procedure parse_an_appointment_at_midnight;
    procedure text_that_is_not_a_date;
    procedure a_date_that_does_not_exist;
    procedure a_date_in_another_format;
    // Task 2: Check if an appointment has already passed
    procedure an_appointment_in_1999_has_passed;
    procedure an_appointment_yesterday_has_passed;
    procedure an_appointment_a_minute_ago_has_passed;
    procedure an_appointment_in_a_minute_has_not_passed;
    procedure an_appointment_tomorrow_has_not_passed;
    procedure an_appointment_in_2150_has_not_passed;
    // Task 3: Check if an appointment is in the afternoon
    procedure time_15_00_is_in_the_afternoon;
    procedure time_12_00_is_in_the_afternoon;
    procedure time_17_59_is_in_the_afternoon;
    procedure time_18_00_is_not_in_the_afternoon;
    procedure time_11_59_is_not_in_the_afternoon;
    procedure midnight_is_not_in_the_afternoon;
    // Task 4: Describe the time and date of the appointment
    procedure describe_an_afternoon_appointment;
    procedure describe_a_morning_appointment;
    procedure describe_an_appointment_at_midnight;
    procedure describe_a_late_appointment;
    // Task 5: Return the anniversary date
    procedure anniversary_is_on_september_15_this_year;
    procedure anniversary_is_at_midnight;
    // Task 6: Send a reminder
    procedure reminder_the_day_before;
    procedure reminder_in_the_month_before;
    procedure reminder_on_a_leap_day;
    procedure reminder_in_the_year_before;
  end;

implementation

uses SysUtils, DateUtils, BookingUpForBeauty;

// Returns the class name of the exception that ScheduleAppointment raises, or 'no exception'.
function ScheduleError(const appointment : string) : string;
begin
  result := 'no exception';
  try
    BookingUpForBeauty.ScheduleAppointment(appointment);
  except
    on E : Exception do
      result := E.ClassName;
  end;
end;

// Task 1: Parse an appointment date

procedure BookingUpForBeautyTest.parse_an_afternoon_appointment;
begin
  TapAssertTrue(Self, 'parse an afternoon appointment', '2023-07-25 13:45:00', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ScheduleAppointment('2023-07-25 13:45:00')));
end;

procedure BookingUpForBeautyTest.parse_a_morning_appointment;
begin
  TapAssertTrue(Self, 'parse a morning appointment', '2019-01-02 09:05:30', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ScheduleAppointment('2019-01-02 09:05:30')));
end;

procedure BookingUpForBeautyTest.parse_an_appointment_at_midnight;
begin
  TapAssertTrue(Self, 'parse an appointment at midnight', '2024-02-29 00:00:00', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ScheduleAppointment('2024-02-29 00:00:00')));
end;

procedure BookingUpForBeautyTest.text_that_is_not_a_date;
begin
  TapAssertTrue(Self, 'text that is not a date', 'EConvertError', ScheduleError('tomorrow at ten'));
end;

procedure BookingUpForBeautyTest.a_date_that_does_not_exist;
begin
  TapAssertTrue(Self, 'a date that does not exist', 'EConvertError', ScheduleError('2023-02-30 10:00:00'));
end;

procedure BookingUpForBeautyTest.a_date_in_another_format;
begin
  TapAssertTrue(Self, 'a date in another format', 'EConvertError', ScheduleError('07/25/2023 13:45:00'));
end;

// Task 2: Check if an appointment has already passed

procedure BookingUpForBeautyTest.an_appointment_in_1999_has_passed;
begin
  TapAssertTrue(Self, 'an appointment in 1999 has passed', true, BookingUpForBeauty.HasPassed(EncodeDateTime(1999, 12, 31, 9, 0, 0, 0)));
end;

procedure BookingUpForBeautyTest.an_appointment_yesterday_has_passed;
begin
  TapAssertTrue(Self, 'an appointment yesterday has passed', true, BookingUpForBeauty.HasPassed(IncDay(Now, -1)));
end;

procedure BookingUpForBeautyTest.an_appointment_a_minute_ago_has_passed;
begin
  TapAssertTrue(Self, 'an appointment a minute ago has passed', true, BookingUpForBeauty.HasPassed(IncMinute(Now, -1)));
end;

procedure BookingUpForBeautyTest.an_appointment_in_a_minute_has_not_passed;
begin
  TapAssertTrue(Self, 'an appointment in a minute has not passed', false, BookingUpForBeauty.HasPassed(IncMinute(Now, 1)));
end;

procedure BookingUpForBeautyTest.an_appointment_tomorrow_has_not_passed;
begin
  TapAssertTrue(Self, 'an appointment tomorrow has not passed', false, BookingUpForBeauty.HasPassed(IncDay(Now, 1)));
end;

procedure BookingUpForBeautyTest.an_appointment_in_2150_has_not_passed;
begin
  TapAssertTrue(Self, 'an appointment in 2150 has not passed', false, BookingUpForBeauty.HasPassed(EncodeDateTime(2150, 6, 7, 9, 0, 0, 0)));
end;

// Task 3: Check if an appointment is in the afternoon

procedure BookingUpForBeautyTest.time_15_00_is_in_the_afternoon;
begin
  TapAssertTrue(Self, '15:00 is in the afternoon', true, BookingUpForBeauty.IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 15, 0, 0, 0)));
end;

procedure BookingUpForBeautyTest.time_12_00_is_in_the_afternoon;
begin
  TapAssertTrue(Self, '12:00 is in the afternoon', true, BookingUpForBeauty.IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 12, 0, 0, 0)));
end;

procedure BookingUpForBeautyTest.time_17_59_is_in_the_afternoon;
begin
  TapAssertTrue(Self, '17:59 is in the afternoon', true, BookingUpForBeauty.IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 17, 59, 0, 0)));
end;

procedure BookingUpForBeautyTest.time_18_00_is_not_in_the_afternoon;
begin
  TapAssertTrue(Self, '18:00 is not in the afternoon', false, BookingUpForBeauty.IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 18, 0, 0, 0)));
end;

procedure BookingUpForBeautyTest.time_11_59_is_not_in_the_afternoon;
begin
  TapAssertTrue(Self, '11:59 is not in the afternoon', false, BookingUpForBeauty.IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 11, 59, 0, 0)));
end;

procedure BookingUpForBeautyTest.midnight_is_not_in_the_afternoon;
begin
  TapAssertTrue(Self, 'midnight is not in the afternoon', false, BookingUpForBeauty.IsAfternoonAppointment(EncodeDateTime(2023, 3, 29, 0, 0, 0, 0)));
end;

// Task 4: Describe the time and date of the appointment

procedure BookingUpForBeautyTest.describe_an_afternoon_appointment;
begin
  TapAssertTrue(Self, 'describe an afternoon appointment', 'You have an appointment on Wednesday, March 29, 2023 at 15:00', BookingUpForBeauty.Description(EncodeDateTime(2023, 3, 29, 15, 0, 0, 0)));
end;

procedure BookingUpForBeautyTest.describe_a_morning_appointment;
begin
  TapAssertTrue(Self, 'describe a morning appointment', 'You have an appointment on Saturday, July 6, 2019 at 09:05', BookingUpForBeauty.Description(EncodeDateTime(2019, 7, 6, 9, 5, 0, 0)));
end;

procedure BookingUpForBeautyTest.describe_an_appointment_at_midnight;
begin
  TapAssertTrue(Self, 'describe an appointment at midnight', 'You have an appointment on Monday, January 1, 2024 at 00:00', BookingUpForBeauty.Description(EncodeDateTime(2024, 1, 1, 0, 0, 0, 0)));
end;

procedure BookingUpForBeautyTest.describe_a_late_appointment;
begin
  TapAssertTrue(Self, 'describe a late appointment', 'You have an appointment on Friday, December 31, 1999 at 23:59', BookingUpForBeauty.Description(EncodeDateTime(1999, 12, 31, 23, 59, 0, 0)));
end;

// Task 5: Return the anniversary date

procedure BookingUpForBeautyTest.anniversary_is_on_september_15_this_year;
begin
  TapAssertTrue(Self, 'anniversary is on September 15 this year', IntToStr(YearOf(Now)) + '-09-15', FormatDateTime('yyyy-mm-dd', BookingUpForBeauty.AnniversaryDate));
end;

procedure BookingUpForBeautyTest.anniversary_is_at_midnight;
begin
  TapAssertTrue(Self, 'anniversary is at midnight', '00:00:00', FormatDateTime('hh:nn:ss', BookingUpForBeauty.AnniversaryDate));
end;

// Task 6: Send a reminder

procedure BookingUpForBeautyTest.reminder_the_day_before;
begin
  TapAssertTrue(Self, 'reminder the day before', '2023-07-24 13:45:00', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ReminderTime(EncodeDateTime(2023, 7, 25, 13, 45, 0, 0))));
end;

procedure BookingUpForBeautyTest.reminder_in_the_month_before;
begin
  TapAssertTrue(Self, 'reminder in the month before', '2023-02-28 10:15:00', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ReminderTime(EncodeDateTime(2023, 3, 1, 10, 15, 0, 0))));
end;

procedure BookingUpForBeautyTest.reminder_on_a_leap_day;
begin
  TapAssertTrue(Self, 'reminder on a leap day', '2024-02-29 08:00:00', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ReminderTime(EncodeDateTime(2024, 3, 1, 8, 0, 0, 0))));
end;

procedure BookingUpForBeautyTest.reminder_in_the_year_before;
begin
  TapAssertTrue(Self, 'reminder in the year before', '2023-12-31 00:30:00', FormatDateTime('yyyy-mm-dd hh:nn:ss', BookingUpForBeauty.ReminderTime(EncodeDateTime(2024, 1, 1, 0, 30, 0, 0))));
end;

initialization
RegisterTest(BookingUpForBeautyTest);

end.
