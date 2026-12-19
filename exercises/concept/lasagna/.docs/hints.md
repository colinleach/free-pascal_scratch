# Hints

## General

- The Free Pascal Reference Guide describes [function declarations][ref-guide-functions], [function results][ref-guide-function-results] and [constants][ref-guide-constants].
- A function gives its result by assigning it to `result`.
- If you work on your own computer, run the tests with `make test=all` in the exercise's directory; `make` alone runs only the first test.
  An error from the compiler stops every test from running, so fix those first.

## 1. Set the expected bake time

- The constant is already declared, in the `interface` section near the top of the file.
- Only its value is wrong.

## 2. Calculate the preparation time in minutes

- The function has one parameter: the number of layers.
- Each layer takes the same time, so multiply.
- A constant of your own for the minutes per layer can make the code clearer, as the constant in task 1 does for the bake time.
  If only your unit uses it, it can go in the `implementation` section.

## 3. Calculate the remaining oven time in minutes

- A function can use the constant from task 1.
- Subtract the time already spent from the time needed.

## 4. Calculate the total working time in minutes

- This function has two parameters.
- A function can call another function, such as the one you wrote in task 2.

[ref-guide-constants]: https://www.freepascal.org/docs-html/3.2.2/ref/refse9.html
[ref-guide-function-results]: https://www.freepascal.org/docs-html/3.2.2/ref/refse94.html
[ref-guide-functions]: https://www.freepascal.org/docs-html/3.2.2/ref/refse93.html
