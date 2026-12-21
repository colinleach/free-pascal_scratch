# Introduction

## Dictionaries

A *dictionary* stores *values* under *keys*, so that each value can be found quickly from its key.
Other languages call it a map, a hash map or an associative array.

Free Pascal has no dictionary built into the language, but the `Generics.Collections` unit, which comes with the compiler, provides the class `TDictionary`.
A dictionary is an object, as in the [Classes concept][concept-classes]: it is created with `Create`, freed with `Free`, and shared, not copied, on assignment.

### Declaring a dictionary type

`TDictionary` is *generic*: it works with any types of key and value, which are given in angle brackets after `specialize`.
A dictionary from strings to integers is declared as a type:

```pascal
uses Generics.Collections;

type
  TStock = specialize TDictionary<string, integer>;
```

#### Compiler settings

Using `Generics.Collections` gives notes, hints and warnings about code inside `Generics.Collections` itself, which the track's settings make compile errors.
A unit that uses `TDictionary` needs this line after `{$mode ObjFPC}{$H+}`.
Each number in it turns off one such message, for the rest of your unit:

```pascal
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}
```

### Adding and changing values

```pascal
stock := TStock.Create;
try
  stock.Add('apples', 12);
  stock.Add('pears', 6);
  stock.Count            // => 2
  stock['apples']        // => 12
  stock['apples'] := 20; // changes the value of a key that exists
  stock.AddOrSetValue('plums', 3); // adds a key, or changes it if it exists
finally
  stock.Free;
end;
```

- `Add` raises an exception, `EListError`, if the key is already there.
- `stock[key]` raises an `EListError` if the key is not there, whether it is read or assigned to.
- `AddOrSetValue` works either way, adding the key or changing its value.

String keys are case-sensitive: `'apples'` and `'Apples'` are different keys.

### Looking up keys

```pascal
stock.ContainsKey('pears') // => true
stock.ContainsKey('kiwis') // => false
```

`TryGetValue` checks for a key and gets its value in one call.
Its second argument is an `out` parameter, as in the [Procedures concept][concept-procedures].
It returns `true`, and sets that argument to the value, if the key is there.
If the key is not there, it returns `false`, and sets the argument to the type's default value, `0` for an `integer`:

```pascal
var
  quantity : integer;

if stock.TryGetValue('pears', quantity) then
  writeln(quantity); // => 6
```

### Removing keys

```pascal
stock.Remove('pears');
stock.ContainsKey('pears') // => false
```

Removing a key that is not there does nothing.

### Looping over a dictionary

`Keys` and `Values` can be looped over with `for ... in`:

```pascal
var
  fruit : string;

for fruit in stock.Keys do
  writeln(fruit, ': ', stock[fruit]);
```

The order of the keys is not the order they were added in, and may be any order.

### Dictionaries as parameters and results

A function can create a dictionary and return it; the caller then owns it, and must free it.
A dictionary passed as a `const` parameter can still be changed by the routine, since `const` protects only the reference.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
