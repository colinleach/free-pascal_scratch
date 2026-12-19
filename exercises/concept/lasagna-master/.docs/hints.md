# Hints

## General

- The Reference Guide describes [parameter lists][ref-guide-parameters], with each kind of parameter.
- Every parameter must be used, and every `out` parameter must be set: the track's settings turn the hint `Parameter "x" not used` into an error.

## 1. Estimate the preparation time

- `Length` gives the number of layers.

## 2. Compute the amounts of noodles and sauce needed

- An `out` parameter is like a local variable whose value the caller receives: give it a starting value before adding to it.
- A `for ... in` loop, from the [Arrays concept][concept-arrays], visits each layer.
- Compare each layer with `'noodles'` and `'sauce'`.

## 3. Add the secret ingredient

- An open array parameter is indexed from 0, and `High` gives the index of its last item.
- Assigning to an item of `myList`, a `var` parameter, changes the caller's array.

## 4. Scale the recipe

- Loop over the indexes of `amounts`, and set the item of `scaled` at the same index.
- If the compiler reports `Value parameter "amounts" is assigned but never used`, the end of the introduction to the [Arrays concept][concept-arrays] explains why: looping over the indexes of `amounts` itself avoids it.
- `/` always gives a real result, as in the [Numbers concept][concept-numbers].

## 5. Plan the lasagna

- A procedure call is a statement on its own: pass it the `out` parameters of `PlanLasagna` to fill.
- A constant for the 2 minutes per layer makes the code clearer.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[ref-guide-parameters]: https://www.freepascal.org/docs-html/3.2.2/ref/refse95.html
