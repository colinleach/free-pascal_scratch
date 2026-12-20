# Hints

## General

- A method's body is written in the `implementation`, with the class's name before its own, as in `TAlien.Hit`.
- Inside a method, the object's fields can be used by their names alone.

## 1. Create an alien

- Fields go in the `private` section, before `public`, declared like variables.
- By convention, field names start with `F`, so that they cannot be confused with the methods.
- A constructor usually starts by calling `inherited Create`, then sets the fields.

## 2. Hit an alien

- Check the health before taking `1` away, as in the [Conditionals concept][concept-conditionals].

## 3. Check if an alien is alive

- A comparison is already a `boolean`, as in the [Booleans concept][concept-booleans].

## 4. Teleport an alien

- A method can change the object's fields, as any procedure can change a variable.

## 5. Detect a collision

- A method can read the `private` fields of another object of its own class, through that object, with a `.`.
- Both coordinates must match.

## 6. Move a fleet

- `MoveBy` works out each new coordinate from the old one.
- A `for ... in` loop visits each value of an array, as in the [Arrays concept][concept-arrays].
- The array holds references to the aliens, so calling a method on an element changes the alien itself, even though the array is a `const` parameter.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
