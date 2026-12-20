# Introduction

## Generics

The [Dictionaries concept][concept-dictionaries] used `TDictionary`, a *generic* class: one declaration that works with any types of key and value, given in angle brackets after `specialize`.
This concept shows how to write generic classes and routines of your own, and how to use `TList`, the generic list from `Generics.Collections`.

### Declaring a generic class

A generic class is declared with `generic`, and one or more *type parameters* in angle brackets.
Inside the class, a type parameter can be used wherever a type can, for fields, parameters and results:

```pascal
type
  generic TBox<T> = class
  private
    FContents : T;
  public
    constructor Create(const item : T);
    function Contents : T;
  end;
```

Its methods are written out as usual, with the class's name alone, without the type parameter:

```pascal
constructor TBox.Create(const item : T);
begin
  inherited Create;
  FContents := item;
end;

function TBox.Contents : T;
begin
  result := FContents;
end;
```

A method's parameter cannot have the same name as a member of its class, even in a different case: a parameter `contents` beside the method `Contents` is the compile error `Duplicate identifier`.

### Specializing

A generic class is a pattern, not a class.
`specialize` makes a class from it, for particular types.
The new class can then be used as any class can:

```pascal
type
  TIntBox = specialize TBox<integer>;
  TStringBox = specialize TBox<string>;

box := TIntBox.Create(42);
box.Contents // => 42
box.Free;
```

The compiler checks the generic's code again for each specialization.
Code that does something the type cannot do, such as `a > b` on a record, compiles in the generic, but fails when it is specialized with that type: `Operator is not overloaded`.

### `Default`

`Default(T)` gives the default value of any type: `0` for numbers, `''` for strings, `false` for `boolean`, `nil` for classes.
It is how generic code gets an "empty" value without knowing the type:

```pascal
Default(integer) // => 0
Default(string)  // => ''
```

### `TList`

`TList`, from `Generics.Collections`, is a list that grows as items are added:

```pascal
type
  TIntList = specialize TList<integer>;

numbers := TIntList.Create;
try
  numbers.Add(30);
  numbers.Add(10);
  numbers.Count // => 2
  numbers[0]    // => 30, the first item: indexes start at 0
finally
  numbers.Free;
end;
```

As with a dictionary, a unit that specializes `TList` needs this line after `{$mode ObjFPC}{$H+}`, to turn off messages about code inside `Generics.Collections`, which the track's settings make compile errors:

```pascal
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}
```

If a generic class of your own uses `TList`, every unit that specializes it needs the line too.

A generic class can declare a type that depends on its type parameter, at the start of a section, with `type`:

```pascal
generic TShelf<T> = class
public
  type
    TItems = specialize TList<T>;
private
  // fields and methods, as in any class
end;
```

A visibility keyword, such as `private`, ends the nested `type` section.

Code outside the class names it through the specialized class, as in `TStringShelf.TItems`.

### Generic routines

A function or procedure can be generic too.
It is declared with `generic`, and called with `specialize`:

```pascal
generic procedure Swap<T>(var a, b : T);
var
  temp : T;
begin
  temp := a;
  a := b;
  b := temp;
end;

specialize Swap<integer>(x, y);
```

[concept-dictionaries]: https://exercism.org/tracks/free-pascal/concepts/dictionaries
