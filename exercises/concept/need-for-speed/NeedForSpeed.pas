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

uses SysUtils;

function NewCar(const speed : integer; const batteryDrain : integer) : TCar;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result.battery := speed - batteryDrain;
end;

function NewTrack(const distance : integer) : TTrack;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result.distance := -distance;
end;

procedure Drive(var car : TCar);
begin
  raise ENotImplemented.Create('Please implement your solution.'); car.speed := car.speed;
end;

function CanFinish(const car : TCar; const track : TTrack) : boolean;
begin
  raise ENotImplemented.Create('Please implement your solution.'); result := car.speed = track.distance;
end;

end.
