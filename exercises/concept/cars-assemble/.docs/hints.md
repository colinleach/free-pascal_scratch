# Hints

## General

- The Reference Guide describes [the `if` statement][ref-guide-if] in full, including `else` and `else if`.
- The tests compare real results within a small tolerance, so a tiny rounding error still passes.

## 1. Calculate the success rate

- Use `if`, `else if` and `else` to choose the result for each range of speeds.
- Since only the first part whose condition is `true` runs, each condition can assume that the ones before it were `false`.
- Remember that there is no semicolon before `else`.
- End the chain with a plain `else`, so that `result` is set for every speed.

## 2. Calculate the production rate per hour

- Work out how many cars are produced, faulty or not, then multiply by the success rate from task 1.
- As the [Numbers concept][concept-numbers] describes, `*` accepts an integer and a real together, and gives a real.
- A constant for the number of cars produced each hour at speed 1 makes the code easier to read.

## 3. Calculate the number of working items produced per minute

- Start from the production rate per hour from task 2: how many minutes are there in an hour?
- A real does not become an integer by itself: the [Numbers concept][concept-numbers] describes two functions that convert it, and only one of them always rounds a positive number down.

[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[ref-guide-if]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu57.html
