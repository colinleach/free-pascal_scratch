# Hints

## General

- The methods are written with the class's name alone, as `TTreasureChest.GetTreasure`, and can use `T` wherever they need the treasure's type.
- The code must work for every type of treasure, including strings and records, so it cannot use anything that only numbers have.

## 1. Lock the treasure in the chest, and open it

- The chest needs two fields: one for the password, and one of type `T` for the treasure.
- As in the [Classes concept][concept-classes], the constructor calls `inherited Create` before setting the fields.
- [`Default`][ref-guide-default] gives the default value of any type, including a type parameter.
- An `out` parameter, as in the [Procedures concept][concept-procedures], must be set on every path through the method.

## 2. Swap the treasure

- To swap two values, keep one of them in a local variable first; a local variable can have type `T`.
- A `var` parameter, unlike an `out` one, keeps the caller's value when the method leaves it alone.

## 3. Copy the treasure

- `TTreasures` is a class: create the list with its constructor, whatever the password.
- A `for` loop and the list's `Add` method put the copies in.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-default]: https://www.freepascal.org/docs-html/3.2.2/ref/refse58.html
