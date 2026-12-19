unit CarsAssemble;

{$mode ObjFPC}{$H+}

interface

function SuccessRate(const speed : integer) : double;
function ProductionRatePerHour(const speed : integer) : double;
function WorkingItemsPerMinute(const speed : integer) : integer;

implementation

uses SysUtils;

function SuccessRate(const speed : integer) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := speed;
end;

function ProductionRatePerHour(const speed : integer) : double;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := speed;
end;

function WorkingItemsPerMinute(const speed : integer) : integer;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := speed;
end;

end.
