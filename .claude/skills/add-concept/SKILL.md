---
name: add-concept
description: Write the files for a new concept in the Exercism Free Pascal track (about.md, introduction.md, links.json, .meta/config.json) and add it to the concepts list in config.json. Use when asked to add, draft or write up a concept, or to port a concept from another track.
---

# Add Concept

Full documentation is at <https://exercism.org/docs/building/tracks/concepts>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

A concept has no executable code, only snippets for illustration, so its files have the same layout in every track.

## Scope

Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
Its **Teaches** list sets the scope of `about.md`, and its **Prerequisites** say what the reader already knows.
If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before writing any files.

Each concept is practised by a single concept exercise, which should be easy for an experienced Pascal programmer and challenging, but not too hard, for a learner.
If the **Teaches** list covers too many distinct routines, statements, types or ideas for one exercise, stop and suggest splitting the concept into smaller ones before writing anything.

## Files to create

Under `concepts/<slug>/`:

- `about.md`: the full documentation of the concept, with plenty of links to further reading.
  The learner reads it after the exercise, as a lasting reference, so it covers the whole **Teaches** list, with nuances, edge cases and common pitfalls.
  This is the most important file.
- `introduction.md`: the learner reads it before and during the exercise, so keep it short: only what the exercise needs, without giving away the solution.
  It can start as a stub with only a `# Introduction` heading.
  Fill it in when the concept exercise is written, since the exercise's `.docs/introduction.md` is generated from it.
- `links.json`: an array of `{"url": ..., "description": ...}` objects.
- `.meta/config.json`: `blurb` (at most 350 characters), `authors` (GitHub usernames) and `contributors` (may be empty).

Then add an entry to `concepts[]` in the top-level `config.json`:

```json
{
  "uuid": "<from bin/configlet uuid>",
  "slug": "<slug>",
  "name": "<Title Case Name>"
}
```

Where `about.md` or `introduction.md` mentions another concept of this syllabus, as in "the Arrays concept", link it with a `concept-` label, following **Links between concepts** in `CLAUDE.md`.
In `introduction.md`, link only concepts up the prerequisite chain.
These links are the one exception to checking that every link loads: they stay broken until the track is published.

Never guess a documentation URL.
Check that every link in `about.md`, `introduction.md` and `links.json` loads, and that each anchor exists on its page.
Check each page's title as well as its status, since a wrong page can load without an error:

```sh
curl -sL -o /dev/null -w '%{http_code}\n' <url>
curl -sL <url> | tr '\n' ' ' | grep -io '<title>[^<]*</title>'
```

The `tr` is needed: the manuals' titles, such as `Free Pascal Reference guide`, can run over two lines.

The Reference Guide's pages have numbered names, such as `refse94.html`, so check that the title names the right topic, and link the 3.2.2 documentation, not `current`.
The RTL and FCL references are best for a routine or a unit; the Reference Guide is precise about the language, and the Free Pascal wiki is often easier for a learner.

Compile and run every example, as described under **Checking examples** below, and fix any wrong result.
Finish with `bin/configlet lint`, then `git status` and `git diff` to check that only the concept's files and its `config.json` entry changed.
Report which checks ran and their results; if one could not run, say so.

## Next step

Offer to review the docs with the `review-concept-docs` skill.
Each concept is taught by exactly one concept exercise, so then offer to write its exercise with the `add-concept-exercise` skill.

## Sources

Never start from a blank sheet.
Find the same concept on other tracks with the `find-concept-exercises` skill, or with `grep -i '^<slug>' ../../exclones/concept_exercises.md`.
The source files are at `../../exclones/<track>/concepts/<slug>/`.

Look at Julia and R first for the shape of the docs: the user wrote most of those, so they show the house style.
The finished Ballerina and Scheme syllabi, in `../ballerina_scratch/concepts/<slug>/` and `../scheme_scratch/concepts/<slug>/`, and the Fortran one in progress, in `../fortran_scratch/concepts/<slug>/`, are in the same house style.
For content, tracks whose languages resemble Pascal are often closer: Fortran (compiled, procedural, arrays from 1), Go (static types, structs), C (procedural), and C# or Java (classes, exceptions).
The Free Pascal Reference Guide has a section for almost every feature of the language, and the wiki has many short examples.

## Translating from another language

Adapted text will contain claims that are not true of Free Pascal.

- Rewrite every snippet in idiomatic Free Pascal, in `{$mode ObjFPC}{$H+}`, and check it as below.
- Keep to what `fpc` 3.2.2 and the units that come with it support, since the test runner cannot download anything.
- Drop sections about features Free Pascal does not have, such as closures, garbage collection or a built-in dictionary type, rather than forcing an analogy.
  Pascal's own counterparts, such as procedural types, manual `Free`, and `TDictionary` from `Generics.Collections`, are explained in their own terms.
- Watch for differences that look small but change results: strings indexed from 1, `/` always giving a real, `div` and `mod` for integers, `=` for comparison and `:=` for assignment, and `and` and `or` binding more tightly than comparisons, so that `(a > 0) and (b > 0)` needs its parentheses.

### Checking examples

There is no script for this, so do it by hand, for every example in `about.md` and `introduction.md`:

1. Copy the example into a `.pas` file in the scratchpad, as a program:

   ```pascal
   program Example;

   {$mode ObjFPC}{$H+}

   uses SysUtils;

   begin
     writeln(7 div 2);
   end.
   ```

   Wrap fragments in the program's main `begin ... end.`, with a `writeln` for each value the docs show, and add any declarations they need.
   Types, constants, variables and routines are declared before the main `begin`.
   Leave out `uses SysUtils` if the example does not need it: an unused unit is a compile error with the track's flags.
2. Compile and run it with the track's flags:

   ```sh
   fpc -l- -v0 -Sa -Cr -Sehnw example.pas && ./example
   ```

   Run each file in its own directory, or give each a different name, since `fpc` writes the program and its object files beside the source.
3. Compare the output with the `// =>` comments.
   `writeln` prints a string without quotes, a real in scientific notation unless given a format such as `x:0:2`, and an enumeration value by its name; where the docs show a literal, such as `'abc'`, check that the value is what the literal says.
   Every hint, note and warning is a compile error with these flags, and students would meet it too: change the example so that it compiles cleanly, or explain the message in the docs.
   Where the docs say that something is a compile error, or that it raises an exception, check that it is; to see an exception's class and message, catch it in `try ... except on E: Exception do writeln(E.ClassName, ': ', E.Message); end;`.

## Common slips

Reviews of the concepts on the Fortran, Scheme and Ballerina tracks found these again and again, so avoid them while writing:

1. **A kind of value used before it is taught.**
   Strings, characters, arrays, records and enumerations are the usual cases: they look familiar, but may not be up the concept's prerequisite chain.
   Check every example, and the exercise's data, against the chain; where a value cannot be avoided, say in one sentence what it is.
2. **Comparisons with other languages.**
   Name the languages, such as "C, Java and JavaScript", rather than "C-like languages", and check each claim for each language named.
   Check each language separately: Pascal's `div` truncates towards zero, as integer `/` does in C and Java, so `-7 div 2` is `-3`, but Python's `//` rounds down, to `-4`; and `-7 mod 2` is `-1`, as `%` gives in C and Java, but Python's `%` gives `1`.
3. **"Later", "comes later" or "a later concept".**
   Name the concept and link it, and check that its docs really cover the thing promised.
   If no concept covers it, say so (for example, "which this syllabus does not cover").
4. **A mention of another concept without a link**, such as "as in the Arrays concept", in concept docs or in an exercise's `hints.md`.
