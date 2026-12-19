# Instructions

In this exercise, you are playing a role-playing game named "Wizards and Warriors" with your best friends.
You are the Game Master, the person whose job is to make the game world come alive for the players.
A key part of this is describing the game to the players: a character's status, what the town they are visiting looks like, and so on.

The unit already declares the types of the game:

```pascal
type
  TCharacter = record
    characterClass : string;
    level : integer;
    hitPoints : integer;
  end;

  TDestination = record
    name : string;
    inhabitants : integer;
  end;

  TTravelMethod = (tmWalking, tmHorseback);
```

You have five tasks, each of which describes a part of the game to the players.
Every task is a function named `Describe`, which returns a string: the five functions are overloads, with different parameters.

## 1. Describe a character

Each character has a class, a level and a number of hit points, and is described as `'You are a level <LEVEL> <CLASS> with <HIT_POINTS> hit points.'`.

Implement the `Describe` function that takes a `TCharacter` as its only parameter, and returns its description.

```pascal
character.characterClass := 'Wizard';
character.level := 4;
character.hitPoints := 28;

Describe(character)
// => 'You are a level 4 Wizard with 28 hit points.'
```

## 2. Describe a destination

Each destination has a name and a number of inhabitants, and is described as `'You have arrived at <NAME>, which has <INHABITANTS> inhabitants.'`.

Implement the `Describe` function that takes a `TDestination` as its only parameter, and returns its description.

```pascal
destination.name := 'Muros';
destination.inhabitants := 732;

Describe(destination)
// => 'You have arrived at Muros, which has 732 inhabitants.'
```

## 3. Describe the travel method

Characters can travel to a destination in one of two ways:

- walking, described as `'You are traveling to your destination by walking.'`;
- on horseback, described as `'You are traveling to your destination on horseback.'`.

Implement the `Describe` function that takes a `TTravelMethod` as its only parameter, and returns its description.

```pascal
Describe(tmHorseback)
// => 'You are traveling to your destination on horseback.'
```

## 4. Describe a character traveling to a destination

A character traveling to a destination is described by joining the three descriptions with a space between each: `'<CHARACTER> <TRAVEL_METHOD> <DESTINATION>'`.

Implement the `Describe` function that takes a `TCharacter`, a `TDestination` and a `TTravelMethod`, in that order, and returns the description.

With `character` and `destination` from the examples in tasks 1 and 2:

```pascal
Describe(character, destination, tmHorseback)
// => 'You are a level 4 Wizard with 28 hit points. You are traveling to your destination on horseback. You have arrived at Muros, which has 732 inhabitants.'
```

## 5. Describe a journey without the travel method

Most characters walk to their destination.
To save time, players can leave out their travel method, and walking is then assumed.

Implement the `Describe` function that takes a `TCharacter` and a `TDestination`, in that order, and returns the description of the character walking there.

With the same `character` and `destination`:

```pascal
Describe(character, destination)
// => 'You are a level 4 Wizard with 28 hit points. You are traveling to your destination by walking. You have arrived at Muros, which has 732 inhabitants.'
```
