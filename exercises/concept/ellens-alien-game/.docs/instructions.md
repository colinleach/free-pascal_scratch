# Instructions

Ellen is making a game where the player has to fight aliens.
She has just learned about classes, and is eager to use them in her program.

To Ellen's delight, you have offered to help, and she has given you the task of programming the aliens that the player has to fight.

The unit `EllensAlienGame` already declares the class `TAlien`, with its methods.
Its `private` section is empty: your job is to add the fields, and to write the body of each method.

## 1. Create an alien

Add three `private` fields to the `TAlien` class, all of them `integer`:

- the alien's x coordinate;
- the alien's y coordinate;
- the alien's health, which starts at `3` for every alien.

Keeping them `private` means that the rest of Ellen's game can reach them only through the methods of the class.

Then complete these methods:

- the constructor, `Create`, which takes two `integer` values, `x` and `y`, and makes a new alien at those coordinates, with a health of `3`;
- `GetX` and `GetY`, which return the alien's coordinates, each an `integer`;
- `GetHealth`, which returns the alien's health, an `integer`.

```pascal
zorg := TAlien.Create(2, 0);
zorg.GetX      // => 2
zorg.GetY      // => 0
zorg.GetHealth // => 3
```

## 2. Hit an alien

Complete the `Hit` procedure, which takes away `1` from the alien's health.
The health must never drop below `0`.

```pascal
zorg := TAlien.Create(0, 0);
zorg.Hit;
zorg.GetHealth // => 2
```

## 3. Check if an alien is alive

Complete the `IsAlive` function, which returns `true` if the alien's health is above `0`, and `false` otherwise.

```pascal
zorg := TAlien.Create(0, 0);
zorg.Hit;
zorg.Hit;
zorg.IsAlive // => true
zorg.Hit;
zorg.IsAlive // => false
```

## 4. Teleport an alien

In Ellen's game, the aliens can teleport!
Complete the `Teleport` procedure, which takes two `integer` values, `newX` and `newY`, and moves the alien to those coordinates.

```pascal
zorg.Teleport(5, -4);
zorg.GetX // => 5
zorg.GetY // => -4
```

## 5. Detect a collision

If the aliens can be hit by something, then they need to be able to detect when such a collision might occur.
Complete the `CollisionDetection` function, which takes another alien, `other`, a `TAlien`, and returns `true` if the two aliens have the same coordinates, and `false` otherwise.

```pascal
lrrr := TAlien.Create(3, 6);
ndnd := TAlien.Create(-2, 12);
lrrr.CollisionDetection(ndnd) // => false

ndnd.Teleport(3, 6);
ndnd.CollisionDetection(lrrr) // => true
```

## 6. Move a fleet

Aliens also travel in fleets, and every alien in a fleet moves together.

First, complete the `MoveBy` procedure, which takes two `integer` values, `dx` and `dy`, and moves the alien by those distances, starting from where it is.

Then complete the `MoveFleet` procedure, an ordinary procedure, not a method of `TAlien`.
It takes an array of aliens, `fleet`, and the distances `dx` and `dy`, and moves every alien in the array, by calling `MoveBy` on each one.

```pascal
first := TAlien.Create(0, 0);
second := TAlien.Create(4, 7);
MoveFleet([first, second], 2, -3);
first.GetX  // => 2
second.GetY // => 4
```
