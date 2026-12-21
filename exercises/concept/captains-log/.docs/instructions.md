# Instructions

Mary is a big fan of the TV series _Star Trek: The Next Generation_.
She often plays pen-and-paper role-playing games, where she and her friends pretend to be the crew of the _Starship Enterprise_.
Mary's character is Captain Picard, which means she has to keep the captain's log.
She loves the creative part of the game, but does not like making up random data on the spot.

Help Mary by writing functions that generate random data for the captain's log.

## 1. Generate a random planet

The _Starship Enterprise_ visits many planets.
Planets in the Star Trek universe are sorted into classes by their properties: Earth, for example, is a class M planet.
The planetary classes are `D`, `H`, `J`, `K`, `L`, `M`, `N`, `R`, `T` and `Y`.

Write the function `RandomPlanet`, which returns one of the planetary classes at random, as a string of one letter.
Each class should be equally likely.

```pascal
RandomPlanet // => 'K'
```

## 2. Generate a random starship registry number

The _Enterprise_, registry number `NCC-1701`, is not the only starship out there.
When it meets another starship, Mary needs to log that starship's registry number.

Registry numbers start with `NCC-`, followed by a number from 1000 to 9999, both included.

Write the function `RandomShipRegistryNumber`, which returns a random registry number, as a string.

```pascal
RandomShipRegistryNumber // => 'NCC-1947'
```

## 3. Generate a random stardate

A log needs dates, and the captain's log uses stardates: real numbers.
The first season of _The Next Generation_ takes place between the stardates 41000.0 and 42000.0.
The "4" stands for the 24th century, and the "1" for the first season.

Write the function `RandomStardate`, which returns a random `double` from 41000.0 up to, but not including, 42000.0.

```pascal
RandomStardate // => 41458.15721310934
```

## 4. Generate a rounded stardate

The crew complain that stardates have too many decimal places, so Mary decides to round them to one.

Write the function `RoundedStardate`, which returns a random `double` from 41000.0 to 42000.0, both included, with a single decimal place.

```pascal
RoundedStardate // => 41732.6
```

## 5. Replay a stardate

Sometimes Mary wants to replay part of a game exactly as it happened before.
To do that, the same "random" stardates must come out again.

Write the function `ReplayStardate`, which takes a seed, an `integer`, and returns a rounded stardate, as in task 4, made from that seed.
The same seed must always give the same stardate, and different seeds should give different stardates.

```pascal
ReplayStardate(42) // => 41374.5, for example
ReplayStardate(42) // => the same value again
```

The value depends on how you draw the random number: `Random` and `RandomRange` give different stardates for the same seed.
