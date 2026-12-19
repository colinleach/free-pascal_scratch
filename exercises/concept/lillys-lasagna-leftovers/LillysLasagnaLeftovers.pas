unit LillysLasagnaLeftovers;

{$mode ObjFPC}{$H+}

interface

function PreparationTime(const numLayers : integer; const minutesPerLayer : integer = 19) : integer;
function RemainingMinutesInOven(const cookingStyle : string = 'normal') : integer;
function SplitLeftovers(const weight : integer; const human : integer = 10; const alien : integer = 10) : integer;
procedure ShareLeftovers(const weight : integer; out portion, remainder : integer; const people : integer = 2);
function TotalCookingTime(const numLayers : integer) : integer;

implementation

uses SysUtils;

function PreparationTime(const numLayers : integer; const minutesPerLayer : integer = 19) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := numLayers + minutesPerLayer;
end;

function RemainingMinutesInOven(const cookingStyle : string = 'normal') : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(cookingStyle);
end;

function SplitLeftovers(const weight : integer; const human : integer = 10; const alien : integer = 10) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := weight + human + alien;
end;

procedure ShareLeftovers(const weight : integer; out portion, remainder : integer; const people : integer = 2);
begin
  raise ENotImplemented.Create('Please implement your solution.'); portion := weight + people; remainder := portion;
end;

function TotalCookingTime(const numLayers : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := numLayers;
end;

end.
