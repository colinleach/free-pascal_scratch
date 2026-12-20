# About

A *dictionary* maps *keys* to *values*: each key appears at most once, and its value can be found, changed or removed quickly, without searching through every entry.
Other languages call it a map (Go, Java), a dict (Python), a hash (Ruby) or an associative array.

Free Pascal has no dictionary type built into the language.
The [`Generics.Collections`][ref-fpwiki-tdictionary] unit, which comes with the compiler, provides the class `TDictionary`, along with lists, stacks, queues and sets.
The older units `Contnrs` and `fgl` have other maps, such as `TFPGMap`, but new code usually uses `Generics.Collections`.

## Declaring a dictionary type

`TDictionary` is a [*generic* class][ref-fpwiki-generics]: a pattern with type parameters, here the key type and the value type.
`specialize` fills them in, to make an ordinary class:

```pascal
uses Generics.Collections;

type
  TStock = specialize TDictionary<string, integer>;
```

[Specializing][ref-guide-specialize] can also be done in a `var` section, as in `ages : specialize TDictionary<string, integer>;`, but a named type is shorter to use, and the same name can be used for parameters and results.

Keys can be strings, integers, characters, enumerations and most other simple types; values can be any type, including records, dynamic arrays and objects.
The [Generics concept][concept-generics] shows how to write generic classes and routines of your own.

### Compiler settings

`Generics.Collections` in Free Pascal 3.2.2 gives notes, hints and warnings about its own code whenever a dictionary type is specialized, such as `Constructing a class "TCustomDictionaryEnumerator..." with abstract method` and `Call to subroutine ... marked as inline is not inlined`.
The track's settings make every one of them a compile error, so a unit that specializes `TDictionary` needs this line after `{$mode ObjFPC}{$H+}`:

```pascal
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}
```

The [`$WARN`][ref-prog-warn] directive turns off one message by its number:

| Number | Message |
| ------ | ------- |
| 4046 | `Constructing a class ... with abstract method ...` |
| 5024 | `Parameter ... not used` |
| 5062 | `Found abstract method: ...` |
| 5071 | `Private type ... never used` |
| 6058 | `Call to subroutine ... marked as inline is not inlined` |

They are turned off for the whole unit, so the unit's own code is no longer checked for these messages either.

## Creating and freeing

A dictionary is an object, as in the [Classes concept][concept-classes]: create it with `Create`, and free it with `Free`, usually in `try ... finally`:

```pascal
var
  stock : TStock;

stock := TStock.Create;
try
  stock.Add('apples', 12);
finally
  stock.Free;
end;
```

Like any object, a dictionary is shared on assignment, not copied: after `other := stock`, both variables refer to the same dictionary.
Freeing it releases the memory of its strings, numbers and records; objects stored as values are not freed (see `TObjectDictionary` below).

## Adding, reading and changing

| Call | Key not there | Key there |
| ---- | ------------- | --------- |
| `stock.Add(key, value)` | adds it | raises `EListError: Duplicates not allowed in dictionary` |
| `stock.AddOrSetValue(key, value)` | adds it | changes its value |
| `stock[key]` | raises `EListError: Dictionary key does not exist` | its value |
| `stock[key] := value` | raises `EListError: Item not found` | changes its value |

`stock[key]` is short for `stock.Items[key]`, the dictionary's default array property, from the [Properties concept][concept-properties].
Unlike Python, Go, Java and C#, assigning to a key that is not there does not add it: use `Add` or `AddOrSetValue`.

```pascal
stock.Add('pears', 6);
stock['pears'] := stock['pears'] + 1;
stock['pears']                    // => 7
stock.AddOrSetValue('plums', 3);
stock.Count                       // => 3
```

String keys are compared exactly, so they are case-sensitive: `'Apples'` is not `'apples'`.

## Looking up keys

```pascal
stock.ContainsKey('plums')  // => true
stock.ContainsKey('Plums')  // => false
stock.ContainsValue(7)      // => true, after searching every value
```

[`TryGetValue`][ref-fpwiki-tdictionary] looks a key up once, and is the usual way to read a key that may be missing:

```pascal
var
  quantity : integer;

stock.TryGetValue('plums', quantity) // => true, and quantity is 3
stock.TryGetValue('kiwis', quantity) // => false, and quantity is 0
```

Its second argument is an `out` parameter, from the [Procedures concept][concept-procedures]: when the key is missing, it is set to the value type's default, `0`, `''`, `false` or `nil`.
Checking with `ContainsKey` and then reading `stock[key]` gives the same result, but looks the key up twice.

## Removing keys

```pascal
stock.Remove('plums');   // removes the key and its value
stock.Remove('nothing'); // does nothing: the key is not there
stock.Clear;             // removes every key
stock.Count              // => 0
```

## Looping

`for ... in` loops over the keys, the values, or the pairs:

```pascal
var
  fruit : string;
  quantity : integer;
  pair : TStock.TDictionaryPair;

for fruit in stock.Keys do
  writeln(fruit, ' ', stock[fruit]);

for quantity in stock.Values do
  writeln(quantity);

for pair in stock do
  writeln(pair.Key, ' = ', pair.Value);
```

- `TStock.TDictionaryPair` is a record with the fields `Key` and `Value`.
- The order is the order of the dictionary's hash table, not the order the keys were added in, and can change as keys are added: never rely on it.
  To get the keys in order, copy them with `stock.Keys.ToArray` into a dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays], and sort it with `specialize TArrayHelper<string>.Sort(keys)`, also from `Generics.Collections`.
- Do not add or remove keys inside a loop over the same dictionary.
  Copy the keys first, with `stock.Keys.ToArray`, and loop over the copy:

```pascal
for fruit in stock.Keys.ToArray do
  if stock[fruit] = 0 then
    stock.Remove(fruit);
```

## Dictionaries of objects

A plain `TDictionary` never frees the objects stored in it.
[`TObjectDictionary`][ref-fpwiki-tdictionary] can own them, and free them when they are removed, replaced, or the dictionary is freed:

```pascal
type
  TBoxes = specialize TObjectDictionary<string, TBox>;

boxes := TBoxes.Create([doOwnsValues]);
```

`doOwnsKeys` does the same for keys that are objects.

## Dictionaries in other languages

| Free Pascal | Python | Go | Java | C# |
| ----------- | ------ | -- | ---- | -- |
| `specialize TDictionary<string, integer>` | `dict` | `map[string]int` | `HashMap<String, Integer>` | `Dictionary<string, int>` |
| `d.Add(k, v)`, `d.AddOrSetValue(k, v)` | `d[k] = v` | `d[k] = v` | `d.put(k, v)` | `d.Add(k, v)`, `d[k] = v` |
| `d.TryGetValue(k, v)` | `d.get(k)` | `v, ok := d[k]` | `d.get(k)` | `d.TryGetValue(k, out v)` |
| `d.Free` | garbage collection | garbage collection | garbage collection | garbage collection |

C#'s `Dictionary` is the closest: Free Pascal's `TDictionary` follows Delphi's, which has the same methods.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-generics]: https://exercism.org/tracks/free-pascal/concepts/generics
[concept-procedures]: https://exercism.org/tracks/free-pascal/concepts/procedures
[concept-properties]: https://exercism.org/tracks/free-pascal/concepts/properties
[ref-fpwiki-generics]: https://wiki.freepascal.org/Generics
[ref-fpwiki-tdictionary]: https://wiki.freepascal.org/TDictionary
[ref-guide-specialize]: https://www.freepascal.org/docs-html/3.2.2/ref/refse54.html
[ref-prog-warn]: https://www.freepascal.org/docs-html/3.2.2/prog/progsu80.html
