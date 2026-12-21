# About

A [*property*][ref-guide-properties] is a member of a class that is used like a field, but whose reading and writing the class controls.
Behind each property is a field, a method, or both.
Properties let a class keep its fields `private`, as the [Classes concept][concept-classes] recommends, without making every caller write `GetX` and `SetX` calls.

Much of the run-time library is used through properties: `Count` and `Text` of a `TStringList`, from the [String Lists concept][concept-string-lists], and `Message` of an exception, from the [Exceptions concept][concept-exceptions], are all properties.

## Declaring a property

```pascal
type
  TThermostat = class
  private
    FName : string;
    FTarget : double;
    procedure SetTarget(const value : double);
    function GetFahrenheit : double;
  public
    constructor Create(const name : string);
    property Name : string read FName;
    property Target : double read FTarget write SetTarget;
    property Fahrenheit : double read GetFahrenheit;
  end;
```

A property has a name, a type, and access specifiers:

- `read` gives either a field of the same type, or a function with no parameters that returns that type: the *getter*.
- `write` gives either a field of the same type, or a procedure with a single parameter of that type: the *setter*.
  The parameter can be a value or a `const` parameter, but not a `var` parameter.

Any mix is allowed: `Target` reads a field and writes through a method.
A field or method whose type does not match gives the compile error `Illegal symbol for property access`.

Properties are declared after the fields, and usually after the methods, in the `public` section, with the fields and access methods `private`.
By convention, a property `X` has a field `FX`, a getter `GetX` and a setter `SetX`, and the setter's parameter is called `value` or `AValue`.

## Using a property

Outside the class, a property is read and written with the same syntax as a field:

```pascal
thermostat := TThermostat.Create('Hall');
thermostat.Target := 22.5;     // calls SetTarget(22.5)
thermostat.Target              // => 22.5
thermostat.Fahrenheit          // => 72.5
thermostat.Target := thermostat.Target + 1.0;
thermostat.Target              // => 23.5
```

The compiler replaces each use with the field or the method call the property names.
Inside the class's own methods, a property can be used too, but code there often uses the field directly, to skip the setter's checks.

## Read-only and write-only properties

A property with only a `read` part is read-only.
Assigning to it is a compile error:

```pascal
thermostat.Name := 'Attic'; // Error: No member is provided to access property
```

A read-only property is the usual way to show a value that only the class sets, often once, in its constructor.

A property with only a `write` part is write-only, and reading it gives the same error.
Write-only properties are rare: a method such as `SetPassword` is usually clearer.

Note that `private` is private to the unit, not the class: code in the class's own unit can still write the field behind a read-only property.

## Checking values in a setter

A setter can check a value, and raise an exception rather than store a value that makes no sense:

```pascal
procedure TThermostat.SetTarget(const value : double);
begin
  if (value < 5.0) or (value > 30.0) then
    raise EArgumentOutOfRangeException.CreateFmt('Target %.1f is out of range', [value]);
  FTarget := value;
end;
```

```pascal
try
  thermostat.Target := 40.0;
except
  on E : EArgumentOutOfRangeException do
    writeln(E.Message); // => Target 40.0 is out of range
end;
thermostat.Target       // => 23.5: unchanged
```

Check before storing, so that a refused value leaves the object as it was.
A setter can also do more than store the value: it can update other fields, keep a count of changes, or tell other objects.

`EArgumentOutOfRangeException` and `EArgumentException` are declared in `SysUtils`.

## Computed properties

A getter can work out the property's value from other fields, rather than read a field of its own:

```pascal
function TThermostat.GetFahrenheit : double;
begin
  result := FTarget * 9 / 5 + 32;
end;
```

The caller cannot tell a computed property from a stored one, so a class can change how it stores its data without changing the code that uses it.

## A property is not a variable

A property has no address of its own, even one that reads and writes a field directly.
So several things that work on a field do not work on a property.
Suppose that `TThermostat` also had `property Level : integer read FLevel write FLevel`, a property `Position` whose type is a record, and a property `Owner` whose type is a class, and that `Bump` were a procedure with a `var integer` parameter:

```pascal
Inc(thermostat.Level);           // Error: Can't take the address of constant expressions
Bump(thermostat.Level);          // the same error, for a var parameter
thermostat.Position.X := 3;      // Error: Argument cannot be assigned to
```

- `Inc`, `Dec` and other routines that change a `var` parameter cannot take a property: write `thermostat.Level := thermostat.Level + 1` instead.
- A property whose type is a record, from the [Records concept][concept-records], returns a copy, so one of its fields cannot be assigned through it: copy the record into a variable, change it, and assign the whole record back.
- A property whose type is a class returns a reference, so `thermostat.Owner.Name := 'Kim'` does change the object it refers to.

## Starting values and `default`

Every field starts at zero, `false`, `nil` or an empty string, and a property reads whatever its field holds.
To start a property at another value, set its field in the constructor:

```pascal
constructor TThermostat.Create(const name : string);
begin
  inherited Create;
  FName := name;
  FTarget := 20.0;
end;
```

A property declaration can end with [`default` or `stored`][ref-guide-storage], as in:

```pascal
property Level : integer read FLevel write FLevel default 3;
```

Despite its name, `default 3` does **not** set the property's starting value: `Level` still starts at `0`.
`default` and `stored` are for the streaming system, which saves `published` properties to files such as Lazarus forms.
They tell it which values it need not save.

`default` is allowed only on properties of ordinal types, such as integers, `boolean`, `Char` and enumerations, and of set types.
On a `double` or `string` property, it is a compile error, `Property cannot have a default value`.

## Array properties

An [*array property*][ref-guide-array-properties] takes one or more indexes in square brackets.
Its access specifiers must be methods, which take the indexes as their first parameters:

```pascal
type
  TWeek = class
  private
    FDays : array[1..7] of integer;
    function GetDay(const index : integer) : integer;
    procedure SetDay(const index : integer; const value : integer);
  public
    property Days[index : integer] : integer read GetDay write SetDay; default;
  end;
```

```pascal
week.Days[2] := 5;
week[3] := 7;      // Days is the default property
week.Days[3]       // => 7
```

The index need not be an integer: `TStringList` has `Values[name : string]`.
With `; default` after it, an array property becomes the class's [*default property*][ref-guide-default-properties], and can be used with the index after the object alone, as in `week[3]` and `list[0]`.
A class can have only one default property.

## Indexed properties

An [*indexed property*][ref-guide-indexed-properties] passes a fixed integer to its getter or setter, so that one method can serve several properties:

```pascal
property Min : integer index 1 read GetLimit;
property Max : integer index 2 read GetLimit;
```

Here `GetLimit(const which : integer) : integer` receives `1` for `Min` and `2` for `Max`.

## Class properties

A [class property][ref-guide-class-properties], declared with `class property`, belongs to the class rather than to an object, and reads and writes a class variable, or a class method declared with `static` after its heading, as in `class function GetCount : integer; static;`:

```pascal
class property Count : integer read FCount;
```

It is used on the class, as in `TAlien.Count`.

## `published` properties

Properties in a `published` section are given run-time type information, so that tools can find them by name while the program runs.
Lazarus's form designer, the streaming system in `Classes`, and the `fpjsonrtti` unit use this to save and load objects.
Exercises have no need for it.

## Properties in other languages

C# has properties with `get` and `set` blocks, and automatic properties such as `{ get; set; }`, which Free Pascal does not have: a Free Pascal property always names a field or a method.
Python has `@property`, and Java uses plain `getX` and `setX` methods by convention.
Delphi's properties work as Free Pascal's do.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
[concept-records]: https://exercism.org/tracks/free-pascal/concepts/records
[concept-string-lists]: https://exercism.org/tracks/free-pascal/concepts/string-lists
[ref-guide-array-properties]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu35.html
[ref-guide-class-properties]: https://www.freepascal.org/docs-html/3.2.2/ref/refse42.html
[ref-guide-default-properties]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu36.html
[ref-guide-indexed-properties]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu34.html
[ref-guide-properties]: https://www.freepascal.org/docs-html/3.2.2/ref/refse41.html
[ref-guide-storage]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu38.html
