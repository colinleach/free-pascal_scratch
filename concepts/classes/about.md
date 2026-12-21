# About

A [*class*][ref-guide-classes] bundles data, its *fields*, with the routines that work on it, its *methods*.
A value of a class type is an *object*, or an *instance* of the class.
Classes are the basis of object-oriented programming in Free Pascal, and much of the run-time library, such as `TStringList`, from the [String Lists concept][concept-string-lists], and the exception classes from the [Exceptions concept][concept-exceptions], is made of them.

## Declaring a class

```pascal
type
  TCounter = class
  private
    FCount : integer;
    FName : string;
  public
    constructor Create(const name : string; const start : integer);
    destructor Destroy; override;
    procedure Increment;
    function Count : integer;
  end;
```

A class declaration lists fields, then methods; within each visibility section, fields come before methods.
By convention, class names start with `T` and field names with `F`.

A class can be declared only in a `type` section at the top level of a program or unit, not inside a routine.

## Visibility

| Section          | Who can use it                                                        |
| ---------------- | --------------------------------------------------------------------- |
| `strict private` | only the class's own methods                                          |
| `private`        | any code in the same unit as the class                                |
| `strict protected` | the class's own methods, and those of classes that inherit from it  |
| `protected`      | as `private`, and also the methods of classes that inherit from it    |
| `public`         | any code that can see the class                                       |
| `published`      | as `public`, with extra run-time type information, for tools such as Lazarus's form designer |

`private` in Free Pascal is private to the *unit*, not to the class, unlike `private` in Java or C#.
Code in the same unit, including other classes, can read and change a `private` field; `strict private` closes that gap.
Inheritance, and with it `protected`, is the subject of the [Inheritance concept][concept-inheritance].

Members declared before any visibility keyword are `public` (or `published`, under the `{$M+}` directive).

A `private` field that no code in the unit uses gives the note `Private field "TCounter.FName" is never used`, a compile error with the track's settings.

## Methods and `Self`

A method's body is written in the `implementation`, with the class name before the method name:

```pascal
procedure TCounter.Increment;
begin
  FCount := FCount + 1;
end;
```

Inside a method, [`Self`][ref-guide-methods] is the object the method was called on, and the object's fields and methods can be used without it.
`Self` is needed to pass the object to another routine, to compare it with another object, or to tell a field from a parameter or local variable of the same name, as in `Self.count := count`, though the `F` convention avoids that.

Methods can be [overloaded][concept-overloading], as other routines can.

## Constructors

A [constructor][ref-guide-instantiation], usually called `Create`, makes a new object.
Free Pascal sets aside the memory and sets every field to zero, `false`, `nil` or an empty string; the constructor's body then sets the fields that need other values:

```pascal
constructor TCounter.Create(const name : string; const start : integer);
begin
  inherited Create;
  FName := name;
  FCount := start;
end;
```

`inherited Create` calls the constructor of the parent class, here `TObject`, from which every class descends.
`TObject.Create` does nothing, but calling it is a good habit, since the parent may one day be a class whose constructor does something.

A constructor is called on the class, `TCounter.Create('votes', 0)`, and returns the new object.
Calling it on a variable, as in `counter.Create(...)`, creates nothing, and gives no error either.
On a variable that holds `nil`, it does nothing at all; on an existing object, it runs the constructor's body again on that object, as an ordinary method.

A class can have several constructors, with different names or different parameters.
If a constructor raises an exception, the half-built object is freed at once, and the exception carries on to the caller.

## Destructors and `Free`

An object lives until it is freed.
Free Pascal has no garbage collector for classes, so every object created must be freed once, or its memory *leaks*.

[`Free`][ref-rtl-free] frees an object, after checking that the reference is not `nil`, so `Free` on a `nil` reference does nothing.
It calls the *destructor*, `Destroy`, which a class overrides when it has something of its own to free, such as another object it created:

```pascal
destructor TCounter.Destroy;
begin
  // free what this object owns here
  inherited Destroy;
end;
```

- `Destroy` must be declared with `override`; without it, the compiler warns `An inherited method is hidden by "destructor Destroy;"`, a compile error with the track's settings, and `Free` would not call the new destructor.
  `override`, and the `virtual` methods it goes with, are part of the [Inheritance concept][concept-inheritance].
- `inherited Destroy` should come last, after the class has freed its own things.
- Call `Free`, never `Destroy`, from outside the class.

After `Free`, the variable still holds the old reference, which now refers to freed memory.
[`FreeAndNil(x)`][ref-rtl-freeandnil], from `SysUtils`, frees the object and sets the variable to `nil`, which `Assigned(x)` or `x <> nil` can then test.

### `try ... finally`

The usual pattern puts the code that uses an object in a `try ... finally` statement, so that the object is freed even when an exception is raised:

```pascal
counter := TCounter.Create('votes', 0);
try
  counter.Increment;
  writeln(counter.Count);
finally
  counter.Free;
end;
```

`Create` comes before `try`: if it raises an exception, there is no object to free.

## Objects are references

A class variable holds a reference to an object, much as a pointer does in the [Pointers concept][concept-pointers], but without the `^`.
Assigning a class variable copies the reference, not the object, so both variables then refer to the same object:

```pascal
a := TCounter.Create('votes', 5);
b := a;
b.Increment;
a.Count // => 6
a = b   // => true
```

- `=` compares references, so two objects with the same fields are not equal unless they are the same object.
- Passing an object as a `const` parameter protects only the reference: the routine can still call methods that change the object.
- An array of objects holds references; freeing the array, or letting it go out of scope, does not free the objects in it.
- Freeing an object through one variable leaves every other variable that refers to it *dangling*.

This differs from a record, which is copied on assignment, field by field.

## Class variables and class methods

A [class variable][ref-guide-class-fields], declared with `class var`, belongs to the class rather than to any one object: there is a single copy, shared by every object of the class.
A [class method][ref-guide-class-methods], declared with `class function` or `class procedure`, is called on the class, and can use class variables but not the fields of any object:

```pascal
type
  TAlien = class
  private
    class var FCreated : integer;
  public
    constructor Create;
    class function Created : integer;
  end;

constructor TAlien.Create;
begin
  inherited Create;
  FCreated := FCreated + 1;
end;

class function TAlien.Created : integer;
begin
  result := FCreated;
end;
```

```pascal
TAlien.Create.Free; // creates an alien, and frees it at once
TAlien.Create.Free;
TAlien.Created      // => 2
```

## `object` and records with methods

Free Pascal also has the older `object` types, from Turbo Pascal, which are declared like classes but are values, copied on assignment, and need no `Create`.
Records can also have methods, with `{$modeswitch advancedrecords}`.
New code uses classes for objects with an identity, and plain records for values; this syllabus covers neither `object` nor records with methods.

## Classes in other languages

A Free Pascal class is much like a class in Java, C# or Python, and objects are references in all of them.
Java, C# and Python free objects themselves, with a garbage collector, so they have no `Free`; C++ has destructors, and frees an object when it goes out of scope or is deleted, much as Free Pascal does with `Free`.
`Self` is `this` in Java, C# and C++, and `self` in Python, where it is written out as each method's first parameter.

A class can also promise to provide certain methods, whatever its parent: see the [Interfaces concept][concept-interfaces].

[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-inheritance]: https://exercism.org/tracks/free-pascal/concepts/inheritance
[concept-interfaces]: https://exercism.org/tracks/free-pascal/concepts/interfaces
[concept-overloading]: https://exercism.org/tracks/free-pascal/concepts/overloading
[concept-pointers]: https://exercism.org/tracks/free-pascal/concepts/pointers
[concept-string-lists]: https://exercism.org/tracks/free-pascal/concepts/string-lists
[ref-guide-class-fields]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu24.html
[ref-guide-class-methods]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu28.html
[ref-guide-classes]: https://www.freepascal.org/docs-html/3.2.2/ref/refch6.html
[ref-guide-instantiation]: https://www.freepascal.org/docs-html/3.2.2/ref/refse38.html
[ref-guide-methods]: https://www.freepascal.org/docs-html/3.2.2/ref/refse40.html
[ref-rtl-free]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/tobject.free.html
[ref-rtl-freeandnil]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/freeandnil.html
