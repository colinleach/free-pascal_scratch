# Hints

## General

- The Reference Guide describes [procedural types][ref-guide-procedural-types].
- Pass a routine with `@` before its name; without the `@`, the compiler tries to call it.
- A routine you pass must match the procedural type exactly, with `const` before its parameter, as in the types the file declares.
- Declare the routines you pass in the `implementation` section, outside any other routine: a local routine, from the [Procedures concept][concept-procedures], cannot be passed.

## 1. Classify customers

- Call `test` like any other function, with a rating as its argument.
- As soon as one rating fails the test, the answer is known: `exit`, from the [Procedures concept][concept-procedures], can return it at once.
- For `IsEmphatic`, write a function that tests a single rating, and pass it to `Every`.

## 2. Pick out the emphatic customers

- Start with an empty result, and add each customer that passes the test.
- `Concat`, from the [Dynamic Arrays concept][concept-dynamic-arrays], joins two arrays, so a customer to add must first be put in an array of its own.
- `IsEmphatic`, from task 1, is already a `TCustomerTest`.

## 3. Change ratings to binary

- Make a result of the same length as `ratings`, then fill it in a loop.
- For `ToBinary`, write a function that changes a single rating, and pass it to `Map`.

## 4. Make a matrix of ratings

- Each customer in the list is a row of ratings, and task 3 already changes one customer's ratings to binary.
- `SetLength` gives the matrix one row for each customer, as in the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays].

[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/free-pascal/concepts/multi-dimensional-arrays
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-procedural-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refse17.html
