unit Lasagna;

{$mode ObjFPC}{$H+}

interface

const
  ExpectedBakeTime = -1;

function PreparationTime(const layers : integer) : integer;
function RemainingTime(const minutesInOven : integer) : integer;
function TotalWorkingTime(const layers : integer; const minutesInOven : integer) : integer;

implementation

uses SysUtils;

function PreparationTime(const layers : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := layers;
end;

function RemainingTime(const minutesInOven : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := minutesInOven;
end;

function TotalWorkingTime(const layers : integer; const minutesInOven : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := layers + minutesInOven;
end;

end.
