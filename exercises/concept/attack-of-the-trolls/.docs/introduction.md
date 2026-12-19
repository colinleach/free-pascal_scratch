# Introduction

## Sets

A *set* holds any number of values of an ordinal type, such as an enumeration from the [Enums concept][concept-enums], with no repeats and in no order:

```pascal
type
  TPermission = (pmRead, pmWrite, pmDelete);
  TPermissions = set of TPermission;

var
  permissions : TPermissions;
```

Each value of `TPermission` is either in a `TPermissions` set or not in it.

### Building sets

A *set constructor* lists the values in square brackets, with `..` for a range:

```pascal
permissions := [pmRead, pmWrite];
permissions := [pmRead..pmDelete]; // all three
permissions := [];                 // the empty set
```

A set holds each value at most once.
Writing the same value twice in a set constructor, as in `[pmRead, pmRead]`, is a compile error.

### Checking for a value

The `in` operator checks whether a value is in a set:

```pascal
permissions := [pmRead, pmWrite];
pmRead in permissions   // => true
pmDelete in permissions // => false
```

`in` works with a set constructor too, which makes a short test for one of several values:

```pascal
permission in [pmWrite, pmDelete] // permission is a TPermission: true if it is pmWrite or pmDelete
```

To check that a value is *not* in a set, put the whole `in` expression in parentheses: `not (pmRead in permissions)`.
`not` is applied before `in`, so without them it applies to `pmRead` alone, which is a compile error.

### Set operators

Three operators combine two sets into a new one:

| Operator | Name         | Result                                         | Example                                                  |
| -------- | ------------ | ---------------------------------------------- | -------------------------------------------------------- |
| `+`      | union        | the values in either set                       | `[pmRead] + [pmWrite]` is `[pmRead, pmWrite]`            |
| `-`      | difference   | the values in the first set but not the second | `[pmRead, pmWrite] - [pmRead]` is `[pmWrite]`            |
| `*`      | intersection | the values in both sets                        | `[pmRead, pmWrite] * [pmWrite, pmDelete]` is `[pmWrite]` |

Adding a value that is already in a set, or taking away one that is not, changes nothing.

`Include` and `Exclude` add one value to a set variable, or take one away, changing the variable:

```pascal
permissions := [pmRead];
Include(permissions, pmDelete); // permissions is now [pmRead, pmDelete]
Exclude(permissions, pmRead);   // permissions is now [pmDelete]
```

The first argument must be a variable, such as `result`; it cannot be a `const` parameter.

### Comparing sets

`=` and `<>` compare two sets: they are equal if they hold the same values.

```pascal
[pmRead, pmWrite] = [pmWrite, pmRead] // => true
permissions = []                      // true if permissions is empty
```

`writeln` cannot write a set: it is a compile error.

[concept-enums]: https://exercism.org/tracks/free-pascal/concepts/enums
