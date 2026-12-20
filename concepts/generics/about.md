# About

[*Generics*][ref-guide-generics] let one declaration of a class, record or routine work with many types.
The declaration has *type parameters*, placeholders for types; *specializing* it fills them in with real types, and gives an ordinary class, record or routine.
The collections of `Generics.Collections`, such as `TDictionary` from the [Dictionaries concept][concept-dictionaries] and `TList`, are all generic classes.

## Generic classes

```pascal
type
  generic TBox<T> = class
  private
    FContents : T;
  public
    constructor Create(const item : T);
    function Contents : T;
    procedure Put(const item : T);
  end;

constructor TBox.Create(const item : T);
begin
  inherited Create;
  FContents := item;
end;
```

- [`generic`][ref-guide-generic-definition] comes before the name, and the type parameters follow in angle brackets.
- Inside the class, `T` can be used wherever a type can: for fields, parameters, results and local variables.
- The methods are written with the class's name alone, as `TBox.Create`, not `TBox<T>.Create`.
- A generic can have several type parameters, as in `generic TPair<TKey, TValue> = record ... end;`.

Records can be generic too, with `generic TPair<A, B> = record`.

A method's parameter cannot have the same name as a member of its class: Pascal ignores case, so a parameter `contents` beside the method `Contents` is the compile error `Duplicate identifier "Contents"`.
This applies to every class, not only generic ones.

## Specializing

[`specialize`][ref-guide-specialize] makes a real type from a generic one:

```pascal
type
  TIntBox = specialize TBox<integer>;
  TNames = specialize TBox<string>;

var
  box : TIntBox;
  other : specialize TBox<double>; // in a var section too
```

Each specialization is a separate class: a `TIntBox` cannot be assigned to a `TNames` variable.
Two specializations with the same type arguments are the same type, even when declared in different places.

In `{$mode Delphi}`, the keywords are left out: `TBox<T> = class` and `TBox<integer>`.
The track uses `{$mode ObjFPC}`, which needs them.

### When the compiler checks the code

The compiler checks a generic's code once when it is declared, and again for each specialization, with the real types.
Code that only some types allow, such as `a > b`, compiles in the generic, but fails for a type that does not have it.
Here `TPoint` is a record type, and `p` and `q` are `TPoint` variables:

```pascal
generic function Larger<T>(const a, b : T) : T;
begin
  if a > b then
    result := a
  else
    result := b;
end;

specialize Larger<integer>(3, 9)      // => 9
specialize Larger<string>('pear', 'apple') // => 'pear'
specialize Larger<TPoint>(p, q)       // Error: Operator is not overloaded: "TPoint" > "TPoint"
```

The error is reported at the line inside the generic, not at the `specialize`, which can be confusing.

## Constraints

A [constraint][ref-guide-constraints] limits which types a type parameter accepts, and lets the generic's code use what those types have:

```pascal
type
  generic TNamer<T : TShape> = class
    function Describe(const shape : T) : string;
  end;

function TNamer.Describe(const shape : T) : string;
begin
  result := 'a ' + shape.Name; // allowed: every T is a TShape
end;
```

| Constraint | Accepts |
| ---------- | ------- |
| `T : class` | any class |
| `T : TShape` | `TShape` and the classes derived from it, from the [Inheritance concept][concept-inheritance] |
| `T : IShape` | classes that implement an interface, from the [Interfaces concept][concept-interfaces] |
| `T : record` | any record type, but not numbers or strings |

Specializing with a type that breaks the constraint is a compile error, such as `class type expected, but got "LongInt"`.

## `Default`

[`Default(T)`][ref-guide-default] is the default value of a type: `0`, `0.0`, `''`, `false`, `nil`, or a record whose fields all have their defaults.
Generic code uses it for an "empty" value of a type it does not know:

```pascal
Default(integer) // => 0
Default(string)  // => ''
Default(boolean) // => false
```

## Generic routines

Functions and procedures can be generic, and are called with `specialize`:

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
specialize Swap<string>(s, t);
```

Free Pascal 3.2.2 does not work out the type arguments from the arguments: the `specialize ...<...>` is always needed.

## Types inside a generic class

A generic class can declare types in its sections, such as a list of its own type parameter:

```pascal
type
  generic TShelf<T> = class
  public
    type
      TItems = specialize TList<T>;
  private
    FItems : TItems;
  public
    function Items : TItems;
  end;
```

Code outside names the nested type through a specialization: `specialize TShelf<string>.TItems`, or `TStringShelf.TItems` for `TStringShelf = specialize TShelf<string>`.

## `TList` and other collections

`Generics.Collections` provides these generic collections, all of them classes that must be freed:

| Class | Holds |
| ----- | ----- |
| `TList<T>` | a list that grows, indexed from 0 |
| `TObjectList<T>` | a list of objects, which it frees by default |
| `TStack<T>` | a stack: `Push`, `Pop`, `Peek` |
| `TQueue<T>` | a queue: `Enqueue`, `Dequeue`, `Peek` |
| `THashSet<T>` | a set of values without duplicates: `Add`, `Contains`, `Remove` |
| `TDictionary<TKey, TValue>` | keys and values |

`TList` is the one used most:

```pascal
type
  TIntList = specialize TList<integer>;

numbers := TIntList.Create;
try
  numbers.Add(30);
  numbers.Add(10);
  numbers.Add(20);
  numbers.Count       // => 3
  numbers[0]          // => 30
  numbers.Last        // => 20
  numbers[0] := 5;
  numbers.Sort;       // 5, 10, 20
  numbers.IndexOf(20) // => 2, or -1 if not there
  numbers.Contains(99) // => false
  numbers.Remove(20); // removes the first 20
  numbers.Delete(0);  // removes the item at index 0
  numbers.Insert(0, 1);
finally
  numbers.Free;
end;
```

- Indexes start at `0`, unlike strings and many Pascal arrays; an index outside `0` to `Count - 1` raises `EArgumentOutOfRangeException`.
- `for item in numbers do` loops over the items in order, and `numbers.ToArray` copies them into a dynamic array.
- `Sort` sorts numbers and strings in their natural order; other types need a comparer, which this syllabus does not cover.

The older unit `fgl` has its own generic lists, such as `TFPGList`; new code usually uses `Generics.Collections`.

### Compiler settings

`Generics.Collections` in Free Pascal 3.2.2 gives notes, hints and warnings about its own code when its classes are specialized.
With the track's settings these are compile errors, so a unit that specializes one of them, directly or through a generic class of its own, needs this line after `{$mode ObjFPC}{$H+}`:

```pascal
{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}
```

The [Dictionaries concept][concept-dictionaries] explains each number.

In 3.2.2 these settings can be lost while the compiler loads the units of a `uses` clause, when one of those units also uses `Generics.Collections`.
If a message such as `Call to subroutine ... marked as inline is not inlined` still stops the compile, move the line after the unit's last `uses` clause.
Generic classes and routines of your own, that do not use `Generics.Collections`, need no such line.

## Generics in other languages

- Java and C# generics look much the same, with `List<Integer>` and `List<int>`, but need no keyword, and C# works out a generic method's type arguments from its arguments.
- Java checks a generic once, and erases the types at run time; Free Pascal, like C++ templates, compiles each specialization separately.
- Go has generics since version 1.18, with constraints written as interfaces.

[concept-dictionaries]: https://exercism.org/tracks/free-pascal/concepts/dictionaries
[concept-inheritance]: https://exercism.org/tracks/free-pascal/concepts/inheritance
[concept-interfaces]: https://exercism.org/tracks/free-pascal/concepts/interfaces
[ref-guide-constraints]: https://www.freepascal.org/docs-html/3.2.2/ref/refse55.html
[ref-guide-default]: https://www.freepascal.org/docs-html/3.2.2/ref/refse58.html
[ref-guide-generic-definition]: https://www.freepascal.org/docs-html/3.2.2/ref/refse53.html
[ref-guide-generics]: https://www.freepascal.org/docs-html/3.2.2/ref/refch8.html
[ref-guide-specialize]: https://www.freepascal.org/docs-html/3.2.2/ref/refse54.html
