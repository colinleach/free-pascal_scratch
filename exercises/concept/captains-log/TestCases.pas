unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  CaptainsLogTest = class(TTestCase)
  published
    // Task 1: Generate a random planet
    procedure every_planet_is_a_valid_class;
    procedure every_class_is_generated;
    procedure planets_are_spread_evenly;
    // Task 2: Generate a random starship registry number
    procedure registry_numbers_have_8_characters;
    procedure registry_numbers_start_with_ncc;
    procedure registry_numbers_are_from_1000_to_9999;
    procedure registry_numbers_cover_the_whole_range;
    // Task 3: Generate a random stardate
    procedure stardates_are_from_41000_to_42000;
    procedure stardates_are_spread_evenly;
    procedure stardates_have_fractions;
    // Task 4: Generate a rounded stardate
    procedure rounded_stardates_are_from_41000_to_42000;
    procedure rounded_stardates_have_one_decimal_place;
    procedure rounded_stardates_are_spread_evenly;
    procedure rounded_stardates_have_fractions;
    // Task 5: Replay a stardate
    procedure same_seed_gives_the_same_stardate;
    procedure different_seeds_give_different_stardates;
    procedure replay_works_after_other_random_values;
    procedure replayed_stardates_are_rounded;
  end;

implementation

uses SysUtils, CaptainsLog;

// Many of these tests check properties of many random results, rather than exact values.
// The test program never calls Randomize, so a solution gets the same results on every run.

const
  Repeats = 10000;
  PlanetaryClasses = 'DHJKLMNRTY';

function AllPlanetsValid : boolean;
var
  i : integer;
  planet : string;
begin
  result := true;
  for i := 1 to Repeats do
  begin
    planet := CaptainsLog.RandomPlanet;
    if (Length(planet) <> 1) or (Pos(planet, PlanetaryClasses) = 0) then
      result := false;
  end;
end;

function AllClassesGenerated : boolean;
var
  i : integer;
  seen : string;
begin
  seen := '';
  for i := 1 to Repeats do
    seen := seen + CaptainsLog.RandomPlanet;
  result := true;
  for i := 1 to Length(PlanetaryClasses) do
    if Pos(PlanetaryClasses[i], seen) = 0 then
      result := false;
end;

function PlanetsSpreadEvenly : boolean;
var
  i, j, count : integer;
  seen : string;
begin
  seen := '';
  for i := 1 to Repeats do
    seen := seen + CaptainsLog.RandomPlanet;
  // Each of the 10 classes should turn up about 1000 times in 10000.
  result := true;
  for i := 1 to Length(PlanetaryClasses) do
  begin
    count := 0;
    for j := 1 to Length(seen) do
      if seen[j] = PlanetaryClasses[i] then
        Inc(count);
    if Abs(count - 1000) > 200 then
      result := false;
  end;
end;

function AllRegistryNumbers(const check : integer) : boolean;
var
  i, number, smallest, largest : integer;
  registry : string;
begin
  result := true;
  smallest := MaxInt;
  largest := 0;
  for i := 1 to Repeats do
  begin
    registry := CaptainsLog.RandomShipRegistryNumber;
    case check of
      1: if Length(registry) <> 8 then
           result := false;
      2: if Copy(registry, 1, 4) <> 'NCC-' then
           result := false;
      3, 4:
        begin
          number := StrToIntDef(Copy(registry, 5, Length(registry)), -1);
          if (number < 1000) or (number > 9999) then
            result := false;
          if number < smallest then
            smallest := number;
          if number > largest then
            largest := number;
        end;
    end;
  end;
  if check = 4 then
    result := (smallest < 1100) and (largest > 9900);
end;

const
  Plain = 1;
  Rounded = 2;
  Replayed = 3;

function NextStardate(const kind : integer) : double;
begin
  case kind of
    Plain: result := CaptainsLog.RandomStardate;
    Rounded: result := CaptainsLog.RoundedStardate;
  else
    result := CaptainsLog.ReplayStardate(Random(1000000) + 1);
  end;
end;

function AllInRange(const kind : integer; const top : double; const includeTop : boolean) : boolean;
var
  i : integer;
  value : double;
begin
  result := true;
  for i := 1 to Repeats do
  begin
    value := NextStardate(kind);
    if (value < 41000) or (value > top) or ((value = top) and not includeTop) then
      result := false;
  end;
end;

function SpreadEvenly(const kind : integer) : boolean;
var
  i, low, middle, high : integer;
  value : double;
begin
  low := 0;
  middle := 0;
  high := 0;
  for i := 1 to Repeats do
  begin
    value := NextStardate(kind);
    if value < 41333.3 then
      Inc(low)
    else if value < 41666.7 then
      Inc(middle)
    else
      Inc(high);
  end;
  // Each third should get about 3333 of the 10000 values.
  result := (Abs(low - 3333) < 300) and (Abs(middle - 3333) < 300) and (Abs(high - 3333) < 300);
end;

function SomeHaveFractions(const kind : integer) : boolean;
var
  i : integer;
  value : double;
begin
  result := false;
  for i := 1 to Repeats do
  begin
    value := NextStardate(kind);
    if Frac(value) > 0.05 then
      result := true;
  end;
end;

function AllOneDecimalPlace(const kind : integer) : boolean;
var
  i : integer;
  value : double;
begin
  result := true;
  for i := 1 to Repeats do
  begin
    value := NextStardate(kind) * 10;
    if Abs(value - Round(value)) > 1e-6 then
      result := false;
  end;
end;

function ReplayAfterOtherValues : boolean;
var
  first, second : double;
begin
  first := CaptainsLog.ReplayStardate(2024);
  CaptainsLog.RandomPlanet;
  CaptainsLog.RandomStardate;
  CaptainsLog.RoundedStardate;
  second := CaptainsLog.ReplayStardate(2024);
  result := first = second;
end;

// Task 1: Generate a random planet

procedure CaptainsLogTest.every_planet_is_a_valid_class;
begin
  TapAssertTrue(Self, 'every planet is a valid class', true, AllPlanetsValid);
end;

procedure CaptainsLogTest.every_class_is_generated;
begin
  TapAssertTrue(Self, 'every class is generated', true, AllClassesGenerated);
end;

procedure CaptainsLogTest.planets_are_spread_evenly;
begin
  TapAssertTrue(Self, 'planets are spread evenly', true, PlanetsSpreadEvenly);
end;

// Task 2: Generate a random starship registry number

procedure CaptainsLogTest.registry_numbers_have_8_characters;
begin
  TapAssertTrue(Self, 'registry numbers have 8 characters', true, AllRegistryNumbers(1));
end;

procedure CaptainsLogTest.registry_numbers_start_with_ncc;
begin
  TapAssertTrue(Self, 'registry numbers start with NCC-', true, AllRegistryNumbers(2));
end;

procedure CaptainsLogTest.registry_numbers_are_from_1000_to_9999;
begin
  TapAssertTrue(Self, 'registry numbers are from 1000 to 9999', true, AllRegistryNumbers(3));
end;

procedure CaptainsLogTest.registry_numbers_cover_the_whole_range;
begin
  TapAssertTrue(Self, 'registry numbers cover the whole range', true, AllRegistryNumbers(4));
end;

// Task 3: Generate a random stardate

procedure CaptainsLogTest.stardates_are_from_41000_to_42000;
begin
  TapAssertTrue(Self, 'stardates are from 41000.0 to 42000.0', true, AllInRange(Plain, 42000, false));
end;

procedure CaptainsLogTest.stardates_are_spread_evenly;
begin
  TapAssertTrue(Self, 'stardates are spread evenly', true, SpreadEvenly(Plain));
end;

procedure CaptainsLogTest.stardates_have_fractions;
begin
  TapAssertTrue(Self, 'stardates have fractions', true, SomeHaveFractions(Plain));
end;

// Task 4: Generate a rounded stardate

procedure CaptainsLogTest.rounded_stardates_are_from_41000_to_42000;
begin
  TapAssertTrue(Self, 'rounded stardates are from 41000.0 to 42000.0', true, AllInRange(Rounded, 42000, true));
end;

procedure CaptainsLogTest.rounded_stardates_have_one_decimal_place;
begin
  TapAssertTrue(Self, 'rounded stardates have one decimal place', true, AllOneDecimalPlace(Rounded));
end;

procedure CaptainsLogTest.rounded_stardates_are_spread_evenly;
begin
  TapAssertTrue(Self, 'rounded stardates are spread evenly', true, SpreadEvenly(Rounded));
end;

procedure CaptainsLogTest.rounded_stardates_have_fractions;
begin
  TapAssertTrue(Self, 'rounded stardates have fractions', true, SomeHaveFractions(Rounded));
end;

// Task 5: Replay a stardate

procedure CaptainsLogTest.same_seed_gives_the_same_stardate;
begin
  TapAssertTrue(Self, 'same seed gives the same stardate', CaptainsLog.ReplayStardate(42), CaptainsLog.ReplayStardate(42), 0.0001);
end;

procedure CaptainsLogTest.different_seeds_give_different_stardates;
begin
  TapAssertTrue(Self, 'different seeds give different stardates', false, CaptainsLog.ReplayStardate(1) = CaptainsLog.ReplayStardate(2));
end;

procedure CaptainsLogTest.replay_works_after_other_random_values;
begin
  TapAssertTrue(Self, 'replay works after other random values', true, ReplayAfterOtherValues);
end;

procedure CaptainsLogTest.replayed_stardates_are_rounded;
begin
  TapAssertTrue(Self, 'replayed stardates are rounded', true, AllOneDecimalPlace(Replayed));
end;

initialization
RegisterTest(CaptainsLogTest);

end.
