# Instructions

Lilly the alien has made a lot of lasagna with your help.
To thank you, Lilly wants to share the leftovers with you.
But first, Lilly has some ideas for making the lasagna functions easier to use.

The file `LillysLasagnaLeftovers.pas` already declares four functions and a procedure, with all their parameters.
Some parameters have default values, declared in the `interface`, and the tests call your routines both with and without them.

## 1. Allow changing the preparation time

Lilly's family always took 19 minutes to prepare each layer, but other cooks are faster or slower.

Complete the `PreparationTime` function.
It takes `numLayers`, an `integer`, and `minutesPerLayer`, an `integer` with a default of 19.
It returns the total preparation time in minutes, as an `integer`:

```pascal
PreparationTime(10, 15) // => 150
PreparationTime(10)     // => 190
```

## 2. Allow changing the time in the oven

Lilly's family always cooked their lasagna for 337 minutes, but other aliens like their lasagna cooked for longer or shorter times.

Complete the `RemainingMinutesInOven` function.
It takes `cookingStyle`, a `string` with a default of `'normal'`, and returns the minutes in the oven as an `integer`:

| `cookingStyle`            | Minutes in the oven |
| ------------------------- | ------------------- |
| `'very short'`            | 137                 |
| `'shorter'`               | 237                 |
| `'normal'`, or left out   | 337                 |
| `'longer'`                | 437                 |
| `'very long'`             | 537                 |

```pascal
RemainingMinutesInOven('shorter') // => 237
RemainingMinutesInOven()          // => 337
```

## 3. Split the leftovers

Now there is a lot of lasagna left over!
You and Lilly each go to look for containers in your cupboards.

Complete the `SplitLeftovers` function.
It takes the `weight` of the leftovers, then `human` and `alien`, the numbers of containers that you and Lilly found, each with a default of 10.
All three are `integer`s.
It returns the weight of leftovers that do not fit into the containers: the weight minus the number of containers.
There are never more containers than leftovers.

```pascal
SplitLeftovers(20, 10, 5) // => 5
SplitLeftovers(20, 5)     // => 5
SplitLeftovers(20)        // => 0
```

## 4. Share the leftovers

Some friends drop by, and everyone wants a fair share of the leftovers.

Complete the `ShareLeftovers` procedure.
It takes the `weight` of the leftovers in grams, an `integer`, and passes back two results through `out` parameters:

- `portion`, an `integer`: the grams each person gets, the same for everyone;
- `remainder`, an `integer`: the grams left over after everyone has their portion.

Its last parameter, `people`, an `integer`, is the number of people sharing, with a default of 2: you and Lilly.

```pascal
ShareLeftovers(1000, portion, remainder, 3);
portion   // => 333
remainder // => 1

ShareLeftovers(750, portion, remainder);
portion   // => 375
remainder // => 0
```

## 5. Work out the total cooking time

Lilly cooks the usual way: 19 minutes for each layer, then the normal time in the oven.

Complete the `TotalCookingTime` function, which takes `numLayers`, an `integer`, and returns the preparation time plus the time in the oven, in minutes, as an `integer`.
Use your functions from tasks 1 and 2, leaving out the arguments that have the usual values.

```pascal
TotalCookingTime(3) // => 394
```
