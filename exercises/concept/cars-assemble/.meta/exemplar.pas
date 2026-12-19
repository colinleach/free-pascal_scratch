unit CarsAssemble;

{$mode ObjFPC}{$H+}

interface

function SuccessRate(const speed : integer) : double;
function ProductionRatePerHour(const speed : integer) : double;
function WorkingItemsPerMinute(const speed : integer) : integer;

implementation

const
  CarsPerHourAtSpeedOne = 221;

function SuccessRate(const speed : integer) : double;
begin
  if speed = 0 then
    result := 0.0
  else if speed <= 4 then
    result := 1.0
  else if speed <= 8 then
    result := 0.9
  else if speed = 9 then
    result := 0.8
  else
    result := 0.77;
end;

function ProductionRatePerHour(const speed : integer) : double;
begin
  result := CarsPerHourAtSpeedOne * speed * SuccessRate(speed);
end;

function WorkingItemsPerMinute(const speed : integer) : integer;
begin
  result := Trunc(ProductionRatePerHour(speed) / 60);
end;

end.
