# About

Pascal has three loops: [`for`][ref-guide-for], which runs a set number of times, and [`while`][ref-guide-while] and [`repeat`][ref-guide-repeat], which run until a condition changes.

## The `for` loop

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

`to` counts up, and `downto` counts down:

```pascal
total := 0;
for i := 3 downto 1 do
  total := total * 10 + i; // i is 3, then 2, then 1
// total is now 321
```

Both ends are included, so `for i := 1 to 5` runs five times.
If the start is already past the end, as in `for i := 5 to 1`, the loop does not run at all.

The loop runs a single statement; to run several, group them between `begin` and `end`, as in the [Conditionals concept][concept-conditionals].

### Rules for the loop variable

- It must be declared in the `var` section, like any other variable.
- It must have an ordinal type: an integer, a `boolean`, a character or an enumeration, but not a real.
  `for x := 1 to 3`, with `x` a `double`, is a compile error: `Ordinal expression expected`.
- It cannot be changed inside the loop: `i := 5` in the loop body is a compile error, `Illegal assignment to for-loop variable "i"`.
- Its value after the loop is undefined.
  The compiler does not warn if you use it, so keep any value you need in another variable.

The start and end values are worked out once, before the loop starts.
Changing a variable used for the end, inside the loop, does not change how many times it runs.

### Counting in steps

Pascal's `for` always counts in steps of 1, up or down.
It has no way to give a different step, unlike Python's `range(0, 10, 2)`, or a C or Java `for` loop with `i += 2`.
To count in other steps, use a `while` loop, or work out the value from the loop variable, as in `2 * i`.

### Other ordinal types

A `for` loop can count over characters, as in `for c := 'a' to 'e' do`, or over the values of an enumeration.
The [Chars concept][concept-chars] and the [Enums concept][concept-enums] cover these.

Free Pascal also has a `for ... in` loop, which runs over the characters of a string or the items of an array; the [Chars concept][concept-chars] and the [Arrays concept][concept-arrays] describe it.

## The `while` loop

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

## The `repeat` loop

A `repeat ... until` loop tests its condition *after* each run, and stops as soon as it is `true`:

```pascal
n := 10;
repeat
  n := n - 3;
until n < 0;
// n is now -2
```

It always runs at least once, even if the condition is `true` to start with.

Notice the two differences from `while`:

- `while` goes on while its condition is `true`; `repeat` goes on *until* its condition is `true`.
- `repeat` and `until` already mark where the loop starts and ends, so several statements between them need no `begin` and `end`.

`repeat ... until` is like `do ... while` in C, Java and JavaScript, but with the condition the other way round.

## Choosing a loop

- Use `for` when the number of runs is known before the loop starts.
- Use `while` when the loop might not need to run at all.
- Use `repeat` when it must run at least once.

## `Inc` and `Dec`

[`Inc`][ref-rtl-inc] and [`Dec`][ref-rtl-dec] add to or subtract from a variable:

```pascal
n := 5;
Inc(n);     // n is 6
Inc(n, 10); // n is 16
Dec(n);     // n is 15
Dec(n, 3);  // n is 12
```

They work only on ordinal types, such as integers and characters: `Inc` on a `double` is a compile error.
Pascal has no `++` operator, as in C, Java and JavaScript.
Free Pascal does accept `+=`, `-=`, `*=` and `/=`, so `n += 2` adds 2 to `n`, but `Inc(n)` and `n := n + 1` are more usual in Pascal code.

## Leaving a loop early

[`break`][ref-rtl-break] leaves the loop at once, and [`continue`][ref-rtl-continue] skips the rest of the current run and goes on to the next:

```pascal
total := 0;
for i := 1 to 10 do
begin
  if i mod 2 = 0 then
    continue; // skip even numbers
  if i > 7 then
    break;    // stop after 7
  total := total + i;
end;
// total is now 16: 1 + 3 + 5 + 7
```

In nested loops, `break` and `continue` affect only the innermost loop.
`exit`, from the [Procedures concept][concept-procedures], leaves the whole function or procedure, and with it every loop.

A loop with a condition that is always `true`, such as `while true do`, runs until a `break` stops it.
This is sometimes the clearest way to write a loop whose test belongs in the middle.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-conditionals]: https://exercism.org/tracks/free-pascal/concepts/conditionals
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-for]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu58.html
[ref-guide-repeat]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu60.html
[ref-guide-while]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu61.html
[ref-rtl-break]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/break.html
[ref-rtl-continue]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/continue.html
[ref-rtl-dec]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/dec.html
[ref-rtl-inc]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/inc.html
