unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  AnnalynsInfiltrationTest = class(TTestCase)
  published
    // Task 1: Check if the 'Fast Attack' option should be shown
    procedure fast_attack_not_possible_when_knight_awake;
    procedure fast_attack_possible_when_knight_asleep;
    // Task 2: Check if the 'Spy' option should be shown
    procedure spy_when_nobody_awake;
    procedure spy_when_prisoner_awake;
    procedure spy_when_archer_awake;
    procedure spy_when_archer_and_prisoner_awake;
    procedure spy_when_knight_awake;
    procedure spy_when_knight_and_prisoner_awake;
    procedure spy_when_knight_and_archer_awake;
    procedure spy_when_everyone_awake;
    // Task 3: Check if the 'Signal Prisoner' option should be shown
    procedure signal_prisoner_when_nobody_awake;
    procedure signal_prisoner_when_prisoner_awake;
    procedure signal_prisoner_when_archer_awake;
    procedure signal_prisoner_when_everyone_awake;
    // Task 4: Check if the 'Free Prisoner' option should be shown
    procedure free_prisoner_when_nobody_awake_without_dog;
    procedure free_prisoner_when_nobody_awake_with_dog;
    procedure free_prisoner_when_prisoner_awake_without_dog;
    procedure free_prisoner_when_prisoner_awake_with_dog;
    procedure free_prisoner_when_archer_awake_without_dog;
    procedure free_prisoner_when_archer_awake_with_dog;
    procedure free_prisoner_when_archer_and_prisoner_awake_without_dog;
    procedure free_prisoner_when_archer_and_prisoner_awake_with_dog;
    procedure free_prisoner_when_knight_awake_without_dog;
    procedure free_prisoner_when_knight_awake_with_dog;
    procedure free_prisoner_when_knight_and_prisoner_awake_without_dog;
    procedure free_prisoner_when_knight_and_prisoner_awake_with_dog;
    procedure free_prisoner_when_knight_and_archer_awake_without_dog;
    procedure free_prisoner_when_knight_and_archer_awake_with_dog;
    procedure free_prisoner_when_everyone_awake_without_dog;
    procedure free_prisoner_when_everyone_awake_with_dog;
  end;

implementation

uses AnnalynsInfiltration;

// Task 1: Check if the 'Fast Attack' option should be shown

procedure AnnalynsInfiltrationTest.fast_attack_not_possible_when_knight_awake;
begin
  TapAssertTrue(Self, 'fast attack not possible when knight awake', false, AnnalynsInfiltration.CanFastAttack(true));
end;

procedure AnnalynsInfiltrationTest.fast_attack_possible_when_knight_asleep;
begin
  TapAssertTrue(Self, 'fast attack possible when knight asleep', true, AnnalynsInfiltration.CanFastAttack(false));
end;

// Task 2: Check if the 'Spy' option should be shown

procedure AnnalynsInfiltrationTest.spy_when_nobody_awake;
begin
  TapAssertTrue(Self, 'spy when nobody awake', false, AnnalynsInfiltration.CanSpy(false, false, false));
end;

procedure AnnalynsInfiltrationTest.spy_when_prisoner_awake;
begin
  TapAssertTrue(Self, 'spy when prisoner awake', true, AnnalynsInfiltration.CanSpy(false, false, true));
end;

procedure AnnalynsInfiltrationTest.spy_when_archer_awake;
begin
  TapAssertTrue(Self, 'spy when archer awake', true, AnnalynsInfiltration.CanSpy(false, true, false));
end;

procedure AnnalynsInfiltrationTest.spy_when_archer_and_prisoner_awake;
begin
  TapAssertTrue(Self, 'spy when archer and prisoner awake', true, AnnalynsInfiltration.CanSpy(false, true, true));
end;

procedure AnnalynsInfiltrationTest.spy_when_knight_awake;
begin
  TapAssertTrue(Self, 'spy when knight awake', true, AnnalynsInfiltration.CanSpy(true, false, false));
end;

procedure AnnalynsInfiltrationTest.spy_when_knight_and_prisoner_awake;
begin
  TapAssertTrue(Self, 'spy when knight and prisoner awake', true, AnnalynsInfiltration.CanSpy(true, false, true));
end;

procedure AnnalynsInfiltrationTest.spy_when_knight_and_archer_awake;
begin
  TapAssertTrue(Self, 'spy when knight and archer awake', true, AnnalynsInfiltration.CanSpy(true, true, false));
end;

procedure AnnalynsInfiltrationTest.spy_when_everyone_awake;
begin
  TapAssertTrue(Self, 'spy when everyone awake', true, AnnalynsInfiltration.CanSpy(true, true, true));
end;

// Task 3: Check if the 'Signal Prisoner' option should be shown

procedure AnnalynsInfiltrationTest.signal_prisoner_when_nobody_awake;
begin
  TapAssertTrue(Self, 'signal prisoner when nobody awake', false, AnnalynsInfiltration.CanSignalPrisoner(false, false));
end;

procedure AnnalynsInfiltrationTest.signal_prisoner_when_prisoner_awake;
begin
  TapAssertTrue(Self, 'signal prisoner when prisoner awake', true, AnnalynsInfiltration.CanSignalPrisoner(false, true));
end;

procedure AnnalynsInfiltrationTest.signal_prisoner_when_archer_awake;
begin
  TapAssertTrue(Self, 'signal prisoner when archer awake', false, AnnalynsInfiltration.CanSignalPrisoner(true, false));
end;

procedure AnnalynsInfiltrationTest.signal_prisoner_when_everyone_awake;
begin
  TapAssertTrue(Self, 'signal prisoner when everyone awake', false, AnnalynsInfiltration.CanSignalPrisoner(true, true));
end;

// Task 4: Check if the 'Free Prisoner' option should be shown

procedure AnnalynsInfiltrationTest.free_prisoner_when_nobody_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when nobody awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(false, false, false, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_nobody_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when nobody awake with dog', true, AnnalynsInfiltration.CanFreePrisoner(false, false, false, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_prisoner_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when prisoner awake without dog', true, AnnalynsInfiltration.CanFreePrisoner(false, false, true, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_prisoner_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when prisoner awake with dog', true, AnnalynsInfiltration.CanFreePrisoner(false, false, true, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_archer_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when archer awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(false, true, false, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_archer_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when archer awake with dog', false, AnnalynsInfiltration.CanFreePrisoner(false, true, false, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_archer_and_prisoner_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when archer and prisoner awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(false, true, true, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_archer_and_prisoner_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when archer and prisoner awake with dog', false, AnnalynsInfiltration.CanFreePrisoner(false, true, true, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_knight_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when knight awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(true, false, false, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_knight_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when knight awake with dog', true, AnnalynsInfiltration.CanFreePrisoner(true, false, false, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_knight_and_prisoner_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when knight and prisoner awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(true, false, true, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_knight_and_prisoner_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when knight and prisoner awake with dog', true, AnnalynsInfiltration.CanFreePrisoner(true, false, true, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_knight_and_archer_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when knight and archer awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(true, true, false, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_knight_and_archer_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when knight and archer awake with dog', false, AnnalynsInfiltration.CanFreePrisoner(true, true, false, true));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_everyone_awake_without_dog;
begin
  TapAssertTrue(Self, 'free prisoner when everyone awake without dog', false, AnnalynsInfiltration.CanFreePrisoner(true, true, true, false));
end;

procedure AnnalynsInfiltrationTest.free_prisoner_when_everyone_awake_with_dog;
begin
  TapAssertTrue(Self, 'free prisoner when everyone awake with dog', false, AnnalynsInfiltration.CanFreePrisoner(true, true, true, true));
end;

initialization
RegisterTest(AnnalynsInfiltrationTest);

end.
