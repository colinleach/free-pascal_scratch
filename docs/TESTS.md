# Tests

Most tests check that, by assigning to [result][result] or by passing a value to [exit][exit], you return the expected value.

Some tests check that you [raise][raise] the expected exception.

## Running the tests

The `make` utility is needed to run the tests on your own computer.

From within the exercise directory, type in a console or terminal:

```sh
make
```

If you have not yet changed the exercise's solution file, you will see a message like this:

```text
not ok 0 - Please implement your solution.
```

Remove the line that raises `ENotImplemented`, and write your solution.

By default, `make` runs only the first test:

```text
TAP version 14
1..11
ok 1 - ...
```

To run all the tests, type:

```sh
make test=all
```

To run one test, give its number:

```sh
make test=2
```

## On the Exercism website

The website always runs all the tests, whatever `make` does on your computer.
A routine that you have not yet written stops the whole run with the message `Please implement your solution.`, so the tests of later routines are not reported until you replace it.
A test that fails is shown with its description, what your code returned (`GOT`) and what the test expected (`EXPECT`).

Once all the tests pass, you are finished with the exercise and can submit the solution.

[result]: https://www.freepascal.org/docs-html/3.2.2/ref/refse94.html
[exit]: https://www.freepascal.org/docs-html/3.2.2/rtl/system/exit.html
[raise]: https://www.freepascal.org/docs-html/3.2.2/ref/refse118.html
