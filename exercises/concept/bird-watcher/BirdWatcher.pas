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

uses SysUtils;

function TotalBirdCount(const birdsPerDay : array of integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(birdsPerDay);
end;

function BirdsInWeek(const birdsPerDay : array of integer; const week : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(birdsPerDay) + week;
end;

function HasDayWithoutBirds(const birdsPerDay : array of integer) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := Length(birdsPerDay) = 1;
end;

function FixBirdCountLog(const birdsPerDay : TWeek) : TWeek;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := birdsPerDay;
end;

end.
