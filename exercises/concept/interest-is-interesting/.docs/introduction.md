# Introduction

## Loops

Pascal has three loops: `for`, which runs a set number of times, and `while` and `repeat`, which run until a condition changes.

### The `for` loop

A `for` loop counts a variable from one value to another, running a statement for each value:

```pascal
var
  i, total : integer;
```

```pascal
total := 0;
for i := 1 to 5 do
  total := total + i;
// total is now 15
```

The loop variable, `i` here, must be declared in the `var` section like any other variable.
It must count in whole steps, so an `integer` works, but a `double` cannot be a loop variable.

Both ends are included, so `for i := 1 to 5` runs five times.
If the start is already past the end, as in `for i := 5 to 1`, the loop does not run at all.
To count down, use `downto`:

```pascal
total := 0;
for i := 3 downto 1 do
  total := total * 10 + i; // i is 3, then 2, then 1
// total is now 321
```

Inside the loop, the loop variable cannot be changed: assigning to it is a compile error.
After the loop, its value is undefined, so do not use it.

As with `if`, the loop runs a single statement, so put several between `begin` and `end`, as in the [Conditionals concept][concept-conditionals].

### The `while` loop

A `while` loop tests its condition *before* each run, and stops as soon as it is `false`:

```pascal
var
  n : integer;
```

```pascal
n := 1;
while n < 100 do
  n := n * 2;
// n is now 128
```

If the condition is `false` to start with, the loop does not run at all.
Something in the loop must change the condition, or the loop runs for ever.

### The `repeat` loop

A `repeat ... until` loop tests its condition *after* each run, and stops as soon as it is `true`, so it always runs at least once:

```pascal
n := 10;
repeat
  n := n - 3;
until n < 0;
// n is now -2
```

`repeat` and `until` already mark where the loop starts and ends, so several statements between them need no `begin` and `end`.

### `Inc` and `Dec`

`Inc(n)` adds 1 to an integer variable, and `Dec(n)` subtracts 1.
A second argument gives a different amount: `Inc(n, 10)` adds 10.

### Leaving a loop early

`break` leaves the loop at once, and `continue` skips the rest of the current run and goes on to the next.

[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
