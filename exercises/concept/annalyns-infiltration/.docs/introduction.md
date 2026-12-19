# Introduction

## Booleans

### The `boolean` type

Pascal's type for true-or-false values is `boolean`.
It has exactly two values, `true` and `false`:

```pascal
var
  isOpen : boolean;
```

```pascal
isOpen := true;
```

### Boolean operators

There are four boolean operators, all written as words.

`and` gives `true` only if the expressions on *both* sides are `true`:

```pascal
true and true  // => true
true and false // => false
```

`or` gives `true` if the expression on *either* side is `true`:

```pascal
true or false  // => true
false or false // => false
```

`xor`, "exclusive or", gives `true` if *exactly one* side is `true`:

```pascal
true xor false // => true
true xor true  // => false
```

`not` turns `true` into `false`, and `false` into `true`:

```pascal
not true  // => false
not false // => true
```

### Precedence

In an expression with more than one operator, `not` is applied first, then `and`, then `or` and `xor`, just as `*` comes before `+` in arithmetic:

```pascal
true or true and false   // => true
(true or true) and false // => false
```

In the first line, `and` is applied first, so it means `true or (true and false)`.
`or` and `xor` have the same precedence, so they are applied from left to right.

The rules are easy to misread, so use parentheses to make your meaning clear.

### Functions with boolean results

A function can take `boolean` parameters and return a `boolean` result, just as it does with `integer` values:

```pascal
function CanVote(const isAdult : boolean; const isCitizen : boolean) : boolean;
begin
  result := isAdult and isCitizen;
end;
```

```pascal
CanVote(true, true)  // => true
CanVote(true, false) // => false
```

A name that reads as a yes-or-no question, such as `isAdult` or `CanVote`, makes the meaning of a boolean clear.
