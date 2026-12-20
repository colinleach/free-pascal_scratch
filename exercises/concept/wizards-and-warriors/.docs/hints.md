# Hints

## General

- A subclass inherits every field and method of its parent: a `TWarrior` and a `TWizard` are both `TCharacter`s.
- A method marked `override` replaces the parent's version of a `virtual` method, for objects of the subclass.

## 1. Describe a character

- The character's type is stored in a field of `TCharacter`, so that both subclasses inherit it.
- The constructor of `TCharacter` starts by calling `inherited Create`, as in the [Classes concept][concept-classes].
- The constructors of `TWarrior` and `TWizard` call their parent's constructor with `inherited`, passing their own type.

## 2. Make characters not vulnerable by default

- `TCharacter`'s version of `Vulnerable` is the one that every subclass uses, unless the subclass overrides it.

## 3. Prepare a spell

- The wizard needs a field of its own, a `boolean`, to remember whether it has prepared a spell.
  A new object's `boolean` fields start as `false`.
- The override is declared in `TWizard` with the same name, parameters and result type as in `TCharacter`, followed by `override`.

## 4. Calculate the damage points for a wizard

- The damage depends only on the wizard's own field, not on `target`.
- Leave the directives around the method in place: without them, the unused `target` is a compile error.

## 5. Calculate the damage points for a warrior

- `target` can be any kind of character: call its `Vulnerable` method, and the version for its own class runs.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
