# Instructions

In this exercise, you will be organizing races between remote-controlled cars.
Each car has its own speed and battery drain.

Cars start with a full battery, at 100 percent.
Each time you drive a car with the remote control, it goes its speed in metres, and its battery goes down by its battery drain, in percent.
A car whose battery is below its battery drain cannot be driven any more.

Each race track has its own distance.
A car is tested by checking whether it can finish the track before its battery runs out.

The file `NeedForSpeed.pas` already declares two records, one for a car and one for a track, with every field an `integer`:

```pascal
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
```

A car's `battery` is its charge in percent, `batteryDrain` how much one drive uses, `speed` how many metres one drive goes, and `distance` how many metres it has driven so far.
Every car's `batteryDrain` is at least 1.

You have four tasks.

## 1. Create a remote-controlled car

Complete the `NewCar` function, which takes a car's speed in metres and its battery drain in percent, both `integer`s.
It returns a new car, a `TCar`, with a full battery and nothing driven yet.

```pascal
car := NewCar(5, 2);
car.battery      // => 100
car.batteryDrain // => 2
car.speed        // => 5
car.distance     // => 0
```

## 2. Create a race track

Complete the `NewTrack` function, which takes the track's distance in metres, an `integer`, and returns a new track, a `TTrack`.

```pascal
track := NewTrack(800);
track.distance // => 800
```

## 3. Drive the car

Complete the `Drive` procedure, which takes a car, a `TCar`, as a `var` parameter, and drives it once.
The car's distance goes up by its speed, and its battery goes down by its battery drain.
If the battery is below the battery drain, the car does not move, and nothing changes.

```pascal
car := NewCar(5, 2);
Drive(car);
car.battery  // => 98
car.distance // => 5
```

## 4. Check whether a car can finish a race

Complete the `CanFinish` function, which takes a car, a `TCar`, and a track, a `TTrack`.
It returns a `boolean`: `true` if the car can drive the whole distance of the track before its battery runs out, and `false` if it cannot.

The race starts at the starting line, so the distance the car has already driven does not matter.
The car's battery might not be full.

```pascal
CanFinish(NewCar(5, 2), NewTrack(100)) // => true
```
