unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  WizardsAndWarriors2Test = class(TTestCase)
  published
    // Task 1: Describe a character
    procedure describe_a_warrior;
    procedure describe_a_wizard;
    procedure describe_a_new_character;
    // Task 2: Describe a destination
    procedure describe_a_small_town;
    procedure describe_a_large_town;
    procedure describe_a_city;
    // Task 3: Describe the travel method
    procedure describe_walking;
    procedure describe_riding_on_horseback;
    // Task 4: Describe a character traveling to a destination
    procedure describe_a_wizard_riding_to_a_town;
    procedure describe_a_warrior_walking_to_a_town;
    procedure describe_a_new_character_riding_to_a_city;
    // Task 5: Describe a journey without the travel method
    procedure describe_a_warrior_going_to_a_town;
    procedure describe_a_wizard_going_to_a_city;
    procedure describe_a_new_character_going_to_a_town;
  end;

implementation

uses WizardsAndWarriors2;

// Builds a character for a test.
function MakeCharacter(const characterClass : string; const level, hitPoints : integer) : TCharacter;
begin
  result.characterClass := characterClass;
  result.level := level;
  result.hitPoints := hitPoints;
end;

// Builds a destination for a test.
function MakeDestination(const name : string; const inhabitants : integer) : TDestination;
begin
  result.name := name;
  result.inhabitants := inhabitants;
end;

// Task 1: Describe a character

procedure WizardsAndWarriors2Test.describe_a_warrior;
begin
  TapAssertTrue(Self, 'describe a warrior',
    'You are a level 16 Warrior with 89 hit points.',
    WizardsAndWarriors2.Describe(MakeCharacter('Warrior', 16, 89)));
end;

procedure WizardsAndWarriors2Test.describe_a_wizard;
begin
  TapAssertTrue(Self, 'describe a wizard',
    'You are a level 7 Wizard with 33 hit points.',
    WizardsAndWarriors2.Describe(MakeCharacter('Wizard', 7, 33)));
end;

procedure WizardsAndWarriors2Test.describe_a_new_character;
begin
  TapAssertTrue(Self, 'describe a new character',
    'You are a level 1 Ranger with 10 hit points.',
    WizardsAndWarriors2.Describe(MakeCharacter('Ranger', 1, 10)));
end;

// Task 2: Describe a destination

procedure WizardsAndWarriors2Test.describe_a_small_town;
begin
  TapAssertTrue(Self, 'describe a small town',
    'You have arrived at Tol Honeth, which has 41 inhabitants.',
    WizardsAndWarriors2.Describe(MakeDestination('Tol Honeth', 41)));
end;

procedure WizardsAndWarriors2Test.describe_a_large_town;
begin
  TapAssertTrue(Self, 'describe a large town',
    'You have arrived at Ashaba, which has 1500 inhabitants.',
    WizardsAndWarriors2.Describe(MakeDestination('Ashaba', 1500)));
end;

procedure WizardsAndWarriors2Test.describe_a_city;
begin
  TapAssertTrue(Self, 'describe a city',
    'You have arrived at Muros, which has 732000 inhabitants.',
    WizardsAndWarriors2.Describe(MakeDestination('Muros', 732000)));
end;

// Task 3: Describe the travel method

procedure WizardsAndWarriors2Test.describe_walking;
begin
  TapAssertTrue(Self, 'describe walking',
    'You are traveling to your destination by walking.',
    WizardsAndWarriors2.Describe(tmWalking));
end;

procedure WizardsAndWarriors2Test.describe_riding_on_horseback;
begin
  TapAssertTrue(Self, 'describe riding on horseback',
    'You are traveling to your destination on horseback.',
    WizardsAndWarriors2.Describe(tmHorseback));
end;

// Task 4: Describe a character traveling to a destination

procedure WizardsAndWarriors2Test.describe_a_wizard_riding_to_a_town;
begin
  TapAssertTrue(Self, 'describe a wizard riding to a town',
    'You are a level 20 Wizard with 120 hit points. You are traveling to your destination on horseback. You have arrived at Camaar, which has 999 inhabitants.',
    WizardsAndWarriors2.Describe(MakeCharacter('Wizard', 20, 120), MakeDestination('Camaar', 999), tmHorseback));
end;

procedure WizardsAndWarriors2Test.describe_a_warrior_walking_to_a_town;
begin
  TapAssertTrue(Self, 'describe a warrior walking to a town',
    'You are a level 3 Warrior with 42 hit points. You are traveling to your destination by walking. You have arrived at Sendaria, which has 250 inhabitants.',
    WizardsAndWarriors2.Describe(MakeCharacter('Warrior', 3, 42), MakeDestination('Sendaria', 250), tmWalking));
end;

procedure WizardsAndWarriors2Test.describe_a_new_character_riding_to_a_city;
begin
  TapAssertTrue(Self, 'describe a new character riding to a city',
    'You are a level 1 Ranger with 10 hit points. You are traveling to your destination on horseback. You have arrived at Muros, which has 732000 inhabitants.',
    WizardsAndWarriors2.Describe(MakeCharacter('Ranger', 1, 10), MakeDestination('Muros', 732000), tmHorseback));
end;

// Task 5: Describe a journey without the travel method

procedure WizardsAndWarriors2Test.describe_a_warrior_going_to_a_town;
begin
  TapAssertTrue(Self, 'describe a warrior going to a town',
    'You are a level 1 Warrior with 30 hit points. You are traveling to your destination by walking. You have arrived at Vo Mimbre, which has 332 inhabitants.',
    WizardsAndWarriors2.Describe(MakeCharacter('Warrior', 1, 30), MakeDestination('Vo Mimbre', 332)));
end;

procedure WizardsAndWarriors2Test.describe_a_wizard_going_to_a_city;
begin
  TapAssertTrue(Self, 'describe a wizard going to a city',
    'You are a level 12 Wizard with 64 hit points. You are traveling to your destination by walking. You have arrived at Muros, which has 732000 inhabitants.',
    WizardsAndWarriors2.Describe(MakeCharacter('Wizard', 12, 64), MakeDestination('Muros', 732000)));
end;

procedure WizardsAndWarriors2Test.describe_a_new_character_going_to_a_town;
begin
  TapAssertTrue(Self, 'describe a new character going to a town',
    'You are a level 1 Ranger with 10 hit points. You are traveling to your destination by walking. You have arrived at Ashaba, which has 1500 inhabitants.',
    WizardsAndWarriors2.Describe(MakeCharacter('Ranger', 1, 10), MakeDestination('Ashaba', 1500)));
end;

initialization
RegisterTest(WizardsAndWarriors2Test);

end.
