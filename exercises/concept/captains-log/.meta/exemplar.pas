unit CaptainsLog;

{$mode ObjFPC}{$H+}

interface

function RandomPlanet : string;
function RandomShipRegistryNumber : string;
function RandomStardate : double;
function RoundedStardate : double;
function ReplayStardate(const seed : integer) : double;

implementation

uses SysUtils, Math;

const
  PlanetaryClasses = 'DHJKLMNRTY';

function RandomPlanet : string;
begin
  result := Copy(PlanetaryClasses, Random(Length(PlanetaryClasses)) + 1, 1);
end;

function RandomShipRegistryNumber : string;
begin
  result := Format('NCC-%d', [RandomRange(1000, 10000)]);
end;

function RandomStardate : double;
begin
  result := 41000 + Random * 1000;
end;

function RoundedStardate : double;
begin
  result := 41000 + Random(10001) / 10;
end;

function ReplayStardate(const seed : integer) : double;
begin
  RandSeed := seed;
  result := RoundedStardate;
end;

end.
