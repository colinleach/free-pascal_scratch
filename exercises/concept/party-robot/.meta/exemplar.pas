unit PartyRobot;

{$mode ObjFPC}{$H+}

interface

function Welcome(const name : string) : string;
function HappyBirthday(const name : string; const age : integer) : string;
function AssignTable(const name : string; const table : integer; const neighbor, direction : string; const distance : double) : string;
function SeatingPlanLine(const name : string; const table : integer) : string;

implementation

uses SysUtils;

const
  SeatingPlanWidth = 20;

function Welcome(const name : string) : string;
begin
  result := Format('Welcome to my party, %s!', [name]);
end;

function HappyBirthday(const name : string; const age : integer) : string;
begin
  result := Format('Happy birthday %s! You are now %d years old!', [name, age]);
end;

function AssignTable(const name : string; const table : integer; const neighbor, direction : string; const distance : double) : string;
begin
  result := Format('%s You have been assigned to table %.3d. Your table is %s, exactly %.1f meters from here. You will be sitting next to %s.',
    [Welcome(name), table, direction, distance, neighbor]);
end;

function SeatingPlanLine(const name : string; const table : integer) : string;
var
  tableNumber : string;
begin
  tableNumber := Format('%.3d', [table]);
  result := name + StringOfChar('.', SeatingPlanWidth - Length(name) - Length(tableNumber)) + tableNumber;
end;

end.
