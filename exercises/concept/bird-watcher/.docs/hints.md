# Hints

## General

- The Reference Guide describes [arrays][ref-guide-arrays] and [open array parameters][ref-guide-open-arrays].
- Inside a function, an open array parameter is indexed from 0, whatever array the caller passed.

## 1. Determine the total number of birds that you counted so far

- Start with a total of 0, and add each day's count to it.
- A `for ... in` loop visits each value of an array, without needing its index.

## 2. Calculate the number of visiting birds in a specific week

- Work out the index of the first day of the week: remember that `birdsPerDay` is indexed from 0, so week 1 starts at index 0.
- `Length` gives the number of days in the log, which tells you whether the week is complete.
- A `for` loop from the [Loops concept][concept-loops] can visit the indexes of the 7 days.
- To return 0 for an incomplete week without leaving the function early, put the loop inside an `if` that checks that the week is complete, and let `result` stay `0` otherwise.
- If the compiler reports `Value parameter "birdsPerDay" is assigned but never used`, read the end of the introduction.

## 3. Check for a day without birds

- Look at each day's count: one day with a count of 0 is enough.
- An empty log has no day without birds.

## 4. Fix a counting mistake

- Assigning a `TWeek` to another copies all its values, so you can start from a copy of `birdsPerDay`, which you cannot change, and change the copy.
- `result` is a variable like any other, and can be indexed as `result[day]`.
- A `while` loop, or a `for` loop with an `if` on the day, can pick out every second day.

[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[ref-guide-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu14.html
[ref-guide-open-arrays]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu68.html
