# About

Programs use random values for games, simulations, sampling and test data.
A computer makes them with a [*pseudorandom number generator*][wiki-prng]: a calculation that gives a long sequence of numbers that look random, but that depends entirely on its starting point, the *seed*.

Free Pascal 3.2.2's generator is the [Mersenne Twister][wiki-mersenne-twister], which is fast and good enough for games and simulations.
It is **not** suitable for passwords, keys or anything else that must not be guessed: anyone who knows a few of its outputs can work out the rest.
This syllabus does not cover secure random numbers.

## `Random`

[`Random`][ref-rtl-random] is in the `System` unit, so it needs no `uses` clause.

| Call | Returns |
| ---- | ------- |
| `Random(n)` | an integer from `0` to `n - 1`, for an `integer` or `Int64` `n` |
| `Random` | a real from `0.0` up to, but not including, `1.0` |

Every value in the range is equally likely.

```pascal
Random(6) + 1          // => 1 to 6: the roll of a die
Random(2) = 0          // => true or false: a coin toss
Random                 // => a real such as 0.5928
low + Random * (high - low) // => a real from low up to, but not including, high
```

`Random(0)` returns `0`.
A negative `n` gives an integer from `n + 1` to `-1`; it is clearer to write `-Random(5)`.

To pick a random real with a fixed number of decimal places, pick an integer and divide it:

```pascal
Random(101) / 10 // => one of 0.0, 0.1, ..., 10.0, all equally likely
```

## Routines from the `Math` unit

The [`Math`][ref-rtl-math] unit adds some random routines, for a unit or program that has `Math` in its `uses` clause:

| Routine | Returns |
| ------- | ------- |
| [`RandomRange(a, b)`][ref-rtl-randomrange] | an integer from the smaller of `a` and `b` up to, but not including, the larger |
| [`RandomFrom(values)`][ref-rtl-randomfrom] | one of the values of an array, from the [Arrays concept][concept-arrays] |
| [`RandG(mean, stdDev)`][ref-rtl-randg] | a real from a normal ("bell curve") distribution |

```pascal
RandomRange(1, 7)        // => 1 to 6
RandomRange(7, 1)        // => 1 to 6, too
RandomFrom([0.5, 1.5])   // => 0.5 or 1.5
RandG(170, 10)           // => a real near 170, such as 163.2 or 178.9
```

`RandomFrom` has overloads for arrays of `integer`, `Int64` and `double`.
A list of whole numbers, as in `RandomFrom([2, 3, 5])`, fits both the `integer` and the `Int64` ones, and is the compile error `Can't determine which overloaded function to call`.
For whole numbers, and for other types such as strings, use the generic version, from the [Generics concept][concept-generics]:

```pascal
specialize RandomFrom<integer>([2, 3, 5])     // => 2, 3 or 5
specialize RandomFrom<string>(['H', 'T'])     // => 'H' or 'T'
```

Without `Math`, a random item of an array `a` is `a[Low(a) + Random(Length(a))]`, and a random character of a string `s` is `s[Random(Length(s)) + 1]`, since strings are indexed from 1.

## The seed

The generator's state starts from the variable [`RandSeed`][ref-rtl-randseed].

- `RandSeed` is `0` when a program starts, so a program that never changes it produces the same "random" numbers on every run.
- [`Randomize`][ref-rtl-randomize] sets `RandSeed` from the system clock, so that each run is different.
  Call it once, at the start of the program.
  Calling it before every random number is a common mistake: calls in the same instant of the clock get the same seed, and so the same number.
- Assigning a number of your choice to `RandSeed` makes a run repeatable: the same seed always gives the same sequence.
  This helps to reproduce a bug, or to replay a game.

```pascal
RandSeed := 42;
Random(1000) // => 374
Random(1000) // => 796
RandSeed := 42;
Random(1000) // => 374 again, then 796
```

The sequence for a given seed depends on the generator, and so can change between versions of Free Pascal; do not rely on particular values.
Even within one version, `Random` and `RandomRange` draw differently, so the same seed can give different numbers from each.

There is a single generator for the whole program, so every unit that calls `Random` takes numbers from the same sequence.

## Shuffling

The usual way to shuffle an array is the [Fisher–Yates shuffle][wiki-fisher-yates]: go from the last element down to the second, and swap each with a random element at or before it.
With an array from the [Dynamic Arrays concept][concept-dynamic-arrays]:

```pascal
for i := High(cards) downto 1 do
begin
  j := Random(i + 1);
  temp := cards[i];
  cards[i] := cards[j];
  cards[j] := temp;
end;
```

Every order is equally likely.
Swapping each element with a random element of the *whole* array, a common mistake, makes some orders more likely than others.

To pick `k` different items from an array, shuffle it, and take the first `k`.

## Testing code that uses random numbers

Tests cannot check the exact value of a random result, but they can check its properties:

- every result is in the right range, and has the right form;
- over many calls, every possible value turns up, and the values are spread out evenly;
- with the same seed, the same results come back.

## Randomness in other languages

- C's `rand()` also starts from a fixed seed, until `srand` sets another; Python, Java's `new Random()`, JavaScript's `Math.random` and Julia seed themselves from the system.
- Python's `random.random()`, Java's `nextDouble`, JavaScript's `Math.random` and Julia's `rand()` all return a real from `0.0` up to `1.0`, like `Random`.
- Python's `random.randint(a, b)` includes `b`, unlike `RandomRange(a, b)`; Python's `random.randrange(a, b)` does not include `b`.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-generics]: https://exercism.org/tracks/free-pascal/concepts/generics
[ref-rtl-math]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/index.html
[ref-rtl-randg]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/randg.html
[ref-rtl-random]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/random.html
[ref-rtl-randomfrom]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/randomfrom.html
[ref-rtl-randomize]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/randomize.html
[ref-rtl-randomrange]: https://www.freepascal.org/docs-html/3.2.2/rtl/math/randomrange.html
[ref-rtl-randseed]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/randseed.html
[wiki-fisher-yates]: https://en.wikipedia.org/wiki/Fisher%E2%80%93Yates_shuffle
[wiki-mersenne-twister]: https://en.wikipedia.org/wiki/Mersenne_Twister
[wiki-prng]: https://en.wikipedia.org/wiki/Pseudorandom_number_generator
