# About

An [*exception*][ref-guide-exceptions] reports an error that a routine cannot deal with itself.
Raising one stops the routine at once, and then each routine that called it, until a `try ... except` statement that handles the exception is found.
If nothing handles it, the program stops, with a message giving the exception's class and message:

```text
An unhandled exception occurred at $00000000004010D3:
EArgumentException: Operation cannot be empty
```

Exceptions in Free Pascal come from the [`SysUtils`][ref-rtl-sysutils] unit.
Without it, a run-time error such as `div` by zero that is not handled stops the program with a bare number, `Runtime error 200`, and there are no exception classes to tell one error from another.
With `uses SysUtils` anywhere in the program, the same error raises an exception of a class such as `EDivByZero`.

## Exception classes

Each kind of error has its own *exception class*, and exceptions are values of these classes, or *objects*, as in the [Classes concept][concept-classes].
[`Exception`][ref-rtl-exception] is the most general, and every other exception class is descended from it, so that an `EDivByZero` is also an `EIntError`, and an `EIntError` also an `Exception`.

These are the classes most often met:

| Class                          | Parent               | Raised for                                                    |
| ------------------------------ | -------------------- | ------------------------------------------------------------- |
| `EDivByZero`                   | `EIntError`          | `div` or `mod` by zero                                        |
| `ERangeError`                  | `EIntError`          | a value too big for its variable, or an index out of range, with range checks on |
| `EIntOverflow`                 | `EIntError`          | integer overflow, with overflow checks on (`{$Q+}`)           |
| `EZeroDivide`                  | `EMathError`         | `/` by zero                                                   |
| `EConvertError`                | `Exception`          | a failed conversion, such as `StrToInt('12x')`                |
| `EArgumentException`           | `Exception`          | an argument that a routine cannot accept                      |
| `EArgumentOutOfRangeException` | `EArgumentException` | an argument outside the values a routine accepts              |
| `EAccessViolation`             | `EExternal`          | reading or writing memory that is not the program's, such as through a `nil` pointer |
| `ENotImplemented`              | `Exception`          | a routine that has not been written yet                       |

The names of exception classes start with `E` by convention, not by a rule of the language.

## Raising an exception

[`raise`][ref-guide-raise] followed by a new exception object raises it:

```pascal
raise EArgumentException.Create('Operation cannot be empty');
raise EArgumentOutOfRangeException.CreateFmt('Operation ''%s'' does not exist', [operation]);
```

`Create` takes the message; `CreateFmt` takes a format and its arguments, as `Format` does, from the [String Formatting concept][concept-string-formatting].

Raise exceptions for errors, not for results a caller should expect: a search that finds nothing is often better reported by a result such as `-1` or `false`.

### Declaring an exception class

A new exception class needs only one line in a `type` section:

```pascal
type
  EVoteError = class(Exception);
```

`class(Exception)` makes `EVoteError` a kind of `Exception`, with its `Create`, `CreateFmt` and `Message`.
A caller can then handle the errors of one unit, or one kind, separately from all others.
Declare it in the `interface` of a unit if callers should be able to handle it.

## Handling an exception

[`try ... except ... end`][ref-guide-try-except] runs the statements after `try`.
If one of them raises an exception, the rest are skipped, and the handlers after `except` are tried in order:

```pascal
try
  quotient := a div b;
  writeln('The quotient is ', quotient);
except
  on E : EDivByZero do
    writeln('Cannot divide by zero: ', E.Message);
  on E : EConvertError do
    writeln('Not a number: ', E.Message);
end;
```

- `on E : EDivByZero do` handles exceptions of that class and of every class descended from it.
- `E` names the exception object inside the statement after `do`; `E.Message` is its message, and `E.ClassName` the name of its class.
  `E` is only a name: any identifier will do, but `E` is usual.
- `on EDivByZero do`, without a name, handles the exception without using it.
- An optional `else` after the `on` lines handles every exception that none of them matches.
- `except` followed by statements, with no `on` lines at all, handles every exception; this hides errors that should have stopped the program, so use it rarely.

The first `on` line that matches is the only one that runs, so put more particular classes before their parents.
An exception that no handler matches carries on to the caller.

After a handler finishes, the program continues after the `end` of the `try` statement, and the exception object is freed for you.
Never call `E.Free` in a handler.

### Re-raising

`raise` on its own, inside a handler, raises the same exception again, for a caller to handle:

```pascal
except
  on E : EConvertError do
  begin
    writeln('Logging: ', E.Message);
    raise;
  end;
end;
```

This lets a routine note an error, or tidy up, without hiding it.

## `try ... finally`

[`try ... finally ... end`][ref-guide-try-finally] runs the statements after `finally` whether the statements after `try` finished normally or raised an exception:

```pascal
list := TStringList.Create;
try
  list.LoadFromFile(fileName);
  // ...
finally
  list.Free;
end;
```

`TStringList`, from the `Classes` unit, is a class that holds a list of strings, as in the [String Lists concept][concept-string-lists], and `LoadFromFile` reads a file into it, raising `EFOpenError` if the file cannot be opened.
Whatever happens, `list.Free` runs.

`finally` does not handle the exception: once its statements have run, the exception carries on to the caller.
Its usual use is freeing a class instance, as in the [Classes concept][concept-classes], or closing a file, so that nothing leaks when an error happens.

`try` takes either `except` or `finally`, not both, so a routine that needs both nests one `try` inside the other.

## Errors not to handle

Some errors cannot be handled, and others should not be:

- running out of stack, from deep recursion, as in the [Recursion concept][concept-recursion], is a `Segmentation fault`, not an exception, unless stack checks are on, so no `try` statement can handle it;
- an `Assert` that fails raises `EAssertionFailed`, which can be handled, but is meant to stop a program with a bug, not to be caught.

## Exceptions in other languages

Free Pascal's `try ... except` is like `try ... catch` in Java, C# and JavaScript, and `try ... except` in Python; its `on E : EClass do` matches by class, as Java's and C#'s `catch (EClass e)` do.
`raise` is `throw` in Java, C# and JavaScript, and `raise` in Python.
Java, C#, JavaScript and Python put `catch`, or `except`, and `finally` in one statement; Free Pascal needs two nested `try` statements for that.

[concept-classes]: https://exercism.org/tracks/free-pascal/concepts/classes
[concept-recursion]: https://exercism.org/tracks/free-pascal/concepts/recursion
[concept-string-lists]: https://exercism.org/tracks/free-pascal/concepts/string-lists
[concept-string-formatting]: https://exercism.org/tracks/free-pascal/concepts/string-formatting
[ref-guide-exceptions]: https://www.freepascal.org/docs-html/3.2.2/ref/refch17.html
[ref-guide-raise]: https://www.freepascal.org/docs-html/3.2.2/ref/refse118.html
[ref-guide-try-except]: https://www.freepascal.org/docs-html/3.2.2/ref/refse119.html
[ref-guide-try-finally]: https://www.freepascal.org/docs-html/3.2.2/ref/refse120.html
[ref-rtl-exception]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/exception.html
[ref-rtl-sysutils]: https://www.freepascal.org/docs-html/3.2.2/rtl/sysutils/index.html
