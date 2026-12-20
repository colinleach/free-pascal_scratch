# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
Like the roadmap, it is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-19.

## Where things stand

- The fork has its `CLAUDE.md`, skills and `bin/check-prerequisites`, adapted from the Ballerina fork.
- The roadmap, `LEARNING_PATH_ROADMAP.md`, was written on 2026-12-19: 35 concepts, 33 with an exercise, and `interfaces` and `string-lists` docs only.
- `basics` (`lasagna`), `booleans` (`annalyns-infiltration`), `numbers` (`currency-exchange`), `conditionals` (`cars-assemble`), `strings` (`log-levels`), `loops` (`interest-is-interesting`), `case-statements` (`blackjack`), `chars` (`squeaky-clean`), `arrays` (`bird-watcher`), `dynamic-arrays` (`elyses-enchantments`), `procedures` (`lasagna-master`), `default-parameters` (`lillys-lasagna-leftovers`), `enums` (`logs-logs-logs`), `sets` (`attack-of-the-trolls`), `records` (`need-for-speed`), `overloading` (`wizards-and-warriors-2`), `operator-overloading` (`hyperia-forex`), `string-formatting` (`party-robot`), `multi-dimensional-arrays` (`exercism-matrix`), `procedural-types` (`cheese-club`), `integer-types` (`hyperinflation-hits-hyperia`), `bitwise-operations` (`secrets`) and `recursion` (`pipers-pie`) are written, with `"status": "wip"`; the rest of the roadmap is still to do.

## Decisions

- **Concept exercise files**: the stub is `<Pascal>.pas`, the tests `TestCases.pas`, and the exemplar `.meta/exemplar.pas`, as `files` in `config.json` says.
  `files.exemplar` said `.meta/examplar.pas` upstream; it was corrected on 2026-12-19, before any concept exercise used it.
- **Shared files**: concept exercises get their own copies of `shared/` (`Makefile`, `test.pas`, `lib/`), as practice exercises do; `bin/sync-shared.sh` was changed on 2026-12-19 to copy them into `exercises/concept/` too.
- **Stubs**: concept stubs follow the practice stubs, raising `ENotImplemented.Create('Please implement your solution.')` in each routine.
  The reporter stops the whole run at the first such exception, so a student sees the tests of the tasks they have done, then that message.
  The alternative, a different message, would report every unwritten task as an error instead; revisit this if the first exercises show a need.
- **Record types in stubs (`records`, 2026-12-19)**: the user chose that the `need-for-speed` stub declares `TCar` and `TTrack` with their fields, since the tests read the fields and the stub must compile.
  The Ballerina fork's way round this, converting at run time, has no Pascal equivalent.
  Later exercises with record or class types still decide this one by one, as the roadmap's open question says.
- **`Int64` results in tests (`recursion`, 2026-12-20)**: `TapAssertTrue` has no `Int64` overload, and an `Int64` argument is ambiguous between its `integer` and `UInt64` overloads, so it does not compile.
  For now, a test of an `Int64` result compares strings: the expected value as a string literal, and the actual one through `IntToStr`, as `pipers-pie` does for its factorials.
  The user chose to leave `shared/lib/` unchanged for now, and to record an `Int64` overload as a decision for the future (see **Deferred work**).
- **Contractions in exercise output (`overloading`, 2026-12-19)**: strings that a task returns avoid contractions too, since the instructions and tests show them; `wizards-and-warriors-2` says "You are" and "You have" where the C# exercise says "You're" and "You've".

## The test runner

Read from `exercism/free-pascal-test-runner` on GitHub on 2026-12-19 (`Dockerfile`, `bin/run.sh` and `bin/results-generator.sh`), and run in Docker the same day on `lasagna`, on copies, never on the repository:

- The image is Alpine with `fpc` 3.2.2 from edge/testing; it precompiles `lib/` when the solution's copies match its own.
- It runs `make test=all`, parses the TAP output with `tap-parser`, and writes `results.json` version 3, with a result per test and each test's code, but no `task_id`.
- A failing assertion is named by its description and reported as `GOT:` and `EXPECT:` lines; a passing test, or one that raised an exception, is named by its procedure.
- `Please implement your solution.` becomes a single error, with that message.
- A compile error is reported as an `error`, with the compiler's output as its message.
- A test's output is shown, cut to about 450 bytes if it is over 500.
- `bin/verify-exercises-in-docker lasagna` passes with the exemplar.
  With the stub, `results.json` holds two tests: task 1's, named `expected bake time is 60 minutes`, failing with `GOT:-1` and `EXPECT:60` and its code, then the `Please implement your solution.` error, with no code.
- Its `fpc` 3.2.2, like the local one, wrongly gives `Hint: Value parameter "a" is assigned but never used` for a `const` or value open array that a routine only indexes, never passing it to `Length`, `Low`, `High` or `for ... in`; with `-Sehnw` that is a compile error (checked in the image on 2026-12-19).
  The `arrays` concept and `bird-watcher` explain it to students.

## Deferred work

- **Task ids**: the runner would need to give each test a `task_id`, for example from a `// Task N` comment in `TestCases.pas`, before the website can show tests under their tasks.
- **An `Int64` overload of `TapAssertTrue`**: adding one to `shared/lib/FPCUnitTestUtils.pas`, beside the `integer` and `UInt64` ones, would let tests compare `Int64` results directly, with failure messages that show numbers.
  It changes a file that every exercise shares, so check that no existing test then becomes ambiguous (for example, an integer literal passed as the expected value beside an `integer` result), run `bin/sync-shared.sh`, and rerun every exercise's tests.
  Decide before the next exercise with an `Int64` result; if it is added, consider changing `pipers-pie`'s tests of tasks 1 and 2 to use it.
- **Verifying concept exercises**: `bin/verify-exercises` covers only practice exercises; concept exercises are checked by hand, as the `add-concept-exercise` skill says, or with `bin/verify-exercises-in-docker`.
