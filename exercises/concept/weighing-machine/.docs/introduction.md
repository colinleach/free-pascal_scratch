# Introduction

## Properties

A *property* looks like a field from outside a class, but the class decides what happens when it is read or written.
Reading it can return a field or call a method; writing it can set a field or call a method that checks the new value first.

Properties build on the [Classes concept][concept-classes]: the fields stay `private`, and the properties are `public`.

### Declaring a property

A property is declared in a class, usually after its fields and methods, with `property`, a name, a type, and `read` and `write` parts:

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

- `read` names a field of the property's type, or a function with no parameters that returns that type.
- `write` names a field of the property's type, or a procedure with one parameter of that type.

The property is then used as if it were a field:

```pascal
thermostat := TThermostat.Create('Hall');
thermostat.Target := 22.5;    // calls SetTarget(22.5)
thermostat.Target             // => 22.5, read from FTarget
thermostat.Fahrenheit         // => 72.5, from GetFahrenheit
thermostat.Name               // => 'Hall'
```

By convention, the method that reads a property `X` is called `GetX`, and the one that writes it `SetX`.
A field, a getter or a setter whose type does not match the property's gives the error `Illegal symbol for property access`.

### Read-only properties

A property with no `write` part is *read-only*.
Code outside the class can read `Name`, but `thermostat.Name := 'Attic'` is a compile error, `No member is provided to access property`.
The class's own methods, such as the constructor, still set the field `FName` directly.

### Checking a value in a setter

A setter can refuse a value before storing it, by raising an exception, from the [Exceptions concept][concept-exceptions]:

```pascal
procedure TThermostat.SetTarget(const value : double);
begin
  if (value < 5.0) or (value > 30.0) then
    raise EArgumentOutOfRangeException.CreateFmt('Target %.1f is out of range', [value]);
  FTarget := value;
end;
```

```pascal
thermostat.Target := 40.0; // raises EArgumentOutOfRangeException
thermostat.Target          // => 22.5: unchanged
```

`EArgumentOutOfRangeException` is declared in `SysUtils`.

### Computed properties

A property need not have a field of its own.
`Fahrenheit` is worked out from `FTarget` each time it is read:

```pascal
function TThermostat.GetFahrenheit : double;
begin
  result := FTarget * 9 / 5 + 32;
end;
```

### Starting values

A property's field starts at zero, `false` or an empty string, like every field.
To start it at another value, set the field in the constructor.

A property declaration may end with `default`, as in `property Level : integer read FLevel write FLevel default 3;`.
This does **not** give the property a starting value: `Level` still starts at `0`, and `default` is information for tools that save objects to files.
On a `double` property, `default` is a compile error, `Property cannot have a default value`.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
