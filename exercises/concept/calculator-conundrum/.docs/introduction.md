# Introduction

## Exceptions

An *exception* reports an error that a routine cannot deal with itself.
Raising one stops the routine at once, and the routines that called it, until code that *handles* the exception is found.
If nothing handles it, the program stops with a message:

```text
An unhandled exception occurred at $00000000004010D3:
EArgumentException: Operation cannot be empty
```

Exceptions in Free Pascal come from the `SysUtils` unit, which needs a `uses SysUtils;` line.

### Exception classes

Each kind of error has its own *exception class*.
An exception is a value of its class, but raising and handling exceptions needs only what this concept shows.

`Exception` is the most general exception class, and the others are kinds of it.
These are some that `SysUtils` declares:

| Class                          | Raised for                                                   |
| ------------------------------ | ------------------------------------------------------------ |
| `EDivByZero`                   | `div` or `mod` by zero                                       |
| `ERangeError`                  | a value too big for its variable, or an array index out of range |
| `EConvertError`                | a failed conversion, such as `StrToInt('12x')`               |
| `EArgumentException`           | an argument that a routine cannot accept                     |
| `EArgumentOutOfRangeException` | an argument outside the values a routine accepts, a kind of `EArgumentException` |

By convention, the names of exception classes start with `E`.

### Raising an exception

`raise` followed by a new exception raises it.
`Create` makes the exception, with a message:

```pascal
if operation = '' then
  raise EArgumentException.Create('Operation cannot be empty');
```

`CreateFmt` builds the message with `Format`, as in the [String Formatting concept][concept-string-formatting]:

```pascal
raise EArgumentOutOfRangeException.CreateFmt('Operation ''%s'' does not exist', [operation]);
// message: Operation '-' does not exist
```

### Handling an exception

`try ... except ... end` runs the statements after `try`.
If one of them raises an exception, the rest are skipped, and the statements after `except` run instead:

```pascal
try
  quotient := a div b;
  writeln('The quotient is ', quotient);
except
  on E : EDivByZero do
    writeln('Cannot divide by zero: ', E.Message);
end;
```

`on E : EDivByZero do` handles only exceptions of that class, or of kinds of it, and names the exception `E` inside the statement after `do`.
`E.Message` is its message, and `E.ClassName` the name of its class, such as `'EDivByZero'`.
Leave out `E :`, as in `on EDivByZero do`, when the handler does not need the exception itself.

There can be several `on` lines, and the first that matches handles the exception.
Put the more particular classes first, since `on E : Exception do` matches every exception:

```pascal
except
  on E : EArgumentOutOfRangeException do
    writeln('Unknown operation');
  on E : EArgumentException do
    writeln('Bad argument');
end;
```

An exception that no `on` line matches carries on to the code that called this one, as if there were no `try` at all.
After a handler has run, the program goes on after the `end` of the `try`, and the exception is freed for you.

[concept-string-formatting]: https://exercism.org/tracks/free-pascal/concepts/string-formatting
