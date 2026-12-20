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

uses SysUtils;

function ScheduleAppointment(const appointment : string) : TDateTime;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(appointment);
end;

function HasPassed(const appointment : TDateTime) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := appointment = 0;
end;

function IsAfternoonAppointment(const appointment : TDateTime) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := appointment = 0;
end;

function Description(const appointment : TDateTime) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := FloatToStr(appointment);
end;

function AnniversaryDate : TDateTime;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

function ReminderTime(const appointment : TDateTime) : TDateTime;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := appointment;
end;

end.
