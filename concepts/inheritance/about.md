# About

*Inheritance* lets one class build on another.
A class *derived* from a *parent* class inherits all its fields and methods, adds its own, and can replace the parent's *virtual* methods with its own versions.
Together with the [Classes concept][concept-classes], this is the heart of object-oriented programming in Free Pascal, and much of the run-time library is built on it: every exception class, from the [Exceptions concept][concept-exceptions], is derived from `Exception`, which is derived from `TObject`.

## Deriving a class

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

`TSquare` inherits `FName` and `Name` from `TShape`.
A class has exactly one parent: Free Pascal has no multiple inheritance of classes, though a class can implement several interfaces, from the [Interfaces concept][concept-interfaces].

A class declared with plain `class` is derived from [`TObject`][ref-rtl-tobject], so `class` and `class(TObject)` mean the same.
`TObject` gives every class `Create`, `Destroy`, `Free`, `ClassName` and `ToString`, among other methods.

An object of a subclass can be used anywhere an object of its parent is expected:

```pascal
var
  shape : TShape;

shape := TSquare.Create(2.0); // a TSquare is a TShape
```

The other way round needs a check, with `as` (see below): assigning a `TShape` to a `TSquare` variable is the compile error `Incompatible types: got "TShape" expected "TSquare"`.

## Constructors and `inherited`

[`inherited`][ref-guide-inherited] calls the parent's version of a method.
A subclass's constructor calls its parent's constructor to set the inherited fields, then sets its own:

```pascal
constructor TSquare.Create(const side : double);
begin
  inherited Create('square');
  FSide := side;
end;
```

`inherited` alone, without a method name, calls the parent's method of the same name with the same arguments.

Destructors work the other way round: a subclass's `Destroy`, declared with `override`, frees what the subclass owns, then calls `inherited Destroy` last.

## Virtual methods and `override`

A [virtual method][ref-guide-virtual] can be replaced in a subclass.
The parent declares it `virtual`; the subclass declares a method with the same name, parameters and result type, marked `override`:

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

function TShape.Describe : string;
begin
  result := 'a ' + FName;
end;

function TSquare.Describe : string;
begin
  result := inherited Describe + ' of side ' + FloatToStr(FSide);
end;
```

```pascal
shape := TSquare.Create(2.0);
shape.Describe // => 'a square of side 2'
```

The version that runs depends on the class of the object, not on the type of the variable, so code written for `TShape` works with every kind of shape.
This is called *polymorphism*.
A method in the parent can call a virtual method too, and the subclass's override runs.
If `TShape` also declares `function Summary : string;` and an abstract `Area` (see below):

```pascal
function TShape.Summary : string;
begin
  result := Format('%s with area %.2f', [Describe, Area]);
end;
```

### Mistakes the compiler catches

| Code | Message |
| ---- | ------- |
| a method with the same name as a parent's virtual method, without `override` | `Warning: An inherited method is hidden by ...` |
| `override` on a method that is not `virtual` in the parent | `Error: There is no method in an ancestor class to be overridden` |
| `override` with different parameters or result | the same error |

The warning is a compile error with the track's settings.
If hiding the parent's method is really meant, `reintroduce` in place of `override` says so, and silences the warning; the parent's method then still runs through a variable of the parent's type.

### Non-virtual methods

A method without `virtual` is *non-virtual*: the type of the variable, not the class of the object, decides which version runs.
In Java every method can be overridden unless it is `final`, and in Python every method can; Free Pascal, like C# and C++, overrides only methods declared virtual.

Free Pascal's `static` keyword is something else: it marks class methods.

`dynamic` is another word for `virtual`, which saves memory at the cost of slower calls; new code uses `virtual`.

### `ToString`

[`TObject.ToString`][ref-rtl-tostring] is virtual, and returns the class's name.
Overriding it, with `function ToString : string; override;` in the class, is the usual way to describe an object:

```pascal
function TShape.ToString : string;
begin
  result := 'Shape: ' + FName;
end;
```

## Abstract methods and classes

A method declared `virtual; abstract;` has no body: it says that every subclass must provide one.

```pascal
type
  TShape = class
  public
    function Area : double; virtual; abstract;
  end;
```

A class with an abstract method is an *abstract class*, meant only as a parent.

- Calling `Create` on it, or on a subclass that has not overridden every abstract method, gives the warning `Constructing a class "TShape" with abstract method "Area"`, a compile error with the track's settings.
- If an abstract method is called anyway, it raises `EAbstractError`, with the message `Abstract method called`.

A class can also be marked [`class abstract`][ref-guide-abstract-sealed], with or without abstract methods: creating one gives the warning `Creating an instance of abstract class`.
A `class sealed` cannot have subclasses: deriving from one is the error `Cannot create a descendant of the sealed class`.

## Parameters an override does not use

An override must keep every parameter of the method it overrides, even one it has no use for.
A parameter that a method never uses gives the hint `Parameter "degrees" not used`, a compile error with the track's settings.

The hint can be turned off for one method with [compiler directives][ref-prog-warn] around its body, in the `implementation`:

```pascal
{$push}{$warn 5024 off}
function TCircle.Rotate(const degrees : double) : string;
begin
  result := 'a circle looks the same at every angle';
end;
{$pop}
```

- `{$warn 5024 off}` turns off message 5024, the unused parameter hint.
- [`{$push}`][ref-prog-push] saves the compiler's settings and `{$pop}` restores them, so the rest of the unit is still checked.
- Around the method's heading in the class declaration, the directives have no effect: the hint is given when the body is compiled.

## Checking the class of an object

The [class operators][ref-guide-class-operators] `is` and `as` work with the class of an object at run time:

```pascal
shape := TSquare.Create(2.0);
shape is TSquare        // => true
shape is TShape         // => true
shape is TCircle        // => false
(shape as TSquare).Side // => 2.0
(shape as TCircle).Area // raises EInvalidCast: Invalid type cast
```

- `x is TClass` is `true` if `x` is an object of `TClass` or of a class derived from it, and `false` if `x` is `nil`.
- `x as TClass` gives `x` as a `TClass`, and raises `EInvalidCast` if `x` is an object of another class; on `nil`, it gives `nil`.
- A *type cast*, `TSquare(shape)`, does not check: on the wrong kind of object, it gives wrong results or crashes.
  Use it only straight after an `is` check, or use `as`.

Often, a virtual method is better than a chain of `is` checks: each class then says for itself what it does.

`TObject` also has methods that describe the class: `ClassName` (`'TSquare'`), `ClassParent` (the parent class) and `InheritsFrom(TShape)` (`true`).

## Visibility: `protected`

| Section            | Who can use it                                                    |
| ------------------ | ----------------------------------------------------------------- |
| `private`          | any code in the class's unit                                      |
| `strict private`   | only the class's own methods                                      |
| `protected`        | any code in the class's unit, and the methods of every subclass   |
| `strict protected` | the methods of the class and of its subclasses                    |
| `public`           | any code                                                          |

A subclass in another unit cannot use its parent's `private` fields.
Making them `protected` lets subclasses use them, while the rest of the program still cannot; but every subclass then depends on them, so many classes keep their fields `private` and give subclasses `protected` methods instead.

A virtual method that only subclasses should call or override is often `protected`, as `Describe` could be in `TShape`.

## Inheritance in other languages

| Free Pascal | Java | C# | Python |
| ----------- | ---- | -- | ------ |
| `class(TShape)` | `extends Shape` | `: Shape` | `(Shape)` |
| `inherited` | `super` | `base` | `super()` |
| `virtual` and `override` | every method not `final`, `static` or `private`, `@Override` optional | `virtual` and `override` | every method |
| `virtual; abstract;` | `abstract` | `abstract` | `@abstractmethod` |
| `is` and `as` | `instanceof` and a cast | `is` and `as` (`as` gives `null` on failure) | `isinstance` |

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-interfaces]: https://exercism.org/tracks/free-pascal/concepts/interfaces
[ref-guide-abstract-sealed]: https://www.freepascal.org/docs-html/3.2.2/ref/refse36.html
[ref-guide-class-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu51.html
[ref-guide-inherited]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu32.html
[ref-guide-virtual]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu27.html
[ref-prog-push]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu63.html
[ref-prog-warn]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu80.html
[ref-rtl-tobject]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/tobject.html
[ref-rtl-tostring]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/tobject.tostring.html
