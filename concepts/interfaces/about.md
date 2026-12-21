# About

An [*interface*][ref-guide-interfaces] declares a set of methods that a class promises to provide, without saying how.
Code written against an interface works with every class that implements it, whatever the class's parent.

A class has a single parent, from the [Inheritance concept][concept-inheritance], but can implement any number of interfaces.
So interfaces suit abilities shared by unrelated classes, such as being drawn, compared or saved, while inheritance suits a family of closely related classes.

## Declaring an interface

```pascal
type
  IShape = interface
    ['{8B9A1C2E-3F4D-4E5A-9B6C-7D8E9F0A1B2C}']
    function Area : double;
    function Name : string;
  end;
```

- An interface has methods, and properties whose `read` and `write` parts are methods of the interface, but no fields: a field is the compile error `An interface, helper or Objective-C protocol or category cannot contain fields`.
- Every method is public, and has no body.
- By convention, interface names start with `I`.

The string in square brackets is the interface's [GUID][ref-guide-guid], a 128-bit number that identifies it.
It is optional, but `as`, `Supports` and `is` need it: without one, they give the compile error `Interface type IShape has no valid GUID`.
Every interface needs its own GUID; Lazarus generates one with Ctrl+Shift+G, and so do tools such as `uuidgen`.

### Interface inheritance

An interface can [extend another][ref-guide-interface-inheritance], and then includes all its methods:

```pascal
type
  INamed = interface
    ['{3B4C5D6E-7F8A-4B9C-8D0E-2F3A4B5C6D7E}']
    function GetName : string;
    property Name : string read GetName;
  end;

  IPet = interface(INamed)
    ['{4C5D6E7F-8A9B-4C0D-9E1F-3A4B5C6D7E8F}']
    function Sound : string;
  end;
```

A class that implements `IPet` must implement `GetName` too, and an `IPet` can be assigned to an `INamed` variable.

## Implementing an interface

A class lists the interfaces it [implements][ref-guide-implementations] after its parent:

```pascal
type
  TSquare = class(TInterfacedObject, IShape, ISized)
  private
    FSide : double;
  public
    constructor Create(const side : double);
    function Area : double;
    function Name : string;
    function Size : integer;
  end;
```

- The class must have a method with the same name, parameters and result as each method of each interface, or the compile error is `No matching implementation for interface method "Size:LongInt;" found`.
- The methods are ordinary methods: they need no `override`, and they can be `virtual`, so that subclasses can change them.
- The methods are found by name, from the class's methods and those it inherits.

An interface variable can hold any object whose class implements the interface, and only the interface's methods can be called through it:

```pascal
function TotalArea(const shapes : array of IShape) : double;
var
  shape : IShape;
begin
  result := 0;
  for shape in shapes do
    result := result + shape.Area;
end;
```

```pascal
TotalArea([TSquare.Create(1.0), TCircle.Create(1.0)]) // => 4.14159...
```

## COM interfaces and reference counting

Free Pascal has two kinds of interface, chosen with the [`{$interfaces}`][ref-prog-interfaces] directive.
In `{$mode ObjFPC}` and `{$mode Delphi}`, the default is `{$interfaces COM}`.

Every COM interface descends from `IUnknown`, also called `IInterface`, which has three methods: `QueryInterface`, `_AddRef` and `_Release`.
A class that implements a COM interface needs them too; a class derived from plain `TObject` gets three `No matching implementation` errors.
[`TInterfacedObject`][ref-rtl-tinterfacedobject] implements them, so it is the usual parent.

With `TInterfacedObject`, an object used through interfaces is [*reference counted*][ref-guide-refcount]:

- assigning the object to an interface variable, or passing it as a value parameter of an interface type, adds one to its count;
- when such a variable goes out of scope, or is given another value or `nil`, the count drops by one;
- when the count reaches zero, the object frees itself.

```pascal
procedure Demo;
var
  shape : IShape;
begin
  shape := TSquare.Create(2.0); // count 1
  writeln(shape.Name);
end; // count 0: the square is freed
```

Even temporary objects are counted: each square in `TotalArea([TSquare.Create(1.0), ...])` is freed after the call.

### Mixing objects and interfaces

A class variable does not count.
So when the same object is held by both a class variable and interface variables, the two kinds disagree about when it should be freed:

```pascal
procedure UseOnce(greeter : IGreeter); // a value parameter: it counts
begin
  writeln(greeter.Greet);
end;

g := TGreeter.Create; // g is a TGreeter variable: count 0
UseOnce(g);           // count 1 during the call, then 0: the greeter is freed
g.Greet               // g now refers to freed memory
```

The other way round, calling `g.Free` while an interface variable still refers to the object raises `EInvalidPointer: Invalid pointer operation`.

A `const` parameter of an interface type does not change the count, so `procedure SayHello(const greeter : IGreeter)` leaves the object alone; but then, if nothing else ever counts it, nothing frees it either.

The safe rule is to hold a reference-counted object only through interface variables, from the moment it is created, and never to call `Free` on it.

### Circular references

Two objects that refer to each other through interface variables keep each other's counts above zero, so neither is ever freed.
One of the references must be a plain pointer or class variable, which does not count.

## CORBA interfaces

With `{$interfaces CORBA}`, set at the top of a unit, the unit's [interfaces][ref-guide-corba] are not reference counted and have no `IUnknown` methods:

```pascal
{$interfaces CORBA}

type
  IShape = interface
    ['IShape']
    function Area : double;
  end;

  TSquare = class(IShape)
    ...
  end;
```

- A class implements CORBA interfaces without `TInterfacedObject`: `class(IShape)` derives from `TObject`.
- Objects are created and freed as usual, with `Free` in `try ... finally`; interface variables never free them.
- Their GUIDs are strings, such as `['IShape']`, any text that is unique.
- `as` and `Supports` work on an object, as in `square as ISized`, but not on a variable of a CORBA interface type, where `as` is the compile error `Class or COM interface type expected`.
- `is` and `as` do not work on a variable of a CORBA interface type, but `is` works on a variable that holds an object.

Some Free Pascal programmers prefer CORBA interfaces, to keep the manual memory management of the [Classes concept][concept-classes], and use COM interfaces only where reference counting is wanted.
The directive applies to the interfaces declared after it in the same unit.

## Checking for an interface

```pascal
Supports(shape, ISized)        // => true if the object implements ISized
Supports(shape, ISized, sized) // as above, and puts the ISized in sized
shape is ISized                // => the same as Supports(shape, ISized)
sized := shape as ISized;      // raises EInvalidCast if it does not
```

[`Supports`][ref-rtl-supports], from `SysUtils`, works on an object or an interface; `as` and `is` work as for classes.

Each of them briefly holds the object through an interface.
So on a reference-counted object held only by a class variable, as in `Supports(square, IShape)` for `square : TSquare`, the count goes up to one and back to zero, and the object is freed: the next use of `square` reads freed memory, and can crash with `EAccessViolation`.
This is one more reason to hold such objects only through interface variables.

## Interfaces in other languages

| Free Pascal | Java | C# | Go |
| ----------- | ---- | -- | -- |
| `IShape = interface ... end` | `interface Shape { ... }` | `interface IShape { ... }` | `type Shape interface { ... }` |
| `class(TInterfacedObject, IShape)` | `implements Shape` | `: IShape` | nothing: a type that has the methods implements the interface |
| reference counting (COM) or none (CORBA) | garbage collection | garbage collection | garbage collection |

Java and C# interfaces can also have default method bodies, which Free Pascal interfaces cannot.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-inheritance]: https://exercism.org/tracks/free-pascal/concepts/inheritance
[ref-guide-corba]: https://www.freepascal.org/docs-html/3.2.2/ref/refse50.html
[ref-guide-guid]: https://www.freepascal.org/docs-html/3.2.2/ref/refse45.html
[ref-guide-implementations]: https://www.freepascal.org/docs-html/3.2.2/ref/refse46.html
[ref-guide-interface-inheritance]: https://www.freepascal.org/docs-html/3.2.2/ref/refse47.html
[ref-guide-interfaces]: https://www.freepascal.org/docs-html/3.2.2/ref/refch7.html
[ref-guide-refcount]: https://www.freepascal.org/docs-html/3.2.2/ref/refse51.html
[ref-prog-interfaces]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu37.html
[ref-rtl-supports]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/supports.html
[ref-rtl-tinterfacedobject]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/tinterfacedobject.html
