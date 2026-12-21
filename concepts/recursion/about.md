# About

A *recursive* routine is one that calls itself, directly or through other routines.
Recursion solves a problem by solving smaller versions of the same problem, until they are small enough to solve directly.
Many problems are defined recursively, such as the factorial of a number, the structure of a family tree, or the folders inside folders on a disk, and recursion follows those definitions closely.

## Base case and recursive case

Every recursive routine needs:

- at least one *base case*, which gives the answer directly, without a recursive call;
- at least one *recursive case*, which calls the routine with arguments closer to a base case.

```pascal
function SumTo(const n : integer) : integer;
begin
  if n = 0 then
    result := 0                   // base case
  else
    result := n + SumTo(n - 1);   // recursive case
end;

SumTo(4) // => 10
```

Each call has its own copy of the parameters and local variables.
`SumTo(4)` waits for `SumTo(3)`, which waits for `SumTo(2)`, and so on, until `SumTo(0)` returns 0; then each waiting call finishes in turn, adding its own `n`.

A recursive procedure works in the same way.
The order of the recursive call and the routine's own work decides the order of the results:

```pascal
procedure CountDown(const n : integer);
begin
  if n > 0 then
  begin
    writeln(n);      // before the call: prints 3, 2, 1
    CountDown(n - 1);
  end;
end;
```

Moving `writeln(n)` after the recursive call prints 1, 2, 3 instead.

## Reaching the base case

Every chain of calls must reach a base case, from every argument the routine accepts.
A routine that steps down by 2, for example, needs a base case for odd numbers and one for even numbers, or a single base case that both reach, such as `n <= 1`.

A routine that never reaches a base case calls itself until it runs out of memory.

### Stack depth

Each call that has not yet finished keeps its parameters, local variables and return address on the [*stack*][wiki-call-stack], a region of memory of fixed size, often 8 MB on Linux.
A chain of a few thousand calls is fine, but a chain of hundreds of thousands, or one that never ends, runs out of stack.

With the track's settings, the program then stops with a `Segmentation fault` from the operating system: no exception is raised, so `try ... except`, from the [Exceptions concept][concept-exceptions], cannot catch it, and output not yet written is lost.
With stack checking turned on, by the `-Ct` flag or `{$S+}` in the code, running out of stack raises [`EStackOverflow`][ref-rtl-estackoverflow] instead.

## Helper routines

A recursive function sometimes needs extra parameters, such as a counter that goes up, or a total so far.
Such a function is usually a *helper*, declared in the unit's `implementation` section and called by the routine in the `interface`:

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

A parameter that carries the result so far is called an *accumulator*:

```pascal
function SumToFrom(const n, total : integer) : integer;
begin
  if n = 0 then
    result := total
  else
    result := SumToFrom(n - 1, total + n);
end;

SumToFrom(4, 0) // => 10
```

Here the recursive call is the last thing the function does, a *tail call*.
Some languages, such as Scheme, promise to turn a tail call into a jump, so that it takes no stack.
Free Pascal makes no such promise, so a tail-recursive function can still run out of stack.

## Mutual recursion and `forward`

Two routines can call each other.
A routine must be declared before it is called, so one of them is first declared with [`forward`][ref-guide-forward], which gives only its heading:

```pascal
function IsOdd(const n : integer) : boolean; forward;

function IsEven(const n : integer) : boolean;
begin
  if n = 0 then
    result := true
  else
    result := IsOdd(n - 1);
end;

function IsOdd(const n : integer) : boolean;
begin
  if n = 0 then
    result := false
  else
    result := IsEven(n - 1);
end;

IsEven(10) // => true
```

Routines declared in a unit's `interface` need no `forward`: the `interface` already declares them.

## Recursion and loops

Any recursive routine with a single recursive call can also be written with a loop, from the [Loops concept][concept-loops], and the loop is usually faster and cannot run out of stack.
Recursion is clearer for problems that branch, where a routine makes several recursive calls, such as working through a tree of folders.

Several recursive calls can repeat a lot of work, though.
This function makes two calls, each of which makes two more, so the number of calls grows exponentially, and `Fibonacci(40)` takes over 300 million calls:

```pascal
function Fibonacci(const n : integer) : Int64;
begin
  if n < 2 then
    result := n
  else
    result := Fibonacci(n - 1) + Fibonacci(n - 2);
end;
```

## Large results

Recursive functions such as the factorial grow very fast.
`20!` is 2432902008176640000, which fits in an `Int64`, but `21!` does not, and `Int64` arithmetic wraps round without an error, as in the [Numbers concept][concept-numbers].
Check the largest argument a function must accept against the range of its result type.

[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-loops]: https://exercism.org/tracks/free-pascal/concepts/loops
[concept-numbers]: https://exercism.org/tracks/free-pascal/concepts/numbers
[ref-guide-forward]: https://www.freepascal.org/docs-html/3.2.2/ref/refse97.html
[ref-rtl-estackoverflow]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/estackoverflow.html
[wiki-call-stack]: https://en.wikipedia.org/wiki/Call_stack
