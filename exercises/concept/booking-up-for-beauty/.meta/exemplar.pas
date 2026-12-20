unit BookingUpForBeauty;

{$mode ObjFPC}{$H+}

interface

function ScheduleAppointment(const appointment : string) : TDateTime;
function HasPassed(const appointment : TDateTime) : boolean;
function IsAfternoonAppointment(const appointment : TDateTime) : boolean;
function Description(const appointment : TDateTime) : string;
function AnniversaryDate : TDateTime;
function ReminderTime(const appointment : TDateTime) : TDateTime;

implementation

uses SysUtils, DateUtils;

function ScheduleAppointment(const appointment : string) : TDateTime;
begin
  result := ScanDateTime('yyyy-mm-dd hh:nn:ss', appointment);
end;

function HasPassed(const appointment : TDateTime) : boolean;
begin
  result := appointment < Now;
end;

function IsAfternoonAppointment(const appointment : TDateTime) : boolean;
begin
  result := (HourOf(appointment) >= 12) and (HourOf(appointment) < 18);
end;

function Description(const appointment : TDateTime) : string;
begin
  result := FormatDateTime('"You have an appointment on" dddd, mmmm d, yyyy "at" hh:nn', appointment);
end;

function AnniversaryDate : TDateTime;
begin
  result := EncodeDate(YearOf(Now), 9, 15);
end;

function ReminderTime(const appointment : TDateTime) : TDateTime;
begin
  result := IncDay(appointment, -1);
end;

end.
