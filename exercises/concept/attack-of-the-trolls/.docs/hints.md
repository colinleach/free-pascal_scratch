# Hints

## General

- A set constructor lists the values of a set in square brackets, as in `[pmRead, pmWrite]`, and `[]` is the empty set.
- The Reference Guide describes [set types][ref-guide-set-types] and the [set operators][ref-guide-set-operators].

## 1. Get the default permissions for an account type

- A `case` statement can select on an enumeration, as in the [Enums concept][concept-enums], and pick a set for each account type.
- A range, written with `..`, can stand for several values in a set constructor.

## 2. Grant permissions

- One of the set operators gives the values that are in either of two sets.

## 3. Revoke permissions

- One of the set operators gives the values that are in the first set but not in the second.

## 4. Check for a permission

- The `in` operator checks whether one value is in a set.

## 5. Check for the default permissions

- Your `DefaultPermissions` function, from task 1, gives the permissions to compare with.
- Two sets are equal when they hold the same values, whatever order they are written in.

[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[ref-guide-set-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu49.html
[ref-guide-set-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu16.html
