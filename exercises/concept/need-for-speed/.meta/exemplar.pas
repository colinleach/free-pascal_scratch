unit NeedForSpeed;

{$mode ObjFPC}{$H+}

interface

type
  TCar = record
    battery : integer;
    batteryDrain : integer;
    speed : integer;
    distance : integer;
  end;

  TTrack = record
    distance : integer;
  end;

function NewCar(const speed : integer; const batteryDrain : integer) : TCar;
function NewTrack(const distance : integer) : TTrack;
procedure Drive(var car : TCar);
function CanFinish(const car : TCar; const track : TTrack) : boolean;

implementation

function NewCar(const speed : integer; const batteryDrain : integer) : TCar;
begin
  result.battery := 100;
  result.batteryDrain := batteryDrain;
  result.speed := speed;
  result.distance := 0;
end;

function NewTrack(const distance : integer) : TTrack;
begin
  result.distance := distance;
end;

procedure Drive(var car : TCar);
begin
  if car.battery >= car.batteryDrain then
  begin
    car.battery := car.battery - car.batteryDrain;
    car.distance := car.distance + car.speed;
  end;
end;

function CanFinish(const car : TCar; const track : TTrack) : boolean;
begin
  result := (car.battery div car.batteryDrain) * car.speed >= track.distance;
end;

end.
