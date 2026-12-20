# Introduction

## Randomness

Many programs need random values: to roll a die, deal cards, or make up test data.
A computer makes them with a *pseudorandom number generator*: a calculation that gives a sequence of numbers that look random, starting from a number called the *seed*.

### `Random`

`Random` is always available, without a `uses` clause.

With an integer argument `n`, it returns a random integer from `0` to `n - 1`:

```pascal
Random(6)     // => 0, 1, 2, 3, 4 or 5
Random(6) + 1 // => 1 to 6: the roll of a die
```

With no argument, it returns a random real from `0.0` up to, but not including, `1.0`.
Multiply and add to move it into another range:

```pascal
Random            // => a real such as 0.5928
10 + Random * 5   // => a real from 10.0 up to, but not including, 15.0
```

Every value in the range is equally likely.

### `RandomRange`

`RandomRange(low, high)` returns a random integer from `low` up to, but **not including**, `high`.
It is in the `Math` unit, so add `Math` to the `uses` clause.

```pascal
RandomRange(1, 7) // => 1 to 6
```

### Picking from a string

A random position picks one character of a string, as a string of length 1, with `Copy` from the [Strings concept][concept-strings]:

```pascal
Copy('HT', Random(2) + 1, 1) // => 'H' or 'T': a coin toss
```

### The seed and `Randomize`

The generator starts from the seed in the variable `RandSeed`, which is `0` when a program starts.
So a program that does not change it gets **the same** "random" numbers every time it runs.

`Randomize` sets the seed from the clock, so that each run is different.
Call it once, at the start of a program, not before each random number:

```pascal
begin
  Randomize;
  writeln(Random(6) + 1);
end.
```

Setting `RandSeed` to a number of your choice does the opposite: the same seed always gives the same sequence, which makes a run repeatable, for example to find a bug:

```pascal
RandSeed := 42;
Random(1000) // => 374
Random(1000) // => 796
RandSeed := 42;
Random(1000) // => 374, again
```

[concept-strings]: https://exercism.org/tracks/free-pascal/concepts/strings
