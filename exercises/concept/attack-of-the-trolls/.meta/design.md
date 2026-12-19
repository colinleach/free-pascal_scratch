# Design

## Goal

Teach the `sets` concept: sets of an enumeration, built with set constructors, combined with the set operators, and checked with `in` and `=`.

## Learning objectives

- Write a set constructor, with single values and a range.
- Combine two sets with `+` (union) and `-` (difference).
- Check whether a value is in a set with `in`.
- Compare two sets with `=`.

## Out of scope

- Declaring a set type: the tests use `TPermissions`, so the stub declares it, and a stub without it would not compile.
- `Include` and `Exclude`: the introduction teaches them, but `Grant` and `Revoke` take sets, which `+` and `-` combine more simply, so no task needs them.
- `*` (intersection), `><` (symmetric difference), `<=` and `>=` (subset and superset), sets of `Char`, set constants, and `for ... in` over a set, which `about.md` covers.

## Concepts

- `sets`: set types, set constructors, `in`, `+`, `-` and `*`, `Include` and `Exclude`, and comparing sets.

## Prerequisites

- `enums`: enumerations, and `case` on an enumeration, which brings `case-statements` and everything before it.

## Notes for maintainers

- Adapted from `csharp/attack-of-the-trolls`, which teaches flag enums, with its story, account types and most of its test cases.
- C#'s task 1 defines the enums; here the stub declares `TAccountType`, `TPermission` and `TPermissions`, since the tests use them.
  C#'s `None` and `All` permissions are the sets `[]` and `[pmRead..pmDelete]`.
- C#'s `Grant` and `Revoke` take a `Permission`, which may combine several flags; here they take a `TPermissions`, so that `+` and `-` are the natural solutions.
- C#'s `Check` uses `HasFlag`, which checks every flag of its argument; here it takes one `TPermission`, to practise `in`.
- C#'s test for an account type out of range, `(AccountType)123`, is dropped: a `TAccountType` cannot hold such a value with the track's range checks.
- Task 5, `HasDefaultPermissions`, is new: it practises comparing sets with `=`, which C#'s tasks do not.
- `TapAssertTrue` cannot compare a `TPermissions`, so the tests compare sets as text, written by a helper, `PermissionsText`, in `TestCases.pas`: a failing test shows `[pmRead, pmWrite]`.
