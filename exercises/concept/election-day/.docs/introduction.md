# Introduction

## Pointers

A *pointer* holds the address of a value in memory, rather than the value itself.
Through a pointer, several parts of a program can share one value: a change made through one of them is seen by all the others.

### Pointer types

`^` before a type makes the type of a pointer to it:

```pascal
type
  PCounter = ^integer;  // a pointer to an integer
```

By convention, the names of pointer types start with `P`, as record types start with `T`.

### `@` and `^`

`@` before a variable gives its address, and `^` after a pointer gives the value it points to, which is called *dereferencing* it:

```pascal
var
  votes : integer;
  counter : PCounter;

votes := 3;
counter := @votes;  // counter points to votes
counter^            // => 3
counter^ := 5;      // changes the value that counter points to
votes               // => 5
```

`counter := ...` changes which value the pointer points to; `counter^ := ...` changes the value itself.

Two pointers are equal, with `=`, when they point to the same place, as in `counter = @votes`.

### `nil`

A pointer that points to nothing holds `nil`.
Dereferencing `nil` stops the program with an *access violation*, an attempt to read memory that is not the program's, so check a pointer before using it when it might be `nil`:

```pascal
counter := nil;
if counter <> nil then
  counter^ := counter^ + 1;
```

### `New` and `Dispose`

`New(p)` creates a new value, of the type that `p` points to, and makes `p` point to it.
The value lasts until `Dispose(p)` frees it, even after the routine that created it has returned:

```pascal
New(counter);
counter^ := 10;
// ...
Dispose(counter);
counter := nil;
```

A function can create a value with `New(result)`, and return a pointer to it:

```pascal
type
  PPrice = ^double;

function NewPrice(const amount : double) : PPrice;
begin
  New(result);
  result^ := amount;
end;

NewPrice(2.5)^ // => 2.5
```

After `Dispose`, the pointer still holds the old address, but the memory there is no longer the program's to use: the pointer is *dangling*.
Setting it to `nil` makes the mistake of using it again easier to spot.
`Dispose(p)` when `p` is `nil` does nothing for a pointer to a simple type, such as an `integer` or a `double`.
For a pointer to a record that holds a `string`, it raises an `EAccessViolation`, so check `p <> nil` first.

A value made with `New` and never disposed of stays in memory until the program ends: a *leak*.

### Pointers to records

`New` works for any type, records too.
`^` comes before the `.` of a field:

```pascal
type
  TElectionResult = record
    name : string;
    votes : integer;
  end;
  PElectionResult = ^TElectionResult;

var
  election : PElectionResult;

New(election);
election^.name := 'Peter';
election^.votes := 51;
```

Leaving out the `^`, as in `election.name`, is the compile error `Illegal qualifier`.

### Pointers as parameters

A routine with a pointer parameter can change the value it points to, even when the parameter is `const`, since `const` protects only the pointer, not the value:

```pascal
procedure AddVote(const counter : PCounter);
begin
  counter^ := counter^ + 1;
end;
```

To change which value the caller's pointer points to, make the pointer a `var` parameter, as in the [Procedures concept][concept-procedures].

[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
