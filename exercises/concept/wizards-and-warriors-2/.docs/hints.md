# Hints

## General

- Each task fills in one version of `Describe`; the compiler chooses which version a call goes to from its arguments.
- `+` joins strings, and `IntToStr` converts an integer to a string, as in the [Strings concept][concept-strings].
- A dot picks out a field of a record, as in the [Records concept][concept-records].
- The Reference Guide describes [function overloading][ref-guide-overloading].

## 1. Describe a character

- The description needs all three fields of the character.
- Check the spaces and the full stop at the end against the examples.

## 2. Describe a destination

- The comma after the name is part of the description.

## 3. Describe the travel method

- A `case` statement, from the [Case Statements concept][concept-case-statements], can choose a description for each value of the enumeration.

## 4. Describe a character traveling to a destination

- An overloaded version can call the other versions of `Describe`, from tasks 1 to 3.

## 5. Describe a journey without the travel method

- This version can call the one from task 4.
- Leave the headings in the unit as they are.
  A default value for the travel method in task 4 would make a call with two arguments fit two versions, which the compiler reports as an error.

[concept-case-statements]: https://exercism.org/tracks/free-pascal/concepts/case-statements
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
[ref-guide-overloading]: https://www.freepascal.org/docs-html/3.2.2/ref/refse96.html
