unit TestCases;

{$mode ObjFPC}{$H+}

interface

uses FPCUnit, TestRegistry, FPCUnitTestUtils;

type
  WizardsAndWarriorsTest = class(TTestCase)
  published
    // Task 1: Describe a character
    procedure describe_a_warrior;
    procedure describe_a_wizard;
    procedure describe_a_warrior_as_a_character;
    procedure describe_a_wizard_as_an_object;
    // Task 2: Make characters not vulnerable by default
    procedure warrior_is_not_vulnerable;
    procedure warrior_as_a_character_is_not_vulnerable;
    procedure warrior_as_an_object_is_not_vulnerable;
    // Task 3: Prepare a spell
    procedure wizard_with_a_spell_is_not_vulnerable;
    procedure wizard_without_a_spell_is_vulnerable;
    procedure wizard_as_a_character_is_vulnerable;
    procedure wizard_as_a_character_with_a_spell;
    procedure each_wizard_prepares_its_own_spell;
    // Task 4: Calculate the damage points for a wizard
    procedure wizard_with_a_spell_deals_12;
    procedure wizard_without_a_spell_deals_3;
    procedure wizard_with_a_spell_attacks_a_wizard;
    procedure wizard_without_a_spell_attacks_a_wizard;
    procedure wizard_as_a_character_deals_12;
    // Task 5: Calculate the damage points for a warrior
    procedure warrior_attacks_a_vulnerable_wizard;
    procedure warrior_attacks_a_wizard_with_a_spell;
    procedure warrior_attacks_a_warrior;
    procedure warrior_as_a_character_attacks_a_wizard;
  end;

implementation

uses WizardsAndWarriors;

// Task 1: Describe a character

procedure WizardsAndWarriorsTest.describe_a_warrior;
var
  warrior : TWarrior;
begin
  warrior := TWarrior.Create;
  try
    TapAssertTrue(Self, 'describe a warrior', 'Character is a Warrior', warrior.ToString);
  finally
    warrior.Free;
  end;
end;

procedure WizardsAndWarriorsTest.describe_a_wizard;
var
  wizard : TWizard;
begin
  wizard := TWizard.Create;
  try
    TapAssertTrue(Self, 'describe a wizard', 'Character is a Wizard', wizard.ToString);
  finally
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.describe_a_warrior_as_a_character;
var
  character : TCharacter;
begin
  character := TWarrior.Create;
  try
    TapAssertTrue(Self, 'describe a warrior as a character', 'Character is a Warrior', character.ToString);
  finally
    character.Free;
  end;
end;

procedure WizardsAndWarriorsTest.describe_a_wizard_as_an_object;
var
  thing : TObject;
begin
  thing := TWizard.Create;
  try
    TapAssertTrue(Self, 'describe a wizard as an object', 'Character is a Wizard', thing.ToString);
  finally
    thing.Free;
  end;
end;

// Task 2: Make characters not vulnerable by default

procedure WizardsAndWarriorsTest.warrior_is_not_vulnerable;
var
  warrior : TWarrior;
begin
  warrior := TWarrior.Create;
  try
    TapAssertTrue(Self, 'warrior is not vulnerable', false, warrior.Vulnerable);
  finally
    warrior.Free;
  end;
end;

procedure WizardsAndWarriorsTest.warrior_as_a_character_is_not_vulnerable;
var
  character : TCharacter;
begin
  character := TWarrior.Create;
  try
    TapAssertTrue(Self, 'warrior as a character is not vulnerable', false, character.Vulnerable);
  finally
    character.Free;
  end;
end;

procedure WizardsAndWarriorsTest.warrior_as_an_object_is_not_vulnerable;
var
  thing : TObject;
begin
  thing := TWarrior.Create;
  try
    TapAssertTrue(Self, 'warrior as an object is not vulnerable', false, (thing as TCharacter).Vulnerable);
  finally
    thing.Free;
  end;
end;

// Task 3: Prepare a spell

procedure WizardsAndWarriorsTest.wizard_with_a_spell_is_not_vulnerable;
var
  wizard : TWizard;
begin
  wizard := TWizard.Create;
  try
    wizard.PrepareSpell;
    TapAssertTrue(Self, 'wizard with a spell is not vulnerable', false, wizard.Vulnerable);
  finally
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_without_a_spell_is_vulnerable;
var
  wizard : TWizard;
begin
  wizard := TWizard.Create;
  try
    TapAssertTrue(Self, 'wizard without a spell is vulnerable', true, wizard.Vulnerable);
  finally
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_as_a_character_is_vulnerable;
var
  character : TCharacter;
begin
  character := TWizard.Create;
  try
    TapAssertTrue(Self, 'wizard as a character is vulnerable', true, character.Vulnerable);
  finally
    character.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_as_a_character_with_a_spell;
var
  wizard : TWizard;
  character : TCharacter;
begin
  wizard := TWizard.Create;
  try
    wizard.PrepareSpell;
    character := wizard;
    TapAssertTrue(Self, 'wizard as a character with a spell', false, character.Vulnerable);
  finally
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.each_wizard_prepares_its_own_spell;
var
  wizard : TWizard;
  other : TWizard;
begin
  other := nil;
  wizard := TWizard.Create;
  try
    other := TWizard.Create;
    other.PrepareSpell;
    TapAssertTrue(Self, 'each wizard prepares its own spell', true, wizard.Vulnerable);
  finally
    other.Free;
    wizard.Free;
  end;
end;

// Task 4: Calculate the damage points for a wizard

procedure WizardsAndWarriorsTest.wizard_with_a_spell_deals_12;
var
  wizard : TWizard;
  warrior : TWarrior;
begin
  warrior := nil;
  wizard := TWizard.Create;
  try
    warrior := TWarrior.Create;
    wizard.PrepareSpell;
    TapAssertTrue(Self, 'wizard with a spell deals 12', 12, wizard.DamagePoints(warrior));
  finally
    warrior.Free;
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_without_a_spell_deals_3;
var
  wizard : TWizard;
  warrior : TWarrior;
begin
  warrior := nil;
  wizard := TWizard.Create;
  try
    warrior := TWarrior.Create;
    TapAssertTrue(Self, 'wizard without a spell deals 3', 3, wizard.DamagePoints(warrior));
  finally
    warrior.Free;
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_with_a_spell_attacks_a_wizard;
var
  wizard : TWizard;
  other : TWizard;
begin
  other := nil;
  wizard := TWizard.Create;
  try
    other := TWizard.Create;
    wizard.PrepareSpell;
    TapAssertTrue(Self, 'wizard with a spell attacks a wizard', 12, wizard.DamagePoints(other));
  finally
    other.Free;
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_without_a_spell_attacks_a_wizard;
var
  wizard : TWizard;
  other : TWizard;
begin
  other := nil;
  wizard := TWizard.Create;
  try
    other := TWizard.Create;
    other.PrepareSpell;
    TapAssertTrue(Self, 'wizard without a spell attacks a wizard', 3, wizard.DamagePoints(other));
  finally
    other.Free;
    wizard.Free;
  end;
end;

procedure WizardsAndWarriorsTest.wizard_as_a_character_deals_12;
var
  wizard : TWizard;
  character : TCharacter;
  warrior : TWarrior;
begin
  warrior := nil;
  wizard := TWizard.Create;
  try
    warrior := TWarrior.Create;
    wizard.PrepareSpell;
    character := wizard;
    TapAssertTrue(Self, 'wizard as a character deals 12', 12, character.DamagePoints(warrior));
  finally
    warrior.Free;
    wizard.Free;
  end;
end;

// Task 5: Calculate the damage points for a warrior

procedure WizardsAndWarriorsTest.warrior_attacks_a_vulnerable_wizard;
var
  warrior : TWarrior;
  wizard : TWizard;
begin
  wizard := nil;
  warrior := TWarrior.Create;
  try
    wizard := TWizard.Create;
    TapAssertTrue(Self, 'warrior attacks a vulnerable wizard', 10, warrior.DamagePoints(wizard));
  finally
    wizard.Free;
    warrior.Free;
  end;
end;

procedure WizardsAndWarriorsTest.warrior_attacks_a_wizard_with_a_spell;
var
  warrior : TWarrior;
  wizard : TWizard;
begin
  wizard := nil;
  warrior := TWarrior.Create;
  try
    wizard := TWizard.Create;
    wizard.PrepareSpell;
    TapAssertTrue(Self, 'warrior attacks a wizard with a spell', 6, warrior.DamagePoints(wizard));
  finally
    wizard.Free;
    warrior.Free;
  end;
end;

procedure WizardsAndWarriorsTest.warrior_attacks_a_warrior;
var
  warrior : TWarrior;
  other : TWarrior;
begin
  other := nil;
  warrior := TWarrior.Create;
  try
    other := TWarrior.Create;
    TapAssertTrue(Self, 'warrior attacks a warrior', 6, warrior.DamagePoints(other));
  finally
    other.Free;
    warrior.Free;
  end;
end;

procedure WizardsAndWarriorsTest.warrior_as_a_character_attacks_a_wizard;
var
  character : TCharacter;
  wizard : TWizard;
begin
  wizard := nil;
  character := TWarrior.Create;
  try
    wizard := TWizard.Create;
    TapAssertTrue(Self, 'warrior as a character attacks a wizard', 10, character.DamagePoints(wizard));
  finally
    wizard.Free;
    character.Free;
  end;
end;

initialization
RegisterTest(WizardsAndWarriorsTest);

end.
