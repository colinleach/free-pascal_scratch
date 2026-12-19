unit BirdWatcher;

{$mode ObjFPC}{$H+}

interface

type
  TWeek = array[1..7] of integer;

function TotalBirdCount(const birdsPerDay : array of integer) : integer;
function BirdsInWeek(const birdsPerDay : array of integer; const week : integer) : integer;
function HasDayWithoutBirds(const birdsPerDay : array of integer) : boolean;
function FixBirdCountLog(const birdsPerDay : TWeek) : TWeek;

implementation

const
  DaysPerWeek = 7;

function TotalBirdCount(const birdsPerDay : array of integer) : integer;
var
  count : integer;
begin
  result := 0;
  for count in birdsPerDay do
    result := result + count;
end;

function BirdsInWeek(const birdsPerDay : array of integer; const week : integer) : integer;
var
  firstDay, day : integer;
begin
  result := 0;
  firstDay := (week - 1) * DaysPerWeek;
  if firstDay + DaysPerWeek <= Length(birdsPerDay) then
    for day := firstDay to firstDay + DaysPerWeek - 1 do
      result := result + birdsPerDay[day];
end;

function HasDayWithoutBirds(const birdsPerDay : array of integer) : boolean;
var
  count : integer;
begin
  result := false;
  for count in birdsPerDay do
    if count = 0 then
      result := true;
end;

function FixBirdCountLog(const birdsPerDay : TWeek) : TWeek;
var
  day : integer;
begin
  result := birdsPerDay;
  day := Low(result);
  while day <= High(result) do
  begin
    result[day] := result[day] + 1;
    day := day + 2;
  end;
end;

end.
