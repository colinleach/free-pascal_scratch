# Introduction

## Recursion

A *recursive* routine is one that calls itself.
Recursion solves a problem by solving a smaller version of the same problem, until the problem is small enough to solve directly.

### Base case and recursive case

Every recursive function needs two parts:

- a *base case*, which gives the answer directly, without calling the function again;
- a *recursive case*, which calls the function with an argument closer to the base case.

For example, the sum of the whole numbers from 1 to `n`:

```pascal
function SumTo(const n : integer) : integer;
begin
  if n = 0 then
    result := 0                   // base case
  else
    result := n + SumTo(n - 1);   // recursive case
end;
```

```pascal
SumTo(4) // => 10
```

`SumTo(4)` calls `SumTo(3)`, which calls `SumTo(2)`, and so on down to `SumTo(0)`, which returns 0 without another call.
Then each call adds its own `n` to the result of the call it made: 0, then 1, 3, 6 and 10.

Each call has its own copy of the parameters and local variables, so the `n` of one call does not change the `n` of another.

### Reaching the base case

Every chain of calls must end at a base case.
If it does not, as when `SumTo` is called with a negative number, the function calls itself again and again.

Each call that has not yet finished takes some memory, on the *stack*.
A chain of a few thousand calls is fine.
A chain of hundreds of thousands runs out of stack, and the program then stops with a `Segmentation fault`.
No exception is raised, and output not yet written may be lost.

So check that the base case is reached from every valid argument.
Some functions need more than one base case: one that steps down by 2, for example, needs a base case for odd numbers and one for even numbers.

### Helper functions

A recursive function sometimes needs more parameters than the task gives, such as a counter that goes up rather than down.
Write a recursive *helper* function, declared in the unit's `implementation` section, before the function that uses it, and call it from the function the task asks for:

```pascal
function SumBetween(const first, last : integer) : integer;
begin
  if first > last then
    result := 0
  else
    result := first + SumBetween(first + 1, last);
end;

function SumTo(const n : integer) : integer;
begin
  result := SumBetween(1, n);
end;
```

A routine declared only in the `implementation` section, and not in the `interface`, cannot be called from outside the unit.
