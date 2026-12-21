# Tests

The `make` utility runs the tests on your own computer.
By default, it runs only the first test, so you can work on one task at a time.
The Exercism website always runs all the tests.

To run the first test, type:

```sh
make
```

To run the second test, type:

```sh
make test=2
```

To run all the tests, type:

```sh
make test=all
```

A routine that you have not yet written stops the whole run with the message `Please implement your solution.`, so the tests of later routines are not reported until you replace it.
