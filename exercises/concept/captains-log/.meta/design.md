# Design

## Goal

The goal of this exercise is to teach the student to generate random integers, reals and strings in a range, and to make random results repeatable with a seed.

## Learning objectives

- Generate a random integer with `Random(n)`, and shift it into another range.
- Use `RandomRange` from the `Math` unit, and know that it does not include its upper bound.
- Generate a random real with `Random`, and scale and shift it into a range.
- Generate a random real with one decimal place, by dividing a random integer.
- Pick a random character of a string with `Copy`.
- Make random results repeatable by setting `RandSeed`.

## Out of scope

- `Randomize`, which the introduction teaches, but which cannot be tested: its results change with the clock.
- `RandomFrom`, which needs arrays, and `RandG`; both are in `about.md`.
- Shuffling, and picking several different items, which need arrays (Julia's task 5).

## Concepts

- `randomness`

## Prerequisites

- `string-formatting`: `Format` or `IntToStr` for the registry number.

## Implementation notes

- Adapted from `julia/captains-log`.
- Julia's `random_planet` returns a `Char`; `Char` is not up this exercise's prerequisite chain, so `RandomPlanet` returns a string of length 1.
- Julia's task 5, `pick_starships`, needs arrays, which are not up the chain either; it is replaced by `ReplayStardate`, which practises `RandSeed`.
- The tests check properties of 10000 results: that each is in range and has the right form, that every planetary class turns up about equally often, and that stardates are spread evenly over the three thirds of the range.
  The test program never calls `Randomize`, so the generator starts from the same seed in every run, and a given solution always gets the same results: the tests are not flaky.
- The helper functions in `TestCases.pas` come before the tests, so that each test's code, as the website shows it, is a single `TapAssertTrue`.
- The example for task 5 shows the exemplar's result for seed 42; another correct solution gives a different value.
