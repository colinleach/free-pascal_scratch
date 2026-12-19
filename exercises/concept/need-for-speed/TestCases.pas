unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  NeedForSpeedTest = class(TTestCase)
  published
    // Task 1: Create a remote-controlled car
    procedure create_a_new_car;
    procedure create_a_fast_car_with_a_big_battery_drain;
    procedure create_a_slow_car_with_a_small_battery_drain;
    // Task 2: Create a race track
    procedure create_a_long_track;
    procedure create_a_short_track;
    procedure create_a_track_of_one_metre;
    // Task 3: Drive the car
    procedure drive_with_a_full_battery;
    procedure drive_with_exactly_enough_battery;
    procedure drive_with_the_battery_below_the_drain;
    procedure drive_with_the_battery_just_below_the_drain;
    procedure drive_after_some_distance_with_a_drained_battery;
    procedure drive_after_some_distance_with_a_full_battery;
    procedure drive_twice;
    // Task 4: Check whether a car can finish a race
    procedure car_can_easily_finish;
    procedure car_can_finish_just_as_the_battery_runs_out;
    procedure car_cannot_finish;
    procedure car_with_a_part_charged_battery_can_finish;
    procedure car_with_a_part_charged_battery_cannot_finish;
    procedure car_with_a_flat_battery_cannot_finish;
  end;

implementation

uses SysUtils, NeedForSpeed;

// TapAssertTrue cannot compare a TCar, so the tests compare it as text.
function CarText(const car : TCar) : string;
begin
  result := 'battery ' + IntToStr(car.battery) + ', battery drain ' + IntToStr(car.batteryDrain) +
    ', speed ' + IntToStr(car.speed) + ', distance ' + IntToStr(car.distance);
end;

// Builds a car in any state, without calling NewCar.
function MakeCar(const battery, batteryDrain, speed, distance : integer) : TCar;
begin
  result.battery := battery;
  result.batteryDrain := batteryDrain;
  result.speed := speed;
  result.distance := distance;
end;

// Task 1: Create a remote-controlled car

procedure NeedForSpeedTest.create_a_new_car;
begin
  TapAssertTrue(Self, 'create a new car', 'battery 100, battery drain 2, speed 5, distance 0', CarText(NeedForSpeed.NewCar(5, 2)));
end;

procedure NeedForSpeedTest.create_a_fast_car_with_a_big_battery_drain;
begin
  TapAssertTrue(Self, 'create a fast car with a big battery drain', 'battery 100, battery drain 25, speed 30, distance 0', CarText(NeedForSpeed.NewCar(30, 25)));
end;

procedure NeedForSpeedTest.create_a_slow_car_with_a_small_battery_drain;
begin
  TapAssertTrue(Self, 'create a slow car with a small battery drain', 'battery 100, battery drain 1, speed 1, distance 0', CarText(NeedForSpeed.NewCar(1, 1)));
end;

// Task 2: Create a race track

procedure NeedForSpeedTest.create_a_long_track;
begin
  TapAssertTrue(Self, 'create a long track', 800, NeedForSpeed.NewTrack(800).distance);
end;

procedure NeedForSpeedTest.create_a_short_track;
begin
  TapAssertTrue(Self, 'create a short track', 360, NeedForSpeed.NewTrack(360).distance);
end;

procedure NeedForSpeedTest.create_a_track_of_one_metre;
begin
  TapAssertTrue(Self, 'create a track of one metre', 1, NeedForSpeed.NewTrack(1).distance);
end;

// Task 3: Drive the car

procedure NeedForSpeedTest.drive_with_a_full_battery;
var
  car : TCar;
begin
  car := MakeCar(100, 2, 5, 0);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive with a full battery', 'battery 98, battery drain 2, speed 5, distance 5', CarText(car));
end;

procedure NeedForSpeedTest.drive_with_exactly_enough_battery;
var
  car : TCar;
begin
  car := MakeCar(10, 10, 18, 0);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive with exactly enough battery', 'battery 0, battery drain 10, speed 18, distance 18', CarText(car));
end;

procedure NeedForSpeedTest.drive_with_the_battery_below_the_drain;
var
  car : TCar;
begin
  car := MakeCar(3, 7, 5, 0);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive with the battery below the drain', 'battery 3, battery drain 7, speed 5, distance 0', CarText(car));
end;

procedure NeedForSpeedTest.drive_with_the_battery_just_below_the_drain;
var
  car : TCar;
begin
  car := MakeCar(4, 5, 5, 0);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive with the battery just below the drain', 'battery 4, battery drain 5, speed 5, distance 0', CarText(car));
end;

procedure NeedForSpeedTest.drive_after_some_distance_with_a_drained_battery;
var
  car : TCar;
begin
  car := MakeCar(2, 3, 5, 1);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive after some distance with a drained battery', 'battery 2, battery drain 3, speed 5, distance 1', CarText(car));
end;

procedure NeedForSpeedTest.drive_after_some_distance_with_a_full_battery;
var
  car : TCar;
begin
  car := MakeCar(100, 3, 5, 1);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive after some distance with a full battery', 'battery 97, battery drain 3, speed 5, distance 6', CarText(car));
end;

procedure NeedForSpeedTest.drive_twice;
var
  car : TCar;
begin
  car := MakeCar(100, 2, 5, 0);
  NeedForSpeed.Drive(car);
  NeedForSpeed.Drive(car);
  TapAssertTrue(Self, 'drive twice', 'battery 96, battery drain 2, speed 5, distance 10', CarText(car));
end;

// Task 4: Check whether a car can finish a race

procedure NeedForSpeedTest.car_can_easily_finish;
begin
  TapAssertTrue(Self, 'car can easily finish', true, NeedForSpeed.CanFinish(MakeCar(100, 2, 5, 20), NeedForSpeed.NewTrack(30)));
end;

procedure NeedForSpeedTest.car_can_finish_just_as_the_battery_runs_out;
begin
  TapAssertTrue(Self, 'car can finish just as the battery runs out', true, NeedForSpeed.CanFinish(MakeCar(100, 5, 5, 20), NeedForSpeed.NewTrack(100)));
end;

procedure NeedForSpeedTest.car_cannot_finish;
begin
  TapAssertTrue(Self, 'car cannot finish', false, NeedForSpeed.CanFinish(MakeCar(100, 6, 2, 5), NeedForSpeed.NewTrack(80)));
end;

procedure NeedForSpeedTest.car_with_a_part_charged_battery_can_finish;
begin
  TapAssertTrue(Self, 'car with a part-charged battery can finish', true, NeedForSpeed.CanFinish(MakeCar(25, 3, 2, 0), NeedForSpeed.NewTrack(16)));
end;

procedure NeedForSpeedTest.car_with_a_part_charged_battery_cannot_finish;
begin
  TapAssertTrue(Self, 'car with a part-charged battery cannot finish', false, NeedForSpeed.CanFinish(MakeCar(25, 3, 2, 0), NeedForSpeed.NewTrack(24)));
end;

procedure NeedForSpeedTest.car_with_a_flat_battery_cannot_finish;
begin
  TapAssertTrue(Self, 'car with a flat battery cannot finish', false, NeedForSpeed.CanFinish(MakeCar(0, 3, 2, 0), NeedForSpeed.NewTrack(2)));
end;

initialization
RegisterTest(NeedForSpeedTest);

end.
