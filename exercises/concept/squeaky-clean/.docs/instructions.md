# Instructions

In this exercise you will write some utility functions to help a developer clean up identifier names.

In the first four tasks, you will build up the `Transform` function, which converts a single character.
Then you will use it in the `Clean` function, which converts a whole identifier, and write `IsClean`, which checks one.

All the strings in this exercise use only ASCII characters.

`Transform` takes one parameter, `c`, a `Char`, and returns a `string`: one character, two, or none at all.
Characters that none of its rules apply to come back unchanged.

## 1. Replace hyphens with underscores

Complete the `Transform` function, so that it replaces a hyphen with an underscore, and returns any other character unchanged:

```pascal
Transform('-')
// => '_'

Transform('a')
// => 'a'
```

## 2. Remove white space

Change `Transform` so that it removes a space or a tab, `#9`, by returning the empty string, `''`:

```pascal
Transform(' ')
// => ''
```

## 3. Convert camelCase to kebab-case

Change `Transform` so that it replaces a capital letter, `A` to `Z`, with a hyphen, followed by the same letter in lowercase:

```pascal
Transform('D')
// => '-d'
```

The code of a lowercase letter is 32 more than the code of the same capital letter.

## 4. Omit digits

Change `Transform` so that it removes a digit, `0` to `9`:

```pascal
Transform('7')
// => ''
```

## 5. Clean an identifier

Complete the `Clean` function, which takes one parameter, `identifier`, a `string`.
It applies `Transform` to every character of `identifier`, and returns the results joined together, as a `string`.
An empty identifier gives an empty string.

```pascal
Clean('  a2b Cd-x!  ')
// => 'ab-cd_x!'
```

## 6. Check whether an identifier is clean

Complete the `IsClean` function, which takes one parameter, `identifier`, a `string`.
It returns `true` if every character of `identifier` is a lowercase letter, `a` to `z`, an underscore or a hyphen, and `false` otherwise.
An empty identifier is clean.

```pascal
IsClean('my_id')
// => true

IsClean('myId')
// => false
```
