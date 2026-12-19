# Design

## Goal

Teach the `procedures` concept: procedures beside functions, and `var` and `out` parameters.

## Learning objectives

- Write a procedure, and call one as a statement.
- Pass back several results through `out` parameters.
- Change the caller's array through a `var` open array parameter.
- Fill an `out` open array that the caller supplies.
- Call your own function and procedures from another procedure.

## Out of scope

- Value parameters, `exit` and local routines, which the concept's docs cover; a student may use `exit`.
- Default parameters, from the `default-parameters` concept: Go's `PreparationTime` uses 2 minutes when given 0.
- Dynamic arrays, which `dynamic-arrays` covers but is not a prerequisite: every array parameter is an open array.

## Concepts

- `procedures`: procedures, and `const`, `var` and `out` parameters.

## Prerequisites

- `arrays`: open array parameters, `Length`, `High` and loops over arrays, which brings `strings`, `numbers` and everything before them.

## Notes for maintainers

- Adapted from `go/lasagna-master`, following the Fortran and Ballerina versions: Go's tasks 2 and 3 already return two results and change a slice in place, which match `out` and `var` parameters.
- Task 1 stays a function, to contrast with the four procedures.
- Go's task 4 returns a new slice; here `ScaleRecipe` fills an `out` open array that the caller supplies, since a function cannot return an open array, and dynamic arrays are not a prerequisite.
- Task 5, `PlanLasagna`, comes from the Ballerina version: it has the student's own code call a function and a procedure, with `out` arguments.
- Sauce and scaled amounts are compared with a tolerance of 0.000001, by `AssertAmounts` for arrays, since `0.2` added three times is `0.6000000000000001`.
- The tests pass `TStrArray` and `array of double` variables, which are dynamic arrays, to the `var` and `out` open arrays; the student never declares one.
- The stub sets every `out` parameter from the others, and uses every parameter, only to keep the compiler quiet.
