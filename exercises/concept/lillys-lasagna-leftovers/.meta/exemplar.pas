unit LillysLasagnaLeftovers;

{$mode ObjFPC}{$H+}

interface

function PreparationTime(const numLayers : integer; const minutesPerLayer : integer = 19) : integer;
function RemainingMinutesInOven(const cookingStyle : string = 'normal') : integer;
function SplitLeftovers(const weight : integer; const human : integer = 10; const alien : integer = 10) : integer;
procedure ShareLeftovers(const weight : integer; out portion, remainder : integer; const people : integer = 2);
function TotalCookingTime(const numLayers : integer) : integer;

implementation

function PreparationTime(const numLayers : integer; const minutesPerLayer : integer = 19) : integer;
begin
  result := numLayers * minutesPerLayer;
end;

function RemainingMinutesInOven(const cookingStyle : string = 'normal') : integer;
begin
  if cookingStyle = 'very short' then
    result := 137
  else if cookingStyle = 'shorter' then
    result := 237
  else if cookingStyle = 'longer' then
    result := 437
  else if cookingStyle = 'very long' then
    result := 537
  else
    result := 337;
end;

function SplitLeftovers(const weight : integer; const human : integer = 10; const alien : integer = 10) : integer;
begin
  result := weight - human - alien;
end;

procedure ShareLeftovers(const weight : integer; out portion, remainder : integer; const people : integer = 2);
begin
  portion := weight div people;
  remainder := weight mod people;
end;

function TotalCookingTime(const numLayers : integer) : integer;
begin
  result := PreparationTime(numLayers) + RemainingMinutesInOven;
end;

end.
