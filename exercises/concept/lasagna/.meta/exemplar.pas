unit Lasagna;

{$mode ObjFPC}{$H+}

interface

const
  ExpectedBakeTime = 60;

function PreparationTime(const layers : integer) : integer;
function RemainingTime(const minutesInOven : integer) : integer;
function TotalWorkingTime(const layers : integer; const minutesInOven : integer) : integer;

implementation

const
  MinutesPerLayer = 2;

function PreparationTime(const layers : integer) : integer;
begin
  result := MinutesPerLayer * layers;
end;

function RemainingTime(const minutesInOven : integer) : integer;
begin
  result := ExpectedBakeTime - minutesInOven;
end;

function TotalWorkingTime(const layers : integer; const minutesInOven : integer) : integer;
begin
  result := PreparationTime(layers) + minutesInOven;
end;

end.
