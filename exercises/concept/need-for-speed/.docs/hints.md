# Hints

## General

- A dot picks out a field of a record, as in `car.speed`, which can be read or set like a variable.
- The Reference Guide describes [record types][ref-guide-record-types].

## 1. Create a remote-controlled car

- A function returns a record by setting the fields of `result`.
- Set every field: the compiler does not check that you have, and a field that is not set holds whatever value happens to be in memory.

## 2. Create a race track

- A `TTrack` has only one field to set.

## 3. Drive the car

- A `var` parameter, from the [Procedures concept][concept-procedures], refers to the caller's car, so changing its fields changes the caller's car.
- An `if` statement, from the [Conditionals concept][concept-conditionals], can check the battery before the car moves.

## 4. Check whether a car can finish a race

- Work out how many times the car can be driven with the battery it has: `div`, from the [Numbers concept][concept-numbers], divides whole numbers.
- Each drive goes the car's speed in metres, so the number of drives tells you how far the car can go.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-record-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu15.html
