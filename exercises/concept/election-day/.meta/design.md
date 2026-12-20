# Design

## Goal

Teach the `pointers` concept: typed pointers, `@`, `^`, `nil`, `New` and `Dispose`, and pointers to records.

## Learning objectives

- Create a value with `New`, set it through `^`, and return a pointer to it from a function.
- Check a pointer for `nil` before dereferencing it, and treat `nil` as a valid input.
- Change a value through a `const` pointer parameter.
- Create a record with `New`, and reach its fields with `^.`.
- Read a record's fields through a pointer, here to build a string.
- Change where two `var` pointer parameters point, without changing the values.
- Free a value with `Dispose`, and set the pointer to `nil`.

## Out of scope

- Dangling pointers and leaks, which are in `introduction.md` and `about.md`, but which tests cannot check: the tests do not free the counters and election results they create.
- `Pointer`, `GetMem` and `FreeMem`, `{$T+}`, linked lists, and `with`, which are in `about.md` only.
- Go's task 6, which changes a `map`: maps come later, in the Dictionaries concept.

## Concepts

- `pointers`: pointer types, `@`, `^`, `nil`, `New` and `Dispose`, and pointers to records.

## Prerequisites

- `records`: the `TElectionResult` type and its fields; and through it `procedures`, for `var` parameters in tasks 6 and 7.
- `strings`: the candidate's name, and `IntToStr` and `+` for task 5.
  The user chose on 2026-12-20 to add `strings`, as for `integer-types`.

## Notes for maintainers

- Adapted from `go/election-day`, as on the Fortran track.
  - Go's `*int` counters are `PCounter`, Pascal's `^integer`; Go's `&votes` is `@votes`.
  - Go's task 6 decrements a vote in a `map[string]int`, which this exercise cannot use, so it is replaced, as on the Fortran track, by `SwapCounters`, which practises `var` pointer parameters.
  - Task 7, `ReleaseCounter`, is new: Go frees memory itself, but Pascal needs `Dispose`.
    The tests can check only that the counter is `nil` afterwards, not that the memory was freed.
- The stub declares the types, since the tests use them.
- Most tests of tasks 2, 3, 5 and 6 point to a local variable with `@`, so that each tests one routine on its own.
  Tasks 2, 3 and 5 also have one test each with a value made by `NewVoteCounter` or `NewElectionResult`, from an earlier task.
- A solution that dereferences `nil`, such as one that swaps the values in task 6, raises `EAccessViolation`, which fails only its own test.
  The run time library prints a backtrace to stderr, which can appear in the middle of the TAP output on a terminal.
