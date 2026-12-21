# About

[`TStringList`][ref-rtl-tstringlist], from the `Classes` unit, is a list of strings that grows as strings are added.
It is one of the most used classes in Free Pascal and Delphi code: it reads and writes lines of text, splits and joins strings, sorts, searches, and holds simple name–value settings.

`TStringList` is a descendant of [`TStrings`][ref-rtl-tstrings], an abstract class, from the [Inheritance concept][concept-inheritance], that declares most of these members.
Routines often take a `TStrings` parameter, so that they accept any kind of string list.

```pascal
uses Classes;

var
  names : TStringList;
begin
  names := TStringList.Create;
  try
    names.Add('Charlie');
    names.Add('alice');
    names.Add('Bob');
  finally
    names.Free;
  end;
end;
```

As with any class, from the [Classes concept][concept-classes], a string list must be freed, and `try ... finally` makes sure it is.

## Basic members

| Member | Does |
| ------ | ---- |
| `Add(s)` | adds `s` at the end, and returns its index |
| `AddStrings(other)` | adds every string of another list |
| `Insert(i, s)` | puts `s` at index `i`, moving later strings along |
| `Delete(i)` | removes the string at index `i` |
| `Exchange(i, j)` | swaps two strings |
| `Clear` | removes every string |
| `Count` | the number of strings |
| `list[i]`, `list.Strings[i]` | the string at index `i`, which can be assigned |
| `IndexOf(s)` | the index of the first `s`, or `-1` |
| `ToStringArray` | the strings, copied into a dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays] |

Indexes run from `0` to `Count - 1`; any other index raises `EStringListError: List index (10) out of bounds`.

```pascal
for name in names do
  writeln(name);

for i := 0 to names.Count - 1 do
  writeln(i, ': ', names[i]);
```

## Case

By default, a `TStringList` **ignores case** when it compares strings: in `IndexOf`, `Find`, `Sort`, `Values` and duplicate checks.

```pascal
names.IndexOf('bob') // => 2, the index of 'Bob'
names.Sort;          // alice, Bob, Charlie
```

Setting [`CaseSensitive`][ref-rtl-casesensitive] to `true` makes them respect case.
Sorting then follows the character codes, so every capital letter comes before every small one:

```pascal
names.CaseSensitive := true;
names.Sort;          // Bob, Charlie, alice
names.IndexOf('bob') // => -1
```

## Sorting and sorted lists

`Sort` sorts the strings once.
Setting `Sorted` to `true` sorts them, and keeps them sorted: `Add` then puts each new string in its place, and `Find(s, index)` uses a fast binary search.

```pascal
list.Add('b');
list.Add('a');
list.Sorted := true;
list.Add('c');
list.Add('aa');            // a, aa, b, c
list.Find('b', i)          // => true, and i is 2
```

In a sorted list, `Insert` and `Exchange` raise `EStringListError: Operation not allowed on sorted list`, since they would break the order.

[`Duplicates`][ref-rtl-duplicates] says what `Add` does with a string that is already in a sorted list:

| Value | `Add` |
| ----- | ----- |
| `dupAccept` | adds it again (the default) |
| `dupIgnore` | does nothing |
| `dupError` | raises `EStringListError: String list does not allow duplicates` |

`Duplicates` has no effect on a list that is not sorted.

## Splitting and joining

### `DelimitedText`

[`DelimitedText`][ref-rtl-delimitedtext] joins the strings, putting `Delimiter` between them; assigning to it splits a string into the list, replacing what was there.

| Property | Default | Does |
| -------- | ------- | -------- |
| `Delimiter` | `,` | the character between strings |
| `QuoteChar` | `"` | the character around a string that contains a delimiter, a space or a quote |
| `StrictDelimiter` | `false` | when `false`, spaces split strings too |

```pascal
list.Add('green apple');
list.Add('pear');
list.DelimitedText // => '"green apple",pear'
```

When splitting, `StrictDelimiter` matters:

```pascal
list.Delimiter := ';';
list.DelimitedText := 'red;green apple;blue'; // 4 strings: red, green, apple, blue
list.StrictDelimiter := true;
list.DelimitedText := 'red;green apple;blue'; // 3 strings: red, green apple, blue
```

With `StrictDelimiter` set, spaces are kept, so `'a, b'` splits into `'a'` and `' b'`, and joining no longer puts quotes around strings that only contain spaces.

`CommaText` is the same as `DelimitedText` with a comma and a double quote, whatever `Delimiter` and `QuoteChar` are.

### `Text`

`Text` joins the strings with `LineBreak`, which is the system's line ending unless the program changes it, and puts one after the last string too.
Assigning to it splits a string at its line breaks:

```pascal
list.Text := 'one' + LineEnding + 'two' + LineEnding; // 2 strings
```

`LoadFromFile(name)` and `SaveToFile(name)` read and write a text file a line at a time; file input and output is not otherwise covered by this syllabus.

## Names and values

A string of the form `name=value` is a *name–value pair*.
[`Values`][ref-rtl-values] treats a string list as a small dictionary, like a `TDictionary` from the [Dictionaries concept][concept-dictionaries], but slower, since it searches the list from the start:

| Member | Does |
| ------ | ---- |
| `Values[name]` | the value for `name`, or `''` |
| `Values[name] := v` | changes the value, or adds `name=v` at the end |
| `Names[i]` | the name of the string at index `i` |
| `ValueFromIndex[i]` | the value of the string at index `i` |
| `IndexOfName(name)` | the index of the pair, or `-1` |
| `NameValueSeparator` | the character between name and value, `=` by default |

```pascal
stock.Add('apples=3');
stock.Values['pears'] := '5';
stock.Values['apples'] // => '3'
stock.Names[1]         // => 'pears'
stock.Values['kiwis']  // => ''
```

`Values` cannot tell a missing name from an empty value: use `IndexOfName` for that.
In Free Pascal 3.2.2, assigning `''` to `Values[name]` leaves the pair as `'name='`, rather than removing it as Delphi does; use `Delete(IndexOfName(name))` to remove a pair.

## Objects

Each string in a list can carry an object, set with `AddObject(s, obj)` and read with `Objects[i]`.
With `OwnsObjects` set to `true`, the list frees the objects when they are removed, or when the list itself is freed.
Generic lists, from the [Generics concept][concept-generics], are usually clearer for this.

## String lists in other languages

- Python's `str.split` and `str.join`, Java's `String.split` and `String.join`, and Go's `strings.Split` and `strings.Join` do what `DelimitedText` does, but on arrays or lists of strings.
- Delphi has the same `TStringList`, with a few differences, such as removing a pair when its value is set to `''`.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-dictionaries]: https://exercism.org/tracks/free-pascal/concepts/dictionaries
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-generics]: https://exercism.org/tracks/free-pascal/concepts/generics
[concept-inheritance]: https://exercism.org/tracks/free-pascal/concepts/inheritance
[ref-rtl-casesensitive]: https://www.freepascal.org/docs-html/3.2.2/rtl/classes/tstringlist.casesensitive.html
[ref-rtl-delimitedtext]: https://www.freepascal.org/docs-html/3.2.2/rtl/classes/tstrings.delimitedtext.html
[ref-rtl-duplicates]: https://www.freepascal.org/docs-html/3.2.2/rtl/classes/tstringlist.duplicates.html
[ref-rtl-tstringlist]: https://www.freepascal.org/docs-html/3.2.2/rtl/classes/tstringlist.html
[ref-rtl-tstrings]: https://www.freepascal.org/docs-html/3.2.2/rtl/classes/tstrings.html
[ref-rtl-values]: https://www.freepascal.org/docs-html/3.2.2/rtl/classes/tstrings.values.html
