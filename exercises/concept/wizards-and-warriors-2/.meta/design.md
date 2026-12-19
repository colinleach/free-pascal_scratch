# Design

## Goal

Teach the `overloading` concept: several routines with the same name, chosen by the compiler from their arguments.

## Learning objectives

- Write the bodies of several versions of one function, which differ in the types or the number of their parameters, and read their headings with the `overload` directive.
- Overload on record types and on an enumeration.
- Call one overloaded version from another.
- Use an overload, rather than a default parameter, for a call that leaves out an argument, and know why the two clash.

## Out of scope

- Declaring the record and enumeration types: the stub declares `TCharacter`, `TDestination` and `TTravelMethod`, since the tests use them.
- Writing the headings of the overloads: the stub declares all five, since a missing one would be a compile error that fails every task.
- How the compiler chooses between versions that need conversions, which `about.md` covers: every call in the tests matches one version exactly.
- Overloading across units, and operator overloading.

## Concepts

- `overloading`: overloaded routines, the `overload` directive, how the compiler chooses a version, and the clash between overloads and default parameters.

## Prerequisites

- `records`: the record types and their fields.
- `enums`: the travel method, which brings `case-statements` and `strings`.
- `default-parameters`: what a default parameter is, to understand why task 5 is an overload and not a default.

## Notes for maintainers

- Adapted from `csharp/wizards-and-warriors-2`, with its story and test cases.
- The descriptions say "You are" and "You have" instead of the C# exercise's "You're" and "You've", since the track's docs avoid contractions.
- C#'s classes become records, and its `Class` property becomes `characterClass`, since `class` is a reserved word in Pascal.
- C#'s exemplar writes tasks 4 and 5 as one method with a default parameter.
  Here they are two overloads, since the stub must declare every routine the tests call, and a default on task 4 as well would make two-argument calls ambiguous.
  The task 5 hint says so.
- The tests build records with two helpers, `MakeCharacter` and `MakeDestination`, in `TestCases.pas`.
- Tests were added for a level 1 character, a city, walking in task 4, and more journeys in task 5.
