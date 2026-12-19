unit PartyRobot;

{$mode ObjFPC}{$H+}

interface

function Welcome(const name : string) : string;
function HappyBirthday(const name : string; const age : integer) : string;
function AssignTable(const name : string; const table : integer; const neighbor, direction : string; const distance : double) : string;
function SeatingPlanLine(const name : string; const table : integer) : string;

implementation

uses SysUtils;

function Welcome(const name : string) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := name;
end;

function HappyBirthday(const name : string; const age : integer) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := name + IntToStr(age);
end;

function AssignTable(const name : string; const table : integer; const neighbor, direction : string; const distance : double) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := name + IntToStr(table) + neighbor + direction + FloatToStr(distance);
end;

function SeatingPlanLine(const name : string; const table : integer) : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := name + IntToStr(table);
end;

end.
