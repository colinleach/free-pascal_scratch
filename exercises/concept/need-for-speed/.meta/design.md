# Design

## Goal

Teach the `records` concept: reading and setting the fields of a record, returning a record from a function, and changing one through a `var` parameter.

## Learning objectives

- Read and set the fields of a record with a dot.
- Return a record from a function, setting every field of `result`, or starting from `Default`.
- Change a record through a `var` parameter.
- Pass records as `const` parameters, and compute from their fields.

## Out of scope

- Declaring a record type: the tests read the fields, so the stub declares `TCar` and `TTrack`, and a stub without them would not compile.
  The introduction teaches the declaration, and the instructions show it.
- Comparing records field by field: the introduction teaches it, but no task needs it.
- `with`, variant records and record constants, which `about.md` covers.

## Concepts

- `records`: record types, fields, records as values, records returned from functions and passed as `var` parameters, and comparing records field by field.

## Prerequisites

- `procedures`: `var` parameters, which brings `arrays`, `loops`, `conditionals`, `numbers` (with `div`), `booleans` and `basics`.

## Notes for maintainers

- Adapted from `go/need-for-speed`, with its story and test cases.
- Go's tasks 1 and 2 define the structs.
  Here the stub declares them, as the user decided on 2026-12-19, since the tests must read the fields and `TapAssertTrue` cannot compare records.
- Go's `Drive` returns a changed copy of the car; here it is a procedure with a `var` parameter, to practise changing a record in place.
- Go's `CanFinish` ignores the distance a car has already driven, and so does this one: some tests start with a car that has driven 20 metres.
- The tests compare a `TCar` as text, such as `battery 98, battery drain 2, speed 5, distance 5`, written by a helper, `CarText`, in `TestCases.pas`, so that a failing test shows every field.
  Another helper, `MakeCar`, builds a car in any state without calling the student's `NewCar`.
- Tests were added for driving twice, a track of 1 metre, and a car with a flat battery, which cannot finish.
- `batteryDrain` is always at least 1, as the instructions say, so `CanFinish` can divide by it.
- A `NewCar` that leaves out a field, such as `distance`, can still pass: the unset field happens to be 0 in memory, even when the result is assigned over a car holding other values.
  No test can catch this reliably, so the task 1 hint and the introduction warn that the compiler does not check that every field is set.
