# Introduction

A `TStringList`, from the `Classes` unit, is a list of strings that grows as strings are added.
It is a class, from the [Classes concept][concept-classes], so it is created, and freed when it is no longer needed:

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
    names.Count // => 3
    names[0]    // => 'Charlie': indexes start at 0
  finally
    names.Free;
  end;
end;
```

Unlike a dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays], a string list grows by itself, and can sort, search, split and join its strings.

## Working with the strings

| Member | Does |
| ------ | ---- |
| `Add(s)` | adds `s` at the end |
| `Insert(i, s)` | puts `s` at index `i` |
| `Delete(i)` | removes the string at index `i` |
| `Clear` | removes every string |
| `Count` | the number of strings |
| `list[i]` | the string at index `i`, which can also be assigned |
| `IndexOf(s)` | the index of `s`, or `-1` if it is not there |
| `Sort` | sorts the strings |

A `for ... in` loop, as in the [Arrays concept][concept-arrays], goes through the strings in order, where `name` is a `string` variable:

```pascal
for name in names do
  writeln(name);
```

An index outside `0` to `Count - 1` raises the exception `EStringListError`, as in the [Exceptions concept][concept-exceptions].

By default, `IndexOf` and `Sort` **ignore case**: `IndexOf('bob')` finds `'Bob'`, and `Sort` puts `'alice'` before `'Bob'`.
Set `CaseSensitive` to `true` to make them respect it.

## Splitting and joining

`DelimitedText` joins the strings with the character in `Delimiter`, a comma by default, and assigning to it splits a string into the list:

```pascal
names.Delimiter := ';';
names.StrictDelimiter := true;
names.DelimitedText := 'red;green apple;blue';
names.Count // => 3
names[1]    // => 'green apple'
```

Without `StrictDelimiter := true`, spaces also split the string, so `'green apple'` would become two strings.

`Text` joins the strings with line breaks, and assigning to it splits a string at its line breaks.

## Names and values

A string such as `'apples=3'` is a *name–value pair*.
`Values[name]` finds the value for a name, or `''` if there is none, and assigning to it changes the value, or adds a new pair:

```pascal
stock.Add('apples=3');
stock.Values['pears'] := '5';
stock.Values['apples'] // => '3'
stock.Values['kiwis']  // => ''
```

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-exceptions]: https://exercism.org/tracks/free-pascal/concepts/exceptions
