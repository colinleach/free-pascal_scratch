# Learning

The Pascal programming language has a long history, and much of the online documentation is geared towards beginners.
Most of these tutorials deal with console programs, where you print information to the screen or read user input.
For example, one of the most common beginner tutorials is a program that prints 'Hello World' on the screen:

```pascal
program HelloWorld;
begin
  writeln('Hello World!');
end.
```

When it is run from a console or terminal, this program prints 'Hello World' on the screen.

On Exercism, automated tests check your solutions, so each solution is a **unit** instead of a **program**.
The main difference is that you return a value from a function, instead of printing something to the terminal:

```pascal
writeln('Hello World!');
```

became

```pascal
result := 'Hello World!';
```

The `write` and `writeln` commands are still useful for displaying information while you work on a solution.

## Where to start

This track is an ordered set of concepts, each with a concept exercise.
Start with the Basics concept and its exercise, Lasagna, which shows how a unit, a function and the tests fit together, then follow the exercises that unlock.
Every solution starts with `{$mode ObjFPC}{$H+}`, which selects the dialect of Pascal that the track uses; leave it as it is.
