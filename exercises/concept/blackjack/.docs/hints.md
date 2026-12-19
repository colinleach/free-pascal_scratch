# Hints

## General

- The Reference Guide describes [the `case` statement][ref-guide-case] in full.

## 1. Calculate the value of any given card

- A `case` statement on the card can choose a value for each one, as the introduction shows for strings.
- Several cards share a value: one label can list all of them, separated by commas.
- The `else` part handles every card that no label matches.

## 2. Implement the decision logic for the first turn

- Use the function from task 1 to work out the total value of your cards, and the value of the dealer's card.
- You can use `case` on the total, with a range of values in a label, such as `17..20`.
- Only a pair of aces is worth 22 in total.
- Some totals depend on the dealer's card too: a label's statement can be an `if` statement, from the [Conditionals concept][concept-conditionals].
- Inside a label's `if` statement, there is no semicolon before its `else`.
- Put a semicolon before the `case` statement's own `else`: without one, that `else` would belong to an `if` in the last label.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[ref-guide-case]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu56.html
