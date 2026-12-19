# Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden.
Usually you keep a tally in a notebook, but to work with your data more easily, you have copied the bird counts for the past weeks into an array of integers, with one count per day.

The first three functions take the log as an open array parameter, `birdsPerDay`, so the log can be any length.

## 1. Determine the total number of birds that you counted so far

Let us start by getting an overview of the data.

Complete the `TotalBirdCount` function, which takes the bird counts per day, `birdsPerDay`, an `array of integer`, and returns the total number of birds that you counted, as an `integer`:

```pascal
TotalBirdCount([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1])
// => 34
```

## 2. Calculate the number of visiting birds in a specific week

Now that you have a general feel for the numbers, you want a more detailed analysis.

Complete the `BirdsInWeek` function, which takes the bird counts per day, `birdsPerDay`, an `array of integer`, and a week number, `week`, an `integer`.
It returns the total number of birds that you counted in that week, as an `integer`.

Weeks are numbered from 1, and each week has 7 days: week 1 is the first 7 days of the log, week 2 the next 7, and so on.
If the log does not hold all 7 days of the week, return 0.

```pascal
BirdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1], 2)
// => 12

BirdsInWeek([2, 5, 0, 7, 4, 1, 3, 0, 2, 5], 2)
// => 0
```

## 3. Check for a day without birds

Complete the `HasDayWithoutBirds` function, which takes the bird counts per day, `birdsPerDay`, an `array of integer`, and returns `true` if there was a day when no birds visited your garden, and `false` otherwise:

```pascal
HasDayWithoutBirds([2, 5, 0, 7, 4, 1])
// => true
```

## 4. Fix a counting mistake

You realized that all the time you were counting, one bird was hiding in a far corner of the garden.
You figured out that this bird spent every second day in your garden.
You do not know where it was in between, but it was definitely not in your garden.
Your bird watcher's intuition also tells you that the bird was in your garden on the first day of each week.

The file already declares a type for one week of counts, with the days numbered 1 to 7:

```pascal
type
  TWeek = array[1..7] of integer;
```

Complete the `FixBirdCountLog` function, which takes one week of counts, `birdsPerDay`, a `TWeek`, and returns a corrected copy, also a `TWeek`.
It adds 1 to the counts of days 1, 3, 5 and 7, and leaves the others as they are:

```pascal
// lastWeek holds (2, 5, 0, 7, 4, 1, 3)
FixBirdCountLog(lastWeek)
// => (3, 5, 1, 7, 5, 1, 4)
```
