---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism Free Pascal track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the Free Pascal syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. **Ballerina**, in `../ballerina_scratch/`, and **Scheme**, in `../scheme_scratch/`: the syllabi the user finished most recently.
   Their `docs/learning-path-development/` show the planning documents this track should end up with: the roadmap, the generated flowchart, `STATUS.md` (Ballerina), and `DECISIONS.md`, `REVIEW_GUIDE.md` and `REVIEW_TRACKER.md` (Scheme).
3. **Fortran**, in `../fortran_scratch/` (a syllabus in progress, planned the same way) and `../../exclones/fortran/`: the closest language among the tracks with a syllabus, being compiled, statically typed, procedural, with arrays indexed from 1, and modules much like Pascal's units.
4. For content, other tracks whose languages are close to Pascal: **Go** (static types, records as structs, procedural style), **C** (which has concept docs but no concept exercises), and **C#** or **Java** (classes, exceptions, generics).
   Delphi, the closest language of all, has an Exercism track but no syllabus.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
The Free Pascal Reference Guide, <https://www.freepascal.org/docs-html/3.2.2/ref/ref.html>, is ordered from types up to classes, and is a good check that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia, R, Scheme and Ballerina: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

The 1:1 rule makes the start of the syllabus harder to design: `conditionals` and `numbers` tend to compete for which comes first.
On Scheme the user chose `booleans`, then `conditionals` and `numbers`, both depending only on `booleans`; see what Ballerina chose in its roadmap.
That choice has not been made for Free Pascal: put it to the user.

## Free Pascal-specific constraints

- Everything must compile with `fpc` 3.2.2 and the Makefile's flags, using only the units that come with the compiler (see **Free Pascal** in `CLAUDE.md`).
  Hints, notes and warnings are compile errors, so an exercise cannot ask for anything that makes the compiler warn.
- `basics` already needs a lot: every solution is a unit, with an `interface` and an `implementation`, and functions with typed parameters and return types, a `begin ... end` body, and `result :=`.
  It must cover enough to read a stub, and to replace its `raise` line with real code.
  Declaring local variables in a `var` section, and constants, are candidates for `basics` too.
- The test harness limits what an exercise can do: see **The test harness** in `CLAUDE.md`.
  `TapAssertTrue` compares only a few types, so a task that returns a `Char`, `real`, enumeration, set, record or class needs a test that converts the value, or a new overload in `shared/lib/`; decide which with the user when it first comes up.
  Tests can check that an exception is raised, and its message, so an exercise can ask for exceptions once they are taught.
  The runner reports each test, with its code, but not under its task.
- A stub stops the whole test run at the first routine that is not written (the `Please implement your solution.` exception), so the tasks of an exercise should be in the order a student will do them.
- Pascal has features few other tracks teach, which need their own concepts and their own stories: for example `div` and `mod` beside `/`, ordinal types with `Ord`, `Succ` and `Pred`, `Char`, subranges, enumerations, sets, static and dynamic arrays, records and variant records, `var`, `const` and `out` parameters, procedures as well as functions, `case`, `repeat ... until`, pointers, units, compiler directives, and Object Pascal's classes, properties and exceptions.
- Free Pascal has several dialects, chosen by `{$mode ...}`; the track uses `{$mode ObjFPC}{$H+}` everywhere, so the syllabus teaches Object Pascal as that mode defines it, not Turbo Pascal or Delphi.
  Advanced records, `{$modeswitch ...}` and other modes are out of scope unless the user wants them.
- Generic containers (`Generics.Collections`, `fgl`), `TStringList` and similar classes come from libraries, not the language; decide with the user whether and where the syllabus reaches them.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
If it exists, read it first, and propose changes to it rather than starting again.
If not, this is the first run: create it once the user agrees to a proposal, modelled on `../ballerina_scratch/docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, with its sections **Design principles**, **Open questions** and **Concepts**.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, write it into the roadmap: one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `bin/check-prerequisites` parse:

   ```markdown
   ### `basics`

   - **Prerequisites**: None
   - **Teaches**: ...
   - **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): ...
   - **Note**: (only where needed)
   ```

   A concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A finished concept has ` ✅` at the end of its heading.
   Do not change entries marked ✅ without asking, since their docs and exercise already exist.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
4. On request, a draft of `concepts[]` and `exercises.concept[]` for `config.json`, with `status: "wip"` and placeholder UUIDs that `bin/configlet uuid` will replace.
