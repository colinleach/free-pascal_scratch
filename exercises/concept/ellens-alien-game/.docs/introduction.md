# Introduction

## Classes

A *class* bundles data with the routines that work on it.
Like a record, from the [Records concept][concept-records], a class has *fields*; unlike a record, it also has *methods*, routines that belong to it.
A value of a class type is an *object*, or an *instance* of the class.

### Declaring a class

A class type is declared in a `type` section, with its fields first and then the headings of its methods:

```pascal
type
  TCounter = class
  private
    FCount : integer;
  public
    constructor Create(const start : integer);
    procedure Increment;
    function Count : integer;
  end;
```

By convention, class names start with `T`, and the names of fields with `F`, so that `FCount` cannot be confused with the method `Count`.

### `private` and `public`

`private` and `public` say which parts of the class code outside it may use:

- `public` fields and methods can be used anywhere the class can be;
- `private` fields and methods can be used only by code in the same unit as the class.

Keeping the fields `private` means that other units can change an object only through its methods, which can check that each change makes sense.
A method can still use the `private` fields of another object of its own class, such as `other.FCount` for a parameter `other : TCounter`.

A private field that nothing in the unit uses gives the note `Private field "TCounter.FCount" is never used`, which the track's settings turn into a compile error.

### Methods

Each method is written out in the unit's `implementation`, with the class's name and a `.` before its own:

```pascal
procedure TCounter.Increment;
begin
  FCount := FCount + 1;
end;

function TCounter.Count : integer;
begin
  result := FCount;
end;
```

Inside a method, the object's fields and other methods can be used by their names alone.
`Self` is the object the method was called on, so `FCount` here is short for `Self.FCount`.
`Self` is needed when a method passes its own object to another routine, or compares it with another object.

A method is called on an object with a `.`, as in `counter.Increment`, and the method then works on that object's fields.

### Creating and freeing objects

A *constructor* creates an object.
Its name is usually `Create`, and it is declared with `constructor` in place of `procedure`:

```pascal
constructor TCounter.Create(const start : integer);
begin
  inherited Create;
  FCount := start;
end;
```

`inherited Create` first runs the constructor that every class gets from `TObject`, the class that all classes come from.
Every field starts at zero, `false` or an empty string, before the constructor runs.

The constructor is called on the class, not on a variable, and it returns the new object:

```pascal
var
  counter : TCounter;

counter := TCounter.Create(5);
counter.Increment;
counter.Count // => 6
counter.Free;
```

An object stays in memory until `Free` frees it.
To make sure that `Free` runs even when an exception is raised, from the [Exceptions concept][concept-exceptions], put the code that uses the object in a `try ... finally` statement.
The `finally` part runs whether or not an exception is raised:

```pascal
counter := TCounter.Create(5);
try
  counter.Increment;
finally
  counter.Free;
end;
```

A class variable that refers to no object holds `nil`, but a local variable that was never assigned holds nothing useful.
Calling a method on a variable that was never given an object is a mistake that the compiler warns about: `Local variable "counter" does not seem to be initialized`.

### Objects are references

A class variable holds a *reference* to an object, not the object itself.
Assigning it copies the reference, so both variables refer to the same object:

```pascal
a := TCounter.Create(5);
b := a;
b.Increment;
a.Count // => 6
a = b   // => true: the same object
```

This is unlike a record, which is copied on assignment.
`=` compares references: two different objects are never equal, even with the same fields.

For the same reason, a routine can change an object passed to it as a `const` parameter, since `const` protects only the reference.

[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
