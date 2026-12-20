unit CaptainsLog;

{$mode ObjFPC}{$H+}

interface

function RandomPlanet : string;
function RandomShipRegistryNumber : string;
function RandomStardate : double;
function RoundedStardate : double;
function ReplayStardate(const seed : integer) : double;

implementation

uses SysUtils;

function RandomPlanet : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := '';
end;

function RandomShipRegistryNumber : string;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := '';
end;

function RandomStardate : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

function RoundedStardate : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := 0;
end;

function ReplayStardate(const seed : integer) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := seed;
end;

end.
