# Design

## Goal

Teach the `operator-overloading` concept: giving arithmetic, comparison and assignment operators a meaning for a record type.

## Learning objectives

- Write the body of an overloaded binary operator, with the left operand as its first parameter and the right operand as its second.
- Write comparison operators that return a `boolean`, and see that `<>` comes from `=`, while `<=` does not come from `<` and `=`.
- Write arithmetic operators that return a new record.
- Write the two versions of one operator (`*`), one for each order of its operands, an amount and a number.
- Write a `:=` operator that converts a record into a `double`.
- Declare a whole operator, `<=`, in a unit's `implementation`, and use it.

## Out of scope

- Declaring the record and enumeration types: the stub declares `TCurrency` and `TCurrencyAmount`, since the tests build amounts.
- Writing the headings of the operators in tasks 1 to 5: the tests do not compile without them, so the stub declares them.
- Unary operators, `explicit` operators, named results and `class operator`, which `about.md` covers.
- Reporting an error for amounts in different currencies, which would need exceptions, not up the prerequisite chain: comparisons return `false` for them, and arithmetic assumes one currency.

## Concepts

- `operator-overloading`: declaring operators on records, arithmetic and comparison operators, and the `:=` operator for conversions.

## Prerequisites

- `overloading`: several versions of one name, chosen by their parameters, which brings `records`, `enums`, `default-parameters`, `numbers` (`Round` and `/`) and the rest of the chain.

## Notes for maintainers

- Adapted from `csharp/hyperia-forex`, following the Fortran track's version of it.
  - Amounts are integer cents, so that the tests compare integers rather than reals.
  - C# throws `ArgumentException` for amounts in different currencies.
    Exceptions are not up the prerequisite chain, so `=`, `<`, `>` and `<=` return `false` for them, and `+` and `-` are only tested with one currency.
  - The currency is an enumeration, `TCurrency`, rather than C#'s string.
  - C# multiplies and divides by a `decimal`; here the factor is a `double`, and the cents are rounded with `Round`, which rounds halves to even, as the Numbers concept teaches.
    Two tests check halves.
    Division is left out, since it repeats multiplication, to make room for task 6.
  - C#'s explicit cast to `double` and implicit conversion to `decimal` become task 5, a `:=` operator to `double`, in dollars.
  - Task 6 is new, as on the Fortran track: the student writes `<=` from scratch in the `implementation`, and the tests call only `CanAfford`, which the stub declares.
    A `CanAfford` that compares the fields would also pass, and an unused operator in a unit's `implementation` gives no hint, so the instructions ask for the operator.
    Two tests catch `not (a > b)`, which is `true` for amounts in different currencies.
- The stub does not declare `<>`: task 1 shows that the compiler works it out from `=`.
- An arithmetic operator that sets the cents of `result` but forgets its currency can still pass: the unset field holds whatever is in memory, which in the tests' expressions happens to be the operands' currency, even for US Dollars.
  No test can catch this reliably, so the task 3 hint says to set both fields.
- The tests compare an amount as text, such as `15500 curHD`, written by a helper, `AmountText`, in `TestCases.pas`, and build amounts with another, `Amount`.
