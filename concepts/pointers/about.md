# About

A [*pointer*][ref-guide-pointers] holds the address of a value in memory, rather than the value itself.
Through pointers, several parts of a program can share one value, and a program can create values while it runs, which last until it frees them.

Most Pascal code needs few pointers: dynamic arrays, strings and class instances use them behind the scenes, and manage their memory themselves, or through `Free`, from the [Classes concept][concept-classes].
Pointers are still useful for sharing values, for building linked structures such as lists and trees, and for working with libraries written in C.

## Pointer types

`^` before a type makes the type of a pointer to it:

```pascal
type
  PCounter = ^integer;
  PElectionResult = ^TElectionResult;
```

By convention, pointer types start with `P`.
The `System` unit already declares many, such as `PInteger`, `PDouble` and `PChar`.

A pointer type can be declared before the type it points to, in the same `type` section, so that a record can hold a pointer to another record of its own type:

```pascal
type
  PNode = ^TNode;
  TNode = record
    value : integer;
    next : PNode;
  end;
```

This is how a *linked list* is built: each node points to the next, and the last one holds `nil`.

The type `Pointer` is an *untyped* pointer, which can point to anything, but cannot be dereferenced without first converting it to a typed pointer.

## `@` and `^`

`@` gives the address of a variable or routine, and `^` after a pointer *dereferences* it, giving the value it points to:

```pascal
var
  votes : integer;
  counter : PCounter;

votes := 3;
counter := @votes;
counter^            // => 3
counter^ := 5;
votes               // => 5
```

Assigning to the pointer, `counter := ...`, changes where it points; assigning to `counter^` changes the value there.

`=` and `<>` compare addresses: two pointers are equal when they point to the same place, even if two different places hold equal values.

### `@` and type checks

By default, `@` gives an untyped `Pointer`, which can be assigned to any pointer type, so this compiles, and reads nonsense:

```pascal
var
  d : double;

counter := @d;   // an integer pointer to a double
counter^         // => 0, the low bytes of the double 1.5, read as an integer
```

With `{$T+}` (or `{$typedaddress on}`), `@` gives a typed pointer, and the line is the compile error `Incompatible types: got "^Double" expected "^LongInt"`.

## `nil`

`nil` is a pointer to nothing.
A pointer variable declared inside a routine holds an unknown address until it is given one, so set it to `nil`, or to a real address, before using it.

Dereferencing `nil` raises `EAccessViolation`, or stops a program that does not use `SysUtils` with `Runtime error 216`.
Test for `nil` with `p = nil`, `p <> nil` or `Assigned(p)`.

## `New` and `Dispose`

[`New(p)`][ref-rtl-new] creates a value of the type that `p` points to, on the *heap*, a region of memory for values that outlive the routine that creates them, and makes `p` point to it.
[`Dispose(p)`][ref-rtl-dispose] frees it again.

```pascal
function NewCounter(const start : integer) : PCounter;
begin
  New(result);
  result^ := start;
end;
```

```pascal
counter := NewCounter(10);
counter^ // => 10
Dispose(counter);
counter := nil;
```

`New` sets the fields of a managed type, such as a `string` or a dynamic array, to empty values, and `Dispose` frees them; other values start with whatever was in memory before.
`Dispose(p)` when `p` is `nil` does nothing for a pointer to a simple type, such as an `integer` or a `double`.
For a pointer to a record that holds a managed field, such as a `string`, it raises an `EAccessViolation`, so check `p <> nil` first.

`GetMem` and `FreeMem` allocate and free a number of bytes, without regard to type; they are for low-level code, and do not set up managed fields.

### Dangling pointers

After `Dispose(p)`, `p` still holds the old address, but the memory there may be reused for something else.
A pointer like this is *dangling*, and so is every other pointer that pointed to the same value:

```pascal
New(p);
p^ := 42;
q := p;
Dispose(p);
p := nil;
New(p);
p^ := 99;
q^ // => 99, or anything else: q points to memory that New reused
```

Using a dangling pointer may give a wrong value, crash later, or seem to work, which makes it one of the hardest mistakes to find.
Setting a pointer to `nil` after `Dispose` helps, but does not help other pointers to the same value.

### Leaks

A value made with `New` and never passed to `Dispose` stays in memory until the program ends: a *leak*.
A leak happens most often when the last pointer to a value is overwritten or goes out of scope.

Compiling with `-gh` adds the `heaptrc` unit, which reports at the end of the program every block of memory that was not freed.

## Pointers to records

`^.` reaches a field through a pointer:

```pascal
New(election);
election^.name := 'Peter';
election^.votes := 51;
```

In `{$mode ObjFPC}`, the `^` is required: `election.name` is the compile error `Illegal qualifier`, with the hint `may be pointer dereference is missing`.
In `{$mode Delphi}`, which this track does not use, the `^` may be left out.

A `with` statement, such as `with election^ do writeln(name);`, lets the statement after `do` use the record's fields by their names alone.
It saves repeating the pointer, but makes it harder to see where each name comes from.

## Pointers as parameters

A pointer parameter lets a routine change the value it points to, even when the parameter is `const`: `const` protects the pointer, not the value.

```pascal
procedure AddVote(const counter : PCounter);
begin
  counter^ := counter^ + 1;
end;
```

To change where the caller's pointer points, as `Dispose` followed by `p := nil` does, make it a `var` parameter, as in the [Procedures concept][concept-procedures].

A `var` parameter is often a simpler way to let a routine change a caller's variable, without pointers at all.

## Pointers in other languages

Go and C have pointers much like Pascal's: Go writes `*int` and C writes `int *` for `^integer`, and both write `&x` for `@x`.
Go frees memory itself, with a garbage collector, so it has no `Dispose`; C's `malloc` and `free` are like `GetMem` and `FreeMem`.
Java, JavaScript and Python have no pointers that a program can use directly, but their objects are shared on assignment, as Pascal's class instances are, from the [Classes concept][concept-classes].

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[ref-guide-pointers]: https://www.freepascal.org/docs-html/3.2.2/ref/refse15.html
[ref-rtl-dispose]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/dispose.html
[ref-rtl-new]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/new.html
