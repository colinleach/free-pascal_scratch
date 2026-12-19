# Design

## Goal

Teach the `case-statements` concept: choosing what to do from the value of an expression with `case`.

## Learning objectives

- Write a `case` statement on a string, with a list of values in a label.
- Write a `case` statement on an integer, with ranges of values in labels.
- Use the `else` part for values that no label matches.
- Put an `if` statement inside a label, where the choice also depends on something else.

## Out of scope

- `case` on characters and enumerations, from the `chars` and `enums` concepts.
- `otherwise`, which the concept's docs mention but no task needs.

## Concepts

- `case-statements`: `case` on integers and strings, with lists, ranges and `else`.

## Prerequisites

- `strings`, which brings `conditionals`, `numbers`, `booleans` and `basics`: the cards are strings, and task 2 needs `if`.

## Notes for maintainers

- Adapted from the Ballerina version of `r/blackjack`, with its tests: R's tests, plus an empty string in task 1, and a score of 11, a blackjack with a ten for the dealer, and every example from the instructions in task 2.
- Ballerina's version uses match guards; Pascal's `case` has none, so the exemplar puts an `if` statement inside the labels for 21 and for 12 to 16.
- `FirstTurn` can equally be written with `if` and `else if`; the tests cannot require `case`, but the introduction and hints lead to it.
- The tests were generated from the Ballerina test file by a script, but are kept by hand: edit them directly.
