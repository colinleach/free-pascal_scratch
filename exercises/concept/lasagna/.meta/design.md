# Design

## Goal

Teach the `basics` concept: enough Free Pascal to understand the structure of an Exercism exercise, and to complete its functions.

## Learning objectives

- Read a unit: its `interface` and `implementation` sections, and the function headings in each.
- Read a function heading: `const` parameters with their types, and the result type.
- Write a function body that assigns the value of an expression to `result`.
- Use `+`, `-` and `*` on `integer` values.
- Give a constant declared with `const` its value, and use it in a function.
- Call a function, including from inside another function.
- Replace a `raise` placeholder with working code.

## Out of scope

- Division, `div`, `mod` and real numbers, which belong to the `numbers` concept.
- Conditionals and booleans.
- Strings, beyond the placeholder's message.
- Local `var` sections, programs, `uses` and assigning to a function's name, which the concept's docs cover but no task needs.
- Procedures and other kinds of parameter, which belong to the `procedures` concept.

## Concepts

- `basics`: units, functions, `integer` values, constants and simple arithmetic.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- The stub declares the constant `ExpectedBakeTime` in the `interface` section, with the wrong value, `-1`, and every function with a `raise` placeholder.
  A missing constant or function would be a compile error, which fails every test at once.
  Writing a function from scratch is left to later exercises.
- With the stub, task 1's test fails as an ordinary failure (`got: -1`), and the run then stops at task 2's placeholder, with `Please implement your solution.`
- Each placeholder is followed by a dummy assignment to `result` that uses every parameter, since the track's compiler flags make an unused parameter, or a result never set, a compile error.
- The exemplar adds a constant of its own, `MinutesPerLayer`, in the `implementation` section.
