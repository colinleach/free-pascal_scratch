# Instructions

In this exercise, you are playing a role-playing game named "Wizards and Warriors", in which you can play either a wizard or a warrior.

Warriors and wizards follow different rules for how many points of damage they deal.

For a warrior, these are the rules:

- deal 6 points of damage if the character they are attacking is not vulnerable;
- deal 10 points of damage if the character they are attacking is vulnerable.

For a wizard, these are the rules:

- deal 12 points of damage if the wizard has prepared a spell in advance;
- deal 3 points of damage if the wizard has not prepared a spell.

In general, characters are never vulnerable.
However, wizards *are* vulnerable if they have not prepared a spell.

The unit `WizardsAndWarriors` already declares three classes: `TCharacter`, and two classes derived from it, `TWarrior` and `TWizard`.
Their `private` sections have no fields yet: your job is to add the fields you need, and to write the body of each method.

## 1. Describe a character

Complete the constructor of `TCharacter`, `Create`, which takes the character's type, a `string`.
Then complete `TCharacter`'s override of `ToString`, which returns `'Character is a '` followed by the character's type.

Then complete the constructors of `TWarrior` and `TWizard`, which take no parameters, so that a warrior's type is `'Warrior'` and a wizard's is `'Wizard'`.

```pascal
warrior := TWarrior.Create;
warrior.ToString // => 'Character is a Warrior'
```

## 2. Make characters not vulnerable by default

Complete `TCharacter`'s virtual function `Vulnerable`, which returns a `boolean`: `false`, since characters are not vulnerable in general.

```pascal
warrior := TWarrior.Create;
warrior.Vulnerable // => false
```

## 3. Prepare a spell

Complete `TWizard`'s procedure `PrepareSpell`, which prepares a spell in advance.

A wizard is vulnerable until it prepares a spell, and from then on it is not.
`TWizard` does not yet override `Vulnerable`: add the override, both to the class declaration and as a method in the `implementation`, so that it returns `true` if the wizard has not prepared a spell, and `false` if it has.

```pascal
wizard := TWizard.Create;
wizard.Vulnerable // => true
wizard.PrepareSpell;
wizard.Vulnerable // => false
```

## 4. Calculate the damage points for a wizard

Complete `TWizard`'s override of `DamagePoints`, which takes the character being attacked, `target`, a `TCharacter`, and returns the damage points dealt, an `integer`: `12` if the wizard has prepared a spell, and `3` if not.

The stub already has compiler directives around this method, since a wizard's damage does not depend on `target`.

```pascal
wizard := TWizard.Create;
warrior := TWarrior.Create;
wizard.PrepareSpell;
wizard.DamagePoints(warrior) // => 12
```

## 5. Calculate the damage points for a warrior

Complete `TWarrior`'s override of `DamagePoints`, which takes the character being attacked, `target`, a `TCharacter`, and returns the damage points dealt, an `integer`: `10` if the target is vulnerable, and `6` if not.

```pascal
warrior := TWarrior.Create;
wizard := TWizard.Create;
warrior.DamagePoints(wizard) // => 10
```
