# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism Free Pascal track, used for experimentation, mainly to develop a concept syllabus: the track has 102 practice exercises, and upstream has no concepts or concept exercises.
Work goes directly on `main`; there is no PR workflow here, and no `.github/` (so no CI runs on push).
The user reviews and commits: leave changes uncommitted unless asked, and push only when asked.

Related directories:

| Path | What it is |
| ---- | ---------- |
| `../ballerina_scratch/` | the same kind of fork for Ballerina, with a finished syllabus; the skills here are adapted from it |
| `../fortran_scratch/` | the same kind of fork for Fortran, the language closest to Pascal among the forks |
| `../scheme_scratch/` | the same kind of fork for Scheme, with a finished syllabus |
| `../../exclones/` | read-only clones of every Exercism track, with indexes of their concept exercises; `free-pascal/` is upstream |

The test runner is `exercism/free-pascal-test-runner` on GitHub; there is no local clone.
Edit only this repository unless asked to work on another.

## Commands

```sh
# Verify that the example solutions pass, and that the stubs fail as expected (practice exercises
# only). For a concept exercise, see the add-concept-exercise skill.
bin/verify-exercises [<slug>]

# Run one exercise's tests, from inside a copy of the exercise (see "Running tests" below)
make              # the first test only
make test=3       # the third test only
make test=all     # every test, as the test runner does

# Copy shared/ (Makefile, test.pas, lib/) into every exercise directory
bin/sync-shared.sh

# Scaffold a new practice exercise, then follow its printed instructions
bin/add-practice-exercise <slug>

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet sync
bin/configlet uuid
bin/configlet fmt -e <slug>
bin/configlet generate

# After changing prerequisites: check config.json against the roadmap, the concept- link rules,
# and (heuristically, once it has patterns) that each exemplar uses only concepts up its chain
bin/check-prerequisites [--strict] [--quiet]

# Regenerate the Mermaid concept tree from the syllabus roadmap, once there is one (the `flowchart` skill)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]
```

### Running tests

The `Makefile` compiles `test.pas`, the tests in `TestCases.pas` and the solution into `build/`, and runs them.
Run it in a copy of the exercise in the scratchpad, not in the repository: to test a reference solution, it has to be copied over the stub, and a stray `build/` is easy to leave behind (it is gitignored).

`bin/verify-exercises` is safe: it works on copies in `build/` at the repository root.
It covers only `exercises/practice/`, and expects each stub to stop with exactly `not ok 0 - Please implement your solution.`

`bin/verify-exercises-in-docker` is also safe: it copies each exercise to a temporary directory before copying the example over the stub.
It pulls `exercism/free-pascal-test-runner`, and checks `exercises/concept/` too.

## Free Pascal

The test runner's Docker image installs `fpc` 3.2.2 from Alpine's edge/testing repository; the local `fpc` is also 3.2.2.
Solutions, tests and examples may use only the units that come with the compiler: the RTL (`System`, `SysUtils`, `Math`, `StrUtils`, ...), the FCL (`Classes`, `Generics.Collections`, `fpjson`, `RegExpr`, ...) and FPCUnit.
Nothing can be downloaded.

Every unit starts with `{$mode ObjFPC}{$H+}`: Object Pascal mode, in which `integer` is 32 bits, and long (`AnsiString`) strings.

The Makefile compiles with `fpc -l- -v0 -g -gl -Sa -Cr -Sehnw`, and these flags shape every exercise:

- `-Sehnw` turns **hints, notes and warnings into errors**.
  An unused variable, unused parameter, constant in an `implementation` section that is not used, unit in `uses` that is not used, or a function whose result is never set, stops the compile, and so fails every test.
  The exemplar, the stub and the tests must all compile with none of them.
- `-Cr` turns on range checks: an array index out of bounds, or a value too big for its variable (such as `2147483647 + 1` stored in an `integer`), raises `ERangeError`.
  Arithmetic in `Int64` is not checked: `High(Int64) + 1` wraps round to `Low(Int64)`.
- `-Sa` turns on `Assert`.

Write idiomatic Free Pascal with 2-space indentation (the online editor's setting), lowercase reserved words (`begin`, `end`, `function`), and PascalCase for identifiers, with `T` before a type's name and `E` before an exception class's name.
Pass parameters that a routine does not change as `const`, and return a function's value by assigning to `result`.
There is no standard formatter: check layout by eye.
Practice exercises are not all consistent about this.

## Exercise layout

Each exercise is a directory, where `<Pascal>` is the slug in PascalCase, as configlet's `%{pascal_slug}` writes it (`dnd-character` becomes `DndCharacter`):

- `<Pascal>.pas`: the student's unit, `unit <Pascal>;`, which declares in its `interface` every routine and type the tests use.
  The stub's routines raise an exception (see below).
- `TestCases.pas`: the tests, a unit `TestCases`.
- `.meta/example.pas` (practice) or `.meta/exemplar.pas` (concept): the reference solution, the same unit as the stub.
- `Makefile`, `test.pas` and `lib/` (`FPCUnitTAPReporter.pas`, `FPCUnitTestUtils.pas`): identical copies of `shared/`, put there by `bin/sync-shared.sh`.
  Edit `shared/`, never the copies.
- `.meta/config.json` (files and authors), `.meta/tests.toml` (practice only: which canonical case UUIDs are included), and `.docs/`.

There is no test generator: practice tests are written by hand from `canonical-data.json`, with each case's UUID in a comment above its test.
`build/` is gitignored.

### The test harness

Tests use FPCUnit, with a TAP reporter and assertions from `lib/`.
How they and the test runner behave shapes what an exercise can ask for:

- `TestCases.pas` declares a class, such as `LeapTest = class(TTestCase)`, with one `published` procedure per test, and registers it with `RegisterTest` in its `initialization` section.
  Tests run in the order they are declared.
- Each test calls `TapAssertTrue(Self, '<description>', expected, actual)`: the expected value comes **first**, after a description.
  Overloads exist for `boolean`, `string`, `integer`, `UInt64`, `double` (with a fifth argument, the tolerance), and the arrays `TIntArray`, `TStrArray` and `TIntArray2D`, and `TCharIntDict` (from `FPCUnitTestUtils`).
  Any other type, such as a `Char`, `Int64`, `real`, enumeration, set or record, needs converting in the test (for example with `Ord`, or by comparing fields), or a new overload in `shared/lib/`; check that the call compiles, since an argument that fits several overloads is ambiguous.
- To check that a routine raises an exception, a test calls a helper procedure, declared in the `implementation` of `TestCases.pas`, that catches the exception and compares its message, using `EncodeJsonMessage` and `AssertTrue`; `practice/hamming` is an example.
- The tests see only the `interface` of the solution's unit, and call its routines by qualified name, as in `Leap.LeapYear(2015)`.
  Names declared in `TestCases.pas` cannot clash with the student's own.
- `make` runs only the first test unless given `test=all` or a test's number; the test runner always runs them all.
- A stub's routine raises `ENotImplemented.Create('Please implement your solution.')`.
  The reporter treats that exact message specially: it prints `not ok 0 - Please implement your solution.` and **stops the whole run**, so no later test is reported.
  Any other exception fails only its own test, reported as `An unhandled exception occurred:` with its class and message, and the run goes on.
- A compile error fails everything; the test runner then reports an `error` with the compiler's output.
- The test runner (`bin/run.sh` and `bin/results-generator.sh` in its repository) writes `results.json` version 3, with a result per test:
  - a failing test is named by its description, the second argument of `TapAssertTrue`, and its message is `GOT:` and `EXPECT:` lines;
  - a passing test, or one that raised an exception, is named by its procedure;
  - each test's code is shown: the lines between `procedure <Class>.<name>;` and the first line that is exactly `end;`, so the test procedures must start and end in column 1, with nothing indented as far left as `end;` inside them;
  - there is no `task_id`, so the website cannot show tests under their tasks.
- The website shows the output a test prints, up to 500 bytes.

### Concept exercises and concepts

The plan for the syllabus will be `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, written with the `syllabus-design` skill, where a ✅ marks the concepts already written; keep it in step with `concepts/` and `config.json`.
`docs/learning-path-development/STATUS.md` records decisions made outside the roadmap, what is known about the real test runner, and deferred work; keep it up to date when you decide or defer something.
The syllabus is strictly one concept per concept exercise.
`lasagna` (concept `basics`) will be the first, and the model for the rest.

- `concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`.
- `exercises/concept/<slug>/` has the same files as a practice exercise, without `tests.toml`, but with `.meta/exemplar.pas`, plus `.docs/` (`introduction.md`, `instructions.md`, `hints.md`) and `.meta/design.md`.
- The exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`.
  Never edit it by hand; rerun the command after changing the concept's introduction.

The tooling is not fully ready for them:

- `bin/verify-exercises` covers only `exercises/practice/`.
- The test runner gives no `task_id` (see above).

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown in the track. Exercism's guide is at <https://exercism.org/docs/building/markdown>.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- No trailing spaces.
- Put a blank line before and after every heading and every list.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time (`#` to `##`, not `#` to `###`).
- Mark code blocks as `pascal`, and show results in comments, as in `// => 42`.
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `ref-guide-` for the Free Pascal Reference Guide, <https://www.freepascal.org/docs-html/3.2.2/ref/ref.html>;
  - `ref-rtl-` for the Run-Time Library reference, <https://www.freepascal.org/docs-html/3.2.2/rtl/>;
  - `ref-fcl-` for the Free Component Library reference, <https://www.freepascal.org/docs-html/3.2.2/fcl/>;
  - `ref-prog-` and `ref-user-` for the Programmer's and User's Guides, under <https://www.freepascal.org/docs-html/3.2.2/>;
  - `ref-fpwiki-` for the Free Pascal wiki, <https://wiki.freepascal.org/>;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.
- Link the 3.2.2 documentation, not `current`: the Reference Guide's page names, such as `refse94.html`, are numbered, and change between versions.

```markdown
The [Pascal][wiki-pascal] programming language...

[wiki-pascal]: https://en.wikipedia.org/wiki/Pascal_(programming_language)
```

### Wording

Everything students read (concept docs, and exercise instructions and hints) avoids contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
They are natural to native English speakers, but confuse students with weaker English.
Possessives, such as "the array's length", are fine.

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
An array, from the [Arrays concept][concept-arrays], holds many values of one type.

[concept-arrays]: https://exercism.org/tracks/free-pascal/concepts/arrays
```

These links stay broken until the track is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
  Introductions otherwise avoid links, but these are an exception.
- In `about.md`, which is a lasting reference, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, but only those up the exercise's prerequisite chain.

## Finishing a task

Before finishing, look at `git status` and `git diff`, and run the checks that fit the change (see Commands). Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.

## Stale material: don't trust

- `docs/TESTS.md` and `exercises/shared/.docs/tests.md` say that `make` runs only the first test.
  That is true, but the test runner runs them all, and a stub stops at the first routine not yet written (see **The test harness**).
- The practice stubs keep the compiler quiet with dummy statements after the `raise`, such as `result := year <> year;`, which use every parameter and set the result.
  They are a workaround for `-Sehnw`, not a style to copy into solutions.
