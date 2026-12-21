# Syllabus review

## Method

- Date: 2026-12-20. Commit `6dcc753`, working tree clean.
- Scope: all 33 concept exercises and 35 concepts (33 with an exercise, `interfaces` and `string-lists` docs only). Practice exercises left out.
- Eight fresh agents: seven student batches (`batch-1` to `batch-7`) that solved each exercise from the docs alone, and one structure reviewer.
- `review_tool.py verify`: all 33 exemplars pass and all 33 stubs fail as expected; shared files up to date; 0 problems.
- Structure reviewer ran `bin/configlet lint`, `generate`, `fmt` and `bin/check-prerequisites` (all clean) and fetched 118 links (all HTTP 200).
- Reports are in the scratchpad `review/reports/`. All but `batch-1` and `structure` were condensed from the hand-backs, not stored verbatim.
- Caveats: the batch-3 reviewer read the tests before attempting `lasagna-master` and `lillys-lasagna-leftovers`, and the batch-6 reviewer before `ellens-alien-game`. The structure reviewer solved nothing. I did not apply the step 4 check to every Suggestion, only to the Must Fix items.

## Summary

All 33 exercises were solved on the first run by the reviewers, who found the tests accurate and the docs mostly correct (nearly every compiler claim they tested held).
Blocking launch: one ordering bug (`string` before `strings`), four false or misleading claims in docs, and readiness items (`wip` status, icons, stale docs).
Dropped findings: none outright. The `generics` finding was kept after reproducing it; the structure reviewer's "no icon on file" is unchecked (see Structure).

## Must Fix

| Where | Problem | Fix | Confirmed |
| --- | --- | --- | --- |
| `config.json` (`lasagna-master` prerequisites are `['arrays']`); `concepts/procedures/introduction.md:9,85`; `concepts/default-parameters/introduction.md`; both stubs | `string` and string literals used before `strings` is taught | Add `strings` as a prerequisite of `procedures` (then update the roadmap, learner rows and `check-prerequisites`), or rewrite the examples | Two batch reviewers and the structure reviewer; checked `config.json` and the introduction |
| `concepts/bitwise-operations/introduction.md` (`shr`) | `-1 shr 28` is 15 only for a run-time `integer`; the literal gives 68719476735 | Use `value := -1; value shr 28` | Reproduced with `fpc` |
| `concepts/pointers/introduction.md`, `about.md`, `exercises/concept/election-day/.docs/hints.md` (task 7) | "`Dispose(nil)` does nothing" is false for a pointer to a record with a `string` field (raises `EAccessViolation`) | Restrict to simple types, or say to test `p <> nil` | Reproduced with `fpc` |
| `concepts/dates-times/introduction.md`, `about.md` | Says the `t` of "at" is not a code. `t` is a code (short time); the error comes from `a`; unquoted text can silently give wrong output | Reword: letters are read as codes, so always quote text | Reproduced: `'hh t'` gives `13 13:45`, `'hh the'` gives `13 13:4513E`, `'hh:nn at'` raises `EConvertError` |
| `concepts/generics/introduction.md:37`, `about.md:34`, generated `treasure-chest/.docs/introduction.md:39` | Claim that a parameter `contents` beside method `Contents` is `Duplicate identifier` | Remove the claim, then `bin/configlet generate -e treasure-chest -u -y` | Reproduced as false: a generic class with that pair compiles and runs |
| `config.json` | All 33 exercises `"status": "wip"`; top-level `concept_exercises` is `false` | Change when ready to launch | Checked (33 matches) |

Other readiness items from the structure reviewer (not individually checked): no icons requested (`request-exercise-icon`), `STATUS.md` stale (lists 23 concepts written, 33 exist).

## Themes

- **Grouped parameters** (`const a, b : T`) are used from the first stubs on but taught only in `basics/about.md` (batches 1, 2, 5). Add one line to `basics/introduction.md`.
- **`writeln`** is used in many introductions and explained only in `basics/about.md`.
- **Terms used before taught**: `ERangeError` (`enums`), `Inc` (`exercism-matrix` exemplar), `exit` (guessed in `bird-watcher`), `nil` (`classes`).
- **Introduction versus about.md**: material an exercise needs sits only in `about.md`: `Copy(a, index)` (`elyses-enchantments` task 7), the `Filter` code (`cheese-club`), `s[1]` (`log-levels` task 5), clearing bits (`secrets`), `TryGetValue` setting 0 (`gross-store`).
- **Claims made with constants, not run-time values**: the `shr` and `Dispose` errors share this cause.
- **Hints that nearly give the solution**: `exercism-matrix` 4, `gross-store` 5, `squeaky-clean` 1, `pipers-pie` 3. Minor.
- **Docs-only concepts** have no prerequisites in `config.json` and are reachable only from four `about.md` links.

## Findings by concept

Verdicts: ready unless noted. Suggestions and nits are in the per-batch reports in the scratchpad; the main ones:

- `basics`: add shared-parameter form to the introduction; soften the "compiler warns" sentence.
- `booleans`: add a `not a and b` example. `numbers`: say `Trunc`/`Round` return `Int64`; the stub dummy line uses `<>` and `Ord`.
- `conditionals`: ready. `strings`: log-levels task 5 hint should use `Copy(shortLine, 1, 1)`; say what an exception does.
- `loops`, `case-statements`, `chars`: ready (nits). `arrays`: hint for early return in `bird-watcher` task 2. `dynamic-arrays`: add `Copy(a, index)`.
- `procedures`, `default-parameters`: Must Fix above. `enums`, `sets`, `records`: nits.
- `overloading`, `operator-overloading`, `string-formatting`: ready. `multi-dimensional-arrays`: empty-matrix edge case. `procedural-types`: show `Filter` code.
- `integer-types`, `recursion`, `exceptions`: nits. `bitwise-operations`, `pointers`: Must Fix above.
- `classes`: introduce `nil`. `properties`: ready. `inheritance`: introduction overloaded. `dictionaries`: say `TryGetValue` zeroes the out argument. `generics`: Must Fix above.
- `regular-expressions`: ready. `randomness`: `ReplayStardate(42) // => 41374.5` holds only for the exemplar's `Random`; `RandomRange` gives 41104.4. `dates-times`: Must Fix above.
- `interfaces`: "`is` does not work with CORBA" too broad; declare prerequisites. `string-lists`: sorting example comment does not match code; declare prerequisites.

## Structure and readiness

- Order is sensible for newcomers from Python, JavaScript or Java, apart from the `strings` bug. `exceptions` (position 25) and `dictionaries` come late but are defensible.
- Stale or inconsistent: `docs/TESTS.md`, `exercises/shared/.docs/tests.md` (no word on `test=all` or that a stub stops the run), `docs/LEARNING.md`, `docs/RESOURCES.md` and `INSTALLATION.md` (link `current`, not 3.2.2), contractions in several docs, long concept blurbs (up to 298 characters).
- Practice exercises have empty `practices` and `prerequisites`.
- Difficulty rises steadily. Possibly heavy: `exercism-matrix`, `cheese-club`. Possibly light: `calculator-conundrum`, `party-robot`, `blackjack` (2 tasks).
- Test results have no `task_id`; nothing runs `bin/verify-exercises-in-docker` (not run here).
- Recommendation from the structure reviewer: not ready; minor fixes needed.

## Checks

- `review_tool.py prepare` and `verify`: ran, 0 problems.
- `bin/configlet lint`, `generate`, `fmt`, `bin/check-prerequisites`: ran by the structure reviewer, all passed (its prerequisite heuristic has no patterns, so it could not catch the `string` bug).
- Link fetch: 118 URLs, all 200 (structure reviewer).
- `bin/verify-exercises-in-docker`: not run.
- My own reproductions: `shr`, `Dispose(nil)`, `FormatDateTime`, generics duplicate identifier (scratchpad `verify/`).

## Decisions

On 2026-12-20 the user asked for the six Must Fix findings to be applied; they were committed as `afe4eda`.

- `strings` became a prerequisite of `procedures`, in `config.json` (`lasagna-master`) and the roadmap, and the flowchart was regenerated. The alternative, rewriting the examples without strings, was not chosen.
- The `shr`, `Dispose(nil)`, `FormatDateTime` and `generics` claims were corrected or removed in the concept docs, the `election-day` hints and the regenerated exercise introductions.
- `"status": "wip"` was removed from all 33 exercises and `concept_exercises` was set to `true`.
- `basics` now teaches the grouped parameter form and `writeln` (`66f7427`).
- The Suggestions from the seven batch reports were applied (`95a0304`), except moving `exit` out of the `procedures` introduction, moving `is`, `as` and `protected` out of the `inheritance` introduction, moving generic routines out of the `generics` introduction, and changing the stub placeholder lines.
- The structure Suggestions were applied (`0f33bc9`): the test docs, `LEARNING.md`, `RESOURCES.md`, `INSTALLATION.md` and `ABOUT.md`, shorter blurbs, links to the docs-only concepts, a note on non-ASCII text, `STATUS.md`, and a `strings` pattern in `bin/check-prerequisites`.
- `bin/verify-exercises-in-docker` passed for all 33 concept exercises after these changes.
- Still open, with no decision from the user: the Nits, the icon requests, `practices` and `prerequisites` for the practice exercises, prerequisites for the docs-only concepts, the unreported `task_id`, and the difficulty observations.
