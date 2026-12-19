---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism Free Pascal track, given a concept slug. Creates exercises/concept/<slug>/ with the stub unit, exemplar, task-by-task tests, shared build files and all docs, adds the entry to config.json, then verifies it with make. Use when asked to add, write, scaffold or port a concept exercise for a concept, or after add-concept has drafted a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

Once `exercises/concept/lasagna/` (concept `basics`) exists, it is the model for every concept exercise: read it before starting, and copy its structure.
Until then, see `../ballerina_scratch/exercises/concept/lasagna/` for the docs and metadata, and a practice exercise, such as `leap` or `hamming`, for the Pascal files.

## Inputs

Collect these, and ask the user for any that are missing:

- **Concept slug**: a concept in `concepts/` and in `concepts[]` of `config.json`.
- **Exercise slug**: kebab-case, named after the story, not the concept (`lasagna` or `bird-count`, not `basics`).
- **Exercise name**: the display name, such as `Lasagna`.
- **Story**: the short narrative that frames the tasks.
- **Author**: the GitHub username for `.meta/config.json`, `colinleach` unless the user says otherwise.

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it does not, run the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before continuing.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Find a source exercise to adapt with the `find-concept-exercises` skill.
  Prefer an existing story (Julia and R first) over inventing one: it comes with an icon and is familiar from other tracks.
  Exercism's list of stories is at <https://exercism.org/docs/building/tracks/stories>.
- Read **Free Pascal** and **The test harness** in `CLAUDE.md`, and check that every task's result can be tested with `TapAssertTrue`.
  If a result has a type it cannot compare, such as a `Char`, enumeration or record, decide how the test converts it; ask the user before adding an overload to `shared/lib/`, which every exercise shares.
- Treat the concept's files in `concepts/<concept>/` as fixed unless the user asks for changes.
  If the exercise needs something the concept's introduction does not teach, stop and say so.
- Decide which items of the concept's **Teaches** list the tasks will practise, and which are out of scope.
  An exercise need not practise everything in `about.md`.
  If in doubt about an item, ask the user.

## Files to create

In `exercises/concept/<slug>/`, where `<Pascal>` is the slug in PascalCase (`bird-count` becomes `BirdCount`):

- `Makefile`, `test.pas` and `lib/`: copies of `shared/`.
  Make the directory, then run `bin/sync-shared.sh`, which copies them into every exercise; never edit the copies.
- `<Pascal>.pas`: the stub, `unit <Pascal>;`.

  ```pascal
  unit Lasagna;

  {$mode ObjFPC}{$H+}

  interface

  function ExpectedMinutesInOven : integer;
  function PreparationTimeInMinutes(const layers : integer) : integer;

  implementation

  uses SysUtils;

  function ExpectedMinutesInOven : integer;
  begin
    raise ENotImplemented.Create('Please implement your solution.'); result := 0;
  end;

  function PreparationTimeInMinutes(const layers : integer) : integer;
  begin
    raise ENotImplemented.Create('Please implement your solution.'); result := layers;
  end;

  end.
  ```

  Declare in the `interface` every routine the tests call, with its full signature: parameter names from the instructions, types, and return type.
  Declare any type the tests use, such as an enumeration or a record, unless writing it is part of a task.
  Give each body the line above: it raises the exception that the reporter treats as "not yet written", then sets `result` from every parameter, only to keep the compiler quiet, since an unused parameter or a result never set is a compile error with the track's flags.
  Every routine must be there, in `lasagna` too: a missing one is a compile error, which fails every task at once.
  The exception stops the test run at the first routine not yet written, so the student sees the tasks they have done pass, then `Please implement your solution.`
- `.meta/exemplar.pas`: the exemplar, the same unit with the routines written, at the path `config.json` gives for `exemplar`.
  It should be idiomatic, compile cleanly, and use only the concept and its prerequisites.
- `TestCases.pas`: the tests, written by hand, in task order.

  ```pascal
  unit TestCases;

  {$mode ObjFPC}{$H+}

  interface

  uses FPCUnit, TestRegistry, FPCUnitTestUtils;

  type
    LasagnaTest = class(TTestCase)
    published
      // Task 1: Define the expected oven time in minutes
      procedure expected_minutes_in_oven_is_40;
      // Task 2: Calculate the preparation time in minutes
      procedure preparation_time_for_one_layer;
      ...
    end;

  implementation

  uses Lasagna;

  // Task 1: Define the expected oven time in minutes

  procedure LasagnaTest.expected_minutes_in_oven_is_40;
  begin
    TapAssertTrue(Self, 'expected minutes in oven is 40', 40, Lasagna.ExpectedMinutesInOven);
  end;

  // Task 2: Calculate the preparation time in minutes

  procedure LasagnaTest.preparation_time_for_one_layer;
  begin
    TapAssertTrue(Self, 'preparation time for one layer', 2, Lasagna.PreparationTimeInMinutes(1));
  end;

  ...

  initialization
  RegisterTest(LasagnaTest);

  end.
  ```

  The expected value comes first in `TapAssertTrue`, after the description, then the actual one.
  Tests run in the order they are declared, so declare them task by task, and the tasks in the order of the instructions.
  Give each test a procedure name in snake_case and a description that says the same in words, without the task number, under about 60 characters: the website names a failing test by its description, and a passing one by its procedure.
  The website also shows each test's code, the lines from `procedure <Class>.<name>;` to the first line that is exactly `end;`, so start and end every test procedure in column 1, and keep its body short and readable: one `TapAssertTrue` per test where possible, with the arguments written out.
  Aim for 3 or more tests per task, including edge cases from the instructions.
  For a table of cases, write one test per case, or a helper procedure in the `implementation` that each test calls with its arguments.
  Where a task raises an exception, test it with a helper that catches it and compares its message, as `practice/hamming` does.
  A real (`double`) result needs the overload with a tolerance, as in `TapAssertTrue(Self, 'description', 2.5, actual, 0.001)`.
  Names in `TestCases.pas` cannot clash with the student's, since each is a separate unit, but call the student's routines by qualified name, `Lasagna.ExpectedMinutesInOven`, so that the tests read clearly.
- `.docs/introduction.md.tpl`: exactly these lines, which pull in the concept's `introduction.md`:

  ```markdown
  # Introduction

  %{concept:<concept>}
  ```

  If the concept's `introduction.md` is still a stub, write it first.
  Then generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit the generated file by hand.
  Whenever the concept's `introduction.md` changes, run the same command again.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the routine, gives its parameters and return type, and shows an example as a `pascal` code block with `// =>` before the result.
- `.docs/hints.md`: a `## General` section, then a section per task with the same `## N. Title` headings as the instructions.
  Hints point towards the right idea or library routine and link to documentation.
  Where a hint mentions another concept, as in "as in the Numbers concept", link it with a `concept-` label (see **Links between concepts** in `CLAUDE.md`).
  They never give a line, or part of a line, that can be copied into the solution.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
  Each learning objective must be taught (in the introduction, instructions or hints) and, where practical, practised (in a task and its tests).
  Reword or drop an objective that is neither.
- `.meta/config.json`: `authors`, `contributors`, `files` (solution `<Pascal>.pas`; test `TestCases.pas`; exemplar `.meta/exemplar.pas`), `blurb`, and `forked_from` (for example `["julia/lasagna"]`) if adapted from another track.

Use 2-space indentation and lowercase reserved words in the stub, the exemplar and the tests; there is no formatter to check it.

Then add an entry to `exercises.concept[]` in `config.json` (add the `concept` list if there is not one yet), in syllabus order:

```json
{
  "slug": "<slug>",
  "name": "<Title Case Name>",
  "uuid": "<from bin/configlet uuid>",
  "concepts": ["<concept>"],
  "prerequisites": ["<concept>", ...],
  "status": "wip"
}
```

## Verify

Run each of these from the repository root unless noted, and fix anything that fails.
Report which checks ran and their results; if one could not run, say so, and never report it as passed.

1. For each learning objective in `.meta/design.md`, name the files that teach it and the task that practises it.
   Check that no task needs anything listed under Out of scope.

2. The exemplar passes.
   Run it in a copy in the scratchpad, never in the exercise directory:

   ```sh
   slug=<slug>; dir=exercises/concept/$slug; tmp=<new directory in the scratchpad>
   pascal=$(jq -r '.files.solution[0]' "$dir/.meta/config.json")
   cp -r "$dir"/. "$tmp"
   cp "$dir/.meta/exemplar.pas" "$tmp/$pascal"
   (cd "$tmp" && make -B test=all)
   ```

   The output should be `TAP version 14`, `1..N`, then `ok 1` to `ok N`, with no `not ok`.
   A compile error shows as lines such as `Lasagna.pas(12,3) Error: ...` or `Note: ...`, then `Fatal: ...`: fix it, since every note, hint and warning is an error with the track's flags.

3. The stub compiles, and fails cleanly.
   Copy `$dir/$pascal` over `$tmp/$pascal`, and run `make -B test=all` again: there should be no compile error, and the only result should be `not ok 0 - Please implement your solution.`
   A test that passes before it, or a different exception, means the stub gives something away or the tests call something unexpected.

4. The exercise is accretive: for each task K, a solution with tasks 1..K done and the rest still stubs passes every test of tasks 1..K.
   Write each partial solution to `$tmp/$pascal`, never over the stub, delete `$tmp/build`, and run `make -B test=all`: every test of tasks 1..K should be `ok`, followed only by `not ok 0 - Please implement your solution.` (nothing, for the last task).
   A test of an early task that calls a later task's routine fails this check: reorder the tasks or the tests.
   Delete `build/` before each run: `make -B` rebuilds, but the compiler can reuse a unit compiled in the same second from an earlier file, and report results for the wrong solution.

5. Each example in the instructions gives the result shown, with the exemplar.
   In `$tmp`, with the exemplar as `$pascal`, write a program that `uses` the unit and prints each example's result with `writeln`, and compile it with `fpc -l- -v0 -Sa -Cr -Sehnw <program>.pas`.

6. The stub, the exemplar and the tests use 2-space indentation and lowercase reserved words, and every test procedure starts and ends in column 1.

7. `bin/configlet fmt -e <slug> -u -y` formats the exercise's `.meta/config.json`; then `bin/configlet lint` passes, and `bin/configlet generate` reports nothing outdated.

8. `git status` and `git diff` show changes only in `exercises/concept/<slug>/`, the exercise's entry in `config.json`, and the roadmap.
   `build/` should not appear: it is gitignored, and should not be in the exercise directory at all.
   Nothing under `concepts/` should have changed unless the user asked for it.

To try the real test runner where Docker is available, run `bin/verify-exercises-in-docker <slug>`: it copies the exercise to a temporary directory, puts the exemplar in place there, and runs `exercism/free-pascal-test-runner` on the copy.
Its `results.json` names each test, but does not group them by task.

## Finish

Update the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: mark it ✅, and correct its **Teaches** list or **Concept Exercise** line if the exercise turned out different from the plan.

Summarize the exercise for the user: the tasks, the prerequisites, the source it was adapted from, anything that did not fit Free Pascal, and the checks that ran.
Leave the changes uncommitted for the user to review, and offer a review with the `review-concept-exercise` skill.

Mention these follow-ups, but do them only if asked:

- If the story is new rather than forked from another track, the exercise needs an icon: the `request-exercise-icon` skill opens an issue in the `exercism/website-icons` repository.
- When the exercise is ready for students, change its `status` from `wip` to `beta`.
  When the first concept exercise reaches `beta`, also set `status.concept_exercises` to `true` at the top of `config.json`.
