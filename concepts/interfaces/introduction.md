# Introduction

An *interface* is a list of methods, with no bodies and no fields.
A class *implements* an interface by declaring that it does, and by having every method the interface lists.
Code written for the interface then works with any class that implements it, even classes that have no parent in common.

This builds on the [Inheritance concept][concept-inheritance]: a class has only one parent class, but it can implement any number of interfaces.

## Declaring an interface

```pascal
type
  IShape = interface
    ['{8B9A1C2E-3F4D-4E5A-9B6C-7D8E9F0A1B2C}']
    function Area : double;
    function Name : string;
  end;
```

By convention, interface names start with `I`.
The string in square brackets is a *GUID*, a unique identifier, which `as` and `Supports` need (see below).
Any new GUID will do, but each interface needs its own; editors such as Lazarus can generate one.

## Implementing an interface

The interfaces a class implements are listed after its parent class:

```pascal
type
  TSquare = class(TInterfacedObject, IShape)
  private
    FSide : double;
  public
    constructor Create(const side : double);
    function Area : double;
    function Name : string;
  end;
```

The methods are ordinary methods, without `override`.
A class that lacks one of them is the compile error `No matching implementation for interface method`.

## Reference counting

In `{$mode ObjFPC}`, interfaces are *COM interfaces* by default, and an object used through them is *reference counted*.
Each interface variable that refers to the object adds one to its count, and the object frees itself when the count drops to zero.

`TInterfacedObject`, a class in the `System` unit that every program uses, provides that counting, which is why it is the usual parent of a class that implements interfaces.
An object held only by interface variables needs no `Free`:

```pascal
procedure Show;
var
  shape : IShape;
begin
  shape := TSquare.Create(2.0);
  writeln(shape.Area:0:1); // => 4.0
end; // the square is freed here, when shape goes out of scope
```

The danger is mixing interface variables with ordinary class variables for the same object.
A class variable does not count, so the object can be freed while the class variable still refers to it.
Calling `Free` on an object that an interface still refers to raises `EInvalidPointer`.
Choose one kind of variable for each object, and keep to it.

## `as` and `Supports`

An object that implements several interfaces can be reached through each of them.
Suppose `TSquare` also implements an interface `ISized`.
`as` asks for another interface, and raises `EInvalidCast` if the object does not implement it.
`Supports`, from `SysUtils`, only checks:

```pascal
Supports(shape, ISized) // => true, if the object also implements ISized
sized := shape as ISized;
```

Both need the interfaces to have a GUID.

## CORBA interfaces

With `{$interfaces CORBA}` at the top of a unit, its interfaces are not reference counted.
A class can then implement them without `TInterfacedObject`, as in `TSquare = class(IShape)`, and its objects are created and freed as usual.

[concept-inheritance]: https://exercism.org/tracks/free-pascal/concepts/inheritance
