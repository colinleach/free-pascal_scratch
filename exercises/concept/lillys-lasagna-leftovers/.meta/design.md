# Design

## Goal

Teach the `default-parameters` concept: parameters with default values, and calls that leave them out.

## Learning objectives

- Read a routine heading with default values, and know what a parameter holds when its argument is left out.
- Call a routine with some arguments left out, from the end of the list.
- Call a routine whose parameters all have defaults with no arguments.
- See that `out` parameters can come before a parameter with a default, but not after it.

## Out of scope

- Writing a default in a heading: the tests that leave arguments out compile only if the stub's `interface` already declares the defaults, so the stub declares them, as the Fortran and Ballerina versions declare their optional arguments.
- Defaults and overloading, from the `overloading` concept.

## Concepts

- `default-parameters`: default values, and leaving arguments out.

## Prerequisites

- `procedures`: procedures, and `out` parameters, which brings `arrays` and everything before it.
  `RemainingMinutesInOven` uses `if` and `else if` rather than `case`, which is not up this chain.

## Notes for maintainers

- Adapted from `common-lisp/lillys-lasagna-leftovers`, following the Fortran version.
  - Common Lisp's task 1 uses rest arguments: here `PreparationTime` has `minutesPerLayer`, with a default of 19.
  - Common Lisp's tasks 2 and 3 distinguish an absent argument from `nil`, which Pascal cannot do: they are merged into task 2.
  - Common Lisp's tasks 4 and 5 are merged into task 3. Pascal has no named arguments, so `alien` can be given only with `human`.
  - Common Lisp's task 6 returns a keyword or a number, which Pascal cannot do, so it is dropped.
- Task 4, `ShareLeftovers`, replaces the Fortran version's optional `intent(out)` argument, since an `out` parameter cannot have a default; instead its last parameter, `people`, has one.
- Task 5, `TotalCookingTime`, is new: it has the student's own code leave arguments out, since in tasks 1 to 4 only the tests do.
  The tests cannot tell whether a solution leaves the arguments out or passes 19 and `'normal'`: the instructions ask for it, and the introduction and hints show how.
- The tests of task 2 call `RemainingMinutesInOven` with an argument, with empty parentheses, and with neither.
