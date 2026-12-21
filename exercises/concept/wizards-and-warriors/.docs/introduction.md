# Introduction

## Inheritance

A class can be *derived* from another class, its *parent* or *base class*.
The new class, the *child* or *subclass*, *inherits* every field and method of its parent.
It can add its own, and change what some of the parent's methods do.

This builds on the [Classes concept][concept-classes].

### Deriving a class

The parent's name goes in parentheses after `class`:

```pascal
type
  TShape = class
  private
    FName : string;
  public
    constructor Create(const name : string);
    function Name : string;
  end;

  TSquare = class(TShape)
  private
    FSide : double;
  public
    constructor Create(const side : double);
    function Side : double;
  end;
```

A `TSquare` has the field `FName` and the method `Name` from `TShape`, as well as its own field `FSide`.

Every class has a parent: a class declared with plain `class` is derived from `TObject`, the class at the root of every class tree.
That is where `Create`, `Free` and `ClassName` come from.

### `inherited`

Inside a method, `inherited` calls the parent's version of a method.
A subclass's constructor usually starts by calling its parent's constructor, which sets the parent's fields:

```pascal
constructor TSquare.Create(const side : double);
begin
  inherited Create('square');
  FSide := side;
end;
```

Here `inherited Create('square')` runs `TShape.Create`, which sets `FName`.
A subclass's constructor may take different parameters from its parent's, as `TSquare.Create` does, and it does not need `override`.

### `virtual` and `override`

A method declared `virtual` can be *overridden*: a subclass declares a method with the same name and parameters, marked `override`, and gives it a new body.

```pascal
type
  TShape = class
  public
    function Describe : string; virtual;
  end;

  TSquare = class(TShape)
  public
    function Describe : string; override;
  end;
```

When a virtual method is called, the object's own class decides which version runs, even through a variable of the parent's type:

```pascal
var
  shape : TShape;

shape := TSquare.Create(2.0);
shape.Describe // => calls TSquare.Describe, not TShape.Describe
```

A variable of a class type can hold an object of that class, or of any class derived from it.

An overriding method can still call the parent's version with `inherited`, as in `result := inherited Describe + ' of side 2'`.

A method with the same name as a virtual method of the parent, but without `override`, gives the warning `An inherited method is hidden by ...`, which the track's settings turn into a compile error.
`override` on a method that is not `virtual` in the parent, or that has different parameters, is a compile error too.

#### Overriding `ToString`

`TObject` has a virtual function `ToString`, which returns the class's name.
Any class can override it to describe its objects.
Declare it in the class's `public` section:

```pascal
function ToString : string; override;
```

### Abstract methods

A method declared `virtual; abstract;` has no body in its own class: each subclass must override it.

```pascal
type
  TShape = class
  public
    function Area : double; virtual; abstract;
  end;
```

A class with an abstract method is meant only as a parent.
Calling `Create` on it gives the warning `Constructing a class "TShape" with abstract method "Area"`, a compile error with the track's settings.
The same warning comes from creating a subclass that has not overridden every abstract method.

### Parameters an override does not need

An overriding method must take the same parameters as the method it overrides, even if it does not use them all.
A parameter that a method never uses gives the hint `Parameter "degrees" not used`, which the track's settings turn into a compile error.

For example, if `TShape` has a virtual method `Rotate(const degrees : double) : string`, a circle's override has no use for `degrees`.
To allow this for one method, put compiler directives around the method's body in the `implementation`:

```pascal
{$push}{$warn 5024 off}
function TCircle.Rotate(const degrees : double) : string;
begin
  result := 'a circle looks the same at every angle';
end;
{$pop}
```

`{$warn 5024 off}` turns off that hint, which is number 5024.
`{$push}` saves the compiler's settings and `{$pop}` restores them, so the rest of the unit is still checked.

### `is` and `as`

`is` checks whether an object belongs to a class, or to a class derived from it:

```pascal
shape := TSquare.Create(2.0);
shape is TSquare // => true
shape is TShape  // => true
```

`as` treats an object as one of a subclass, and raises an `EInvalidCast` exception if it is not:

```pascal
(shape as TSquare).Side // => 2.0
```

### `protected`

Besides `private` and `public`, a class can have a `protected` section.
Its fields and methods can be used by the class's own unit, as with `private`, and also by the methods of its subclasses, wherever they are declared.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
