# About

A [*set*][ref-guide-set-types] holds any number of values of an ordinal type, with no repeats and in no order:

```pascal
type
  TPermission = (pmRead, pmWrite, pmDelete);
  TPermissions = set of TPermission;

var
  permissions : TPermissions;
```

Each value of `TPermission` is either in a `TPermissions` set or not in it, so a set of three values can be in only eight states, from the empty set to all three.

Sets suit flags and options: the permissions of a user, the days a shop is open, or the characters allowed in a name.
Where C and C# code would set and test bits in an integer, Pascal code uses a set, and the compiler checks every value's type.

## The base type

The type after `set of` is the set's *base type*.
It must be an ordinal type, from the [Enums concept][concept-enums], with at most 256 values, all of whose positions are between 0 and 255:

| Declaration          | Allowed?                   |
| -------------------- | -------------------------- |
| `set of TPermission` | yes: an enumeration        |
| `set of Char`        | yes: the 256 characters    |
| `set of Byte`        | yes: the integers 0 to 255 |
| `set of 1..12`       | yes: a subrange            |
| `set of 'a'..'z'`    | yes: a subrange of `Char`  |
| `set of integer`     | no: too many values        |
| `set of 0..256`      | no: 256 is too big         |

A base type that is not allowed is the compile error `illegal type declaration of set elements`.
So there is no set of strings, or of large integers: those need a dynamic array, from the [Dynamic Arrays concept][concept-dynamic-arrays], or a dictionary, from the [Dictionaries concept][concept-dictionaries].

The compiler stores a set as one bit for each value of its base type, rounded up to at least 4 bytes, so sets are small and fast: a `set of TPermission` takes 4 bytes, and a `set of Char` 32.

## Building sets

A *set constructor* lists the values in square brackets, with `..` for a range:

```pascal
permissions := [pmRead, pmWrite];
permissions := [pmRead..pmDelete]; // all three
permissions := [];                 // the empty set
```

The values can be variables and expressions, not only constants.

A set holds each value at most once.
Writing the same constant twice in a constructor, as in `[pmRead, pmRead]` or `[pmRead..pmDelete, pmRead]`, is the compile error `range check error in set constructor or duplicate set element`.
Repeated values that come from variables do no harm: `[p, p]` is the set `[p]`.

A set constructor does not check that its values fit the base type, even with the track's range checks.
With `digits : set of 0..9`, `digits := [n]` raises no error when `n` is `10`, and leaves `digits` holding a value its type does not allow.
`Include`, below, does check.

### Set constants

A constant can be a set, with or without a type:

```pascal
const
  Vowels = ['a', 'e', 'i', 'o', 'u'];
  AllPermissions : TPermissions = [pmRead..pmDelete];
```

## Checking for a value

The `in` operator checks whether a value is in a set:

```pascal
permissions := [pmRead, pmWrite];
pmRead in permissions   // => true
pmDelete in permissions // => false
```

With a constructor, `in` makes a short test for one of several values, in place of a chain of `or`, from the [Booleans concept][concept-booleans]:

```pascal
c in ['a'..'z', 'A'..'Z'] // c is a Char: true if it is a letter
day in [dSat, dSun]       // day is a TDay, an enumeration of the days: true at the weekend
```

A character, from the [Chars concept][concept-chars], is an ordinal value, so `set of Char` and `in` are a common way to classify characters.

To check that a value is *not* in a set, put the whole `in` expression in parentheses: `not (pmRead in permissions)`.
`not` binds more tightly than `in`, so `not pmRead in permissions` applies `not` to `pmRead` alone, which is the compile error `Operator is not overloaded`.

## Set operators

The [set operators][ref-guide-set-operators] combine two sets of the same type into a new set:

| Operator | Name                 | Result                                         | Example                                                            |
| -------- | -------------------- | ---------------------------------------------- | ------------------------------------------------------------------ |
| `+`      | union                | the values in either set                       | `[pmRead] + [pmWrite]` is `[pmRead, pmWrite]`                      |
| `-`      | difference           | the values in the first set but not the second | `[pmRead, pmWrite] - [pmRead]` is `[pmWrite]`                      |
| `*`      | intersection         | the values in both sets                        | `[pmRead, pmWrite] * [pmWrite, pmDelete]` is `[pmWrite]`           |
| `><`     | symmetric difference | the values in one set but not both             | `[pmRead, pmWrite] >< [pmWrite, pmDelete]` is `[pmRead, pmDelete]` |

Adding a value that is already in a set, or taking away one that is not, changes nothing, and is not an error.

### `Include` and `Exclude`

[`Include`][ref-rtl-include] and [`Exclude`][ref-rtl-exclude] add one value to a set variable, or take one away, changing the variable:

```pascal
permissions := [pmRead];
Include(permissions, pmDelete); // permissions is now [pmRead, pmDelete]
Exclude(permissions, pmRead);   // permissions is now [pmDelete]
```

They do the same as `permissions := permissions + [pmDelete]` and `permissions := permissions - [pmRead]`.
Their first argument must be a variable, such as a function's `result`; it cannot be a `const` parameter.

## Comparing sets

The [relational operators][ref-guide-relational-operators] compare sets:

| Expression | True when                                                     |
| ---------- | ------------------------------------------------------------- |
| `a = b`    | `a` and `b` hold the same values                              |
| `a <> b`   | they do not                                                   |
| `a <= b`   | every value in `a` is also in `b`: `a` is a *subset* of `b`   |
| `a >= b`   | every value in `b` is also in `a`: `a` is a *superset* of `b` |

```pascal
[pmRead, pmWrite] = [pmWrite, pmRead] // => true, since order does not matter
[pmRead] <= [pmRead, pmWrite]         // => true
[] <= permissions                     // => true for any set
permissions = []                      // true if permissions is empty
```

`<` and `>` do not work on sets: they are the compile error `Operation not implemented for sets`.
For a strict subset, write `(a <= b) and (a <> b)`.
Two sets have no value in common when `a * b = []`.

## Looping over a set

A `for ... in` loop, as in the [Arrays concept][concept-arrays], visits each value in a set, in order of position:

```pascal
count := 0;
for permission in permissions do
  count := count + 1;
```

Free Pascal 3.2.2 has no routine that counts the values in a set, so a loop like this one is the way to do it.

## Sets and strings

`writeln` and `WriteStr` cannot write a set: they are the compile error `Can't read or write variables of this type`.
To show a set, loop over its values and write each one, as the [Enums concept][concept-enums] shows for a single value.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
[concept-booleans]: https://exercism.org/tracks/free-pascal/concepts/booleans
[concept-chars]: https://exercism.org/tracks/free-pascal/concepts/chars
[concept-dictionaries]: https://exercism.org/tracks/free-pascal/concepts/dictionaries
[concept-dynamic-arrays]: https://exercism.org/tracks/free-pascal/concepts/dynamic-arrays
[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
[ref-guide-relational-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu50.html
[ref-guide-set-operators]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu49.html
[ref-guide-set-types]: https://www.freepascal.org/docs-html/3.2.2/ref/refsu16.html
[ref-rtl-exclude]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/exclude.html
[ref-rtl-include]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/include.html
