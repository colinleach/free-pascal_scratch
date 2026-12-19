# Free Pascal track scratch fork

A private hard fork of [exercism/free-pascal][upstream], the Exercism track for [Free Pascal][fpc], used to develop a concept syllabus.
Upstream has 102 practice exercises, but no concepts or concept exercises.

Work goes directly on `main`.
There are no pull requests and no CI here.

## Layout

- `exercises/practice/`: the practice exercises, as upstream.
- `concepts/` and `exercises/concept/`: the concept syllabus, as it is written.
- `shared/`: the `Makefile`, `test.pas` and `lib/` that every exercise has a copy of; `bin/sync-shared.sh` copies them.
- `docs/learning-path-development/`: the syllabus plan, `LEARNING_PATH_ROADMAP.md`, the concept tree generated from it, and `STATUS.md`.
- `.claude/skills/`: Claude Code skills for designing the syllabus, and for writing and reviewing concepts and concept exercises.
- `CLAUDE.md`: how the track and its tooling work, and the house style for docs.

## Setup

Install Free Pascal 3.2.2 and `make`, by following the [installation guide][install].
The test runner uses `fpc` 3.2.2.

## Verifying exercises

Check that every practice exercise's stub stops as expected, and that its example solution passes, or only those of one exercise:

```shell
bin/verify-exercises
bin/verify-exercises leap
```

To run the tests in a copy of an exercise, run `make test=all` in it; `make` alone runs only the first test.

Run Exercism's linter on the track:

```shell
bin/fetch-configlet
bin/configlet lint
```

After changing the prerequisites of concept exercises, also run `bin/check-prerequisites`.

## Tests

Tests use FPCUnit, with assertions from `lib/FPCUnitTestUtils.pas` and a TAP reporter:

```pascal
procedure LeapTest.year_divisible_by_400_is_leap_year;
begin
  TapAssertTrue(Self, 'year divisible by 400 is leap year', true, Leap.LeapYear(2000));
end;
```

`TapAssertTrue` takes a description, then the expected value, then the actual one.

[upstream]: https://github.com/exercism/free-pascal
[fpc]: https://www.freepascal.org/
[install]: https://wiki.freepascal.org/Installing_the_Free_Pascal_Compiler
