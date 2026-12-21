# Free Pascal Track Learning Path Roadmap

This document is the plan for the Free Pascal track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
- **Free Pascal 3.2.2, `{$mode ObjFPC}{$H+}`**: everything must compile with the track's Makefile flags, which make every hint, note and warning an error, using only the units that come with the compiler.
  The syllabus teaches Object Pascal as ObjFPC mode defines it, not Turbo Pascal or Delphi.
- **Reuse existing Exercism stories** where they fit, and invent new stories only where none does.
  Julia and R come first; Go and C# where Pascal's features are closer to theirs, and the Ballerina and Fortran forks for adaptations already made.
- **Stubs compile**: every routine the tests call is declared in the stub, raising `Please implement your solution.`, so that a student can do the tasks one at a time.
  The run stops at the first routine not yet written, so the tasks come in the order a student does them.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **`conditionals` versus `numbers` (decided for now, 2026-12-19)**: the syllabus starts in a single line, `basics`, `booleans`, `numbers`, then `conditionals`, as on the Ballerina and Fortran tracks, so that `cars-assemble` can use real arithmetic.
  The `numbers` exercise cannot use any branching.
  This may be revised later.
- **Results `TapAssertTrue` cannot compare (decided, 2026-12-19)**: a task that returns a `Char`, `real`, enumeration, set, record or class is tested by converting the value in the test, for example with `Ord`, by comparing fields one at a time, or with the `double` overload and a tolerance.
  No overloads are added to `shared/lib/`, which every exercise shares and the test runner precompiles.
- **`interfaces` (decided, 2026-12-19)**: docs only.
  Interfaces are reference-counted by default in ObjFPC mode (`{$interfaces COM}`), which frees objects behind the student's back, and that is hard to teach well in one exercise.
- **Concepts that teach a library (decided, 2026-12-20)**: `dictionaries` (`Generics.Collections`), `generics` (which uses it), `regular-expressions` (`RegExpr`), `dates-times` (`SysUtils` and `DateUtils`) and the docs-only `string-lists` (`Classes`) teach units rather than the language.
  The test runner's image installs Alpine's `fpc` 3.2.2 package, whose file list (checked on 2026-12-19) includes `generics.collections.ppu`, `regexpr.ppu`, `dateutils.ppu`, `classes.ppu` and `fpjson.ppu`, and practice exercises such as `etl` already use `Generics.Collections`.
  On 2026-12-20 the user chose to keep `dictionaries` and `generics`, which use `Generics.Collections`, as the practice exercises `etl`, `dnd-character` and `relative-distance` already do.
  Later the same day the user chose to keep `regular-expressions`, `dates-times` and `string-lists` too.
- **Types in stubs (to decide per exercise)**: a test that builds a record, or calls a method, does not compile unless the stub already declares the type.
  But writing the type is much of what `records`, `classes`, `properties` and `inheritance` teach.
  Record each exercise's choice in its **Note** below and its `.meta/design.md`, as the Ballerina and Fortran tracks did.

Sorting (the run-time library has no simple sort for arrays), JSON, file input and output, variant records, `with`, advanced records, class helpers and threads are left out, or covered only in the `about.md` of a related concept.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Units, with `interface`, `implementation` and the `{$mode ObjFPC}{$H+}` line, functions with typed parameters and a result type, `const` parameters, assigning to `result`, `begin ... end` blocks and semicolons, the `integer` type, local `var` sections, `const` declarations, `:=`, `+`, `-` and `*`, calling a function, `//` and `{ }` comments, and naming conventions (PascalCase, ignoring case).
  `about.md` also covers `uses`, programs beside units, and why the stub's `raise` line is there.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple functions.
- **Note**: The introduction explains the stub's `raise ENotImplemented...` line in a sentence, as the line to replace; `exceptions` teaches `raise` properly.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: The `boolean` type, `true` and `false`, `and`, `or`, `not` and `xor`, short-circuit evaluation, and precedence (`not` before `and` before `or` and `xor`).
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible from boolean flags.
- **Note**: No comparisons yet, so the tasks use only boolean parameters, which keeps precedence with comparisons for `conditionals`.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `integer` (32 bits in ObjFPC mode) and `Int64`, `double` and `real`, numeric literals, `+`, `-` and `*`, `/` always giving a real, `div` truncating towards zero and `mod` taking the sign of the dividend, an integer converting to a real by itself but not back, `Trunc` and `Round` (which rounds halves to even), `Abs`, `Sqr`, and `ERangeError` from a value too big for its variable under the track's range checks.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The exercise must not need `if` or comparisons, since `conditionals` is not one of its prerequisites.
  Real results are tested with the `double` overload and a tolerance.

### `conditionals` ✅

- **Prerequisites**: `numbers`
- **Teaches**: The comparison operators `=`, `<>`, `<`, `>`, `<=` and `>=`, parentheses around comparisons combined with `and` and `or`, `if ... then ... else`, `else if` chains, compound statements with `begin ... end`, and no semicolon before `else`.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.

### `strings` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: String literals in single quotes, `''` for a quote, `+` for concatenation, `Length`, indexing from 1, `Copy`, `Pos`, `Trim`, `UpperCase` and `LowerCase`, comparing strings with `=` and `<`, `IntToStr` and `StrToInt`, and strings being copied on assignment.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`, adapted as on the Scheme and Ballerina tracks): extract the level and message from log lines, and reformat them.

### `loops` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `for ... to` and `for ... downto`, `while ... do`, `repeat ... until`, `break` and `continue`, `Inc` and `Dec`, and that a `for` loop's variable cannot be changed in the loop.
- **Concept Exercise**: *Interest is Interesting* (`interest-is-interesting`, existing story, from `csharp/interest-is-interesting`, as on the Fortran track): compute interest, the balance after some years, and the years needed to reach a balance.

### `case-statements` ✅

- **Prerequisites**: `strings`
- **Teaches**: `case ... of` on integers, with single values, lists and ranges such as `2..10`, `else`, and Free Pascal's `case` on strings.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): value cards and decide the first move.

### `chars` ✅

- **Prerequisites**: `strings`, `loops`
- **Teaches**: The `Char` type, character literals and `#` codes such as `#9`, a string's characters, `Ord` and `Chr`, comparing characters, `UpCase`, building a string a character at a time, and `for ... in` over a string.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character.
- **Note**: ASCII only: Unicode strings and the `Character` unit are left to `about.md`.

### `arrays` ✅

- **Prerequisites**: `loops`
- **Teaches**: Static arrays with an index range, as in `array[1..7] of integer`, array types, indexing, `Low`, `High` and `Length`, open array parameters (`const a : array of integer`), `for ... in` over an array, and arrays being copied on assignment.
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `go/bird-watcher`): total and query a week of daily bird counts.
- **Note**: Decide when writing it how a task that returns a week of counts is tested, since `TapAssertTrue` compares only dynamic arrays; the student's function may return a dynamic array, if `dynamic-arrays` is not needed to build one.

### `dynamic-arrays` ✅

- **Prerequisites**: `arrays`
- **Teaches**: `array of T` types, `SetLength`, `Length`, `High` on an empty array, array constructors such as `[1, 2, 3]`, `Copy`, `Insert`, `Delete` and `Concat`, and dynamic arrays being shared on assignment.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `julia/elyses-enchantments`): manipulate a stack of cards held in a dynamic array.

### `procedures` ✅

- **Prerequisites**: `arrays`, `strings`
- **Teaches**: Procedures beside functions, `var`, `out` and `const` parameters, value parameters being copies, `exit` (with and without a value), and local routines declared inside a routine.
- **Concept Exercise**: *Lasagna Master* (`lasagna-master`, existing story, from `go/lasagna-master`): estimate preparation time, quantities and scaling for a recipe; Go's two return values become `out` parameters, and adding the secret ingredient changes a `var` parameter.
- **Note**: The default parameter of Go's `PreparationTime` is left to `default-parameters`.

### `default-parameters` ✅

- **Prerequisites**: `procedures`
- **Teaches**: Default values for parameters, the rule that they come last, and calling a routine with some of them left out.
- **Concept Exercise**: *Lilly's Lasagna Leftovers* (`lillys-lasagna-leftovers`, existing story, from `common-lisp/lillys-lasagna-leftovers`, as on the Fortran track): cooking times with optional settings.

### `enums` ✅

- **Prerequisites**: `case-statements`
- **Teaches**: Enumerated types, `Ord`, `Succ` and `Pred`, `Low` and `High`, `for` over an enumeration, enumerations in `case`, converting to a name with `WriteStr` and from one with `ReadStr`, and subrange types such as `1..8` and `'a'..'z'`.
- **Concept Exercise**: *Logs, Logs, Logs!* (`logs-logs-logs`, existing story, from `csharp/logs-logs-logs`, as on the Ballerina track): parse log levels into an enumeration, convert them to a short format with `case`, spot problem levels by comparing them, and escalate a level with `Succ`.
- **Note**: Tests compare enumeration results as names, written with `WriteStr`.

### `sets` ✅

- **Prerequisites**: `enums`
- **Teaches**: `set of` an ordinal type, set constructors such as `[Read, Write]` and `['a'..'z']`, `in`, `+`, `-` and `*`, `Include` and `Exclude`, comparing sets, and the empty set `[]`.
- **Concept Exercise**: *Attack of the Trolls* (`attack-of-the-trolls`, existing story, from `csharp/attack-of-the-trolls`, where it teaches flag enums): give an account type its default permissions, grant and revoke permissions with `+` and `-`, check one with `in`, and compare an account's permissions with its defaults.
- **Note**: Pascal's sets hold only small ordinal values, so string-set stories such as `cater-waiter` do not fit.
  Tests compare sets as text, such as `[pmRead, pmWrite]`, written by a helper in `TestCases.pas`.

### `records` ✅

- **Prerequisites**: `procedures`
- **Teaches**: Record types, fields, record values being copied on assignment, passing a record as a `var` parameter to change it, functions returning records, and comparing records field by field.
  `about.md` also covers `with`, variant records and record constants.
- **Concept Exercise**: *Need for Speed* (`need-for-speed`, existing story, from `go/need-for-speed`): create a remote-controlled car and a track, drive the car through a `var` parameter, and check whether it can finish.
- **Note**: The stub declares `TCar` and `TTrack` (decided 2026-12-19), since the tests read their fields, and the instructions show them.
  Tests compare a car as text, written by a helper in `TestCases.pas`.

### `overloading` ✅

- **Prerequisites**: `records`, `enums`, `default-parameters`
- **Teaches**: Overloaded routines with the `overload` directive, how the compiler chooses between them, and when an overload and a default parameter clash.
- **Concept Exercise**: *Wizards and Warriors 2* (`wizards-and-warriors-2`, existing story, from `csharp/wizards-and-warriors-2`): describe characters, destinations and journeys with five overloads of one function, on records rather than classes; the journey without a travel method is an overload, not a default parameter.

### `operator-overloading` ✅

- **Prerequisites**: `overloading`
- **Teaches**: Declaring operators on records with `operator`, arithmetic and comparison operators, and the assignment operator `:=` for conversions.
- **Concept Exercise**: *Hyperia Forex* (`hyperia-forex`, existing story, from `csharp/hyperia-forex`, as on the Fortran track): compare, add and scale currency amounts, convert them to dollars with `:=`, and write `<=` from scratch.

### `string-formatting` ✅

- **Prerequisites**: `strings`
- **Teaches**: `Format` with `%s`, `%d`, `%f` and `%.2f`, widths and padding, `FloatToStr` and `FloatToStrF`, `Str` with width and precision, and `StringOfChar`.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): welcome guests and give directions with formatted strings, and write a line of the seating plan with `StringOfChar`.

### `multi-dimensional-arrays` ✅

- **Prerequisites**: `dynamic-arrays`
- **Teaches**: Static arrays with two indexes, `array of array of T`, `SetLength` with two lengths, ragged arrays, and nested loops over rows and columns.
- **Concept Exercise**: *Exercism Matrix* (`exercism-matrix`, existing story, from `julia/exercism-matrix`, as on the Fortran track): build and transform a pixel logo.
- **Note**: `TapAssertTrue` compares `TIntArray2D` directly.

### `procedural-types` ✅

- **Prerequisites**: `multi-dimensional-arrays`, `procedures`
- **Teaches**: Procedural types such as `function(x : integer) : integer`, taking a routine's address with `@`, passing routines as arguments, and writing map and filter by hand.
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`, adapted as on the Scheme and Ballerina tracks): classify customers and transform their ratings.
- **Note**: Free Pascal 3.2.2 has no anonymous functions or closures; `about.md` says so, and mentions method pointers (`of object`).
  `multi-dimensional-arrays` replaced `dynamic-arrays` as a prerequisite (decided 2026-12-20), since the customers are an array of arrays of ratings.

### `integer-types` ✅

- **Prerequisites**: `strings`
- **Teaches**: `Byte`, `ShortInt`, `Word`, `SmallInt`, `LongInt`, `Cardinal`, `Int64` and `QWord`, their ranges through `Low`, `High` and `SizeOf`, converting between them, `Int64` arithmetic wrapping round, and the range errors the track's flags raise.
- **Concept Exercise**: *Hyperinflation Hits Hyperia* (`hyperinflation-hits-hyperia`, existing story, from `csharp/hyperinflation-hits-hyperia`): show very large `Int64` and `QWord` amounts, detecting when they are too big, and choose the smallest signed type that holds an amount.
- **Note**: The user chose (2026-12-20) to add `strings` as a prerequisite, replacing `conditionals`, which it implies, so that the results can be strings as in C#, and to replace C#'s `float` and `decimal` tasks with tasks on integer types.

### `bitwise-operations` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `and`, `or`, `xor` and `not` on integers, `shl` and `shr`, hexadecimal (`$FF`) and binary (`%1010`) literals, and masks.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits.

### `recursion` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: Routines that call themselves, base cases, and stack depth.
  `about.md` also covers mutual recursion with `forward`.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`, as on the Fortran and Ballerina tracks): compute factorials, double factorials and an approximation of π.

### `pointers` ✅

- **Prerequisites**: `records`, `strings`
- **Teaches**: Typed pointers such as `^integer`, `@`, dereferencing with `^`, `nil`, `New` and `Dispose`, pointers to records, and the dangers of dangling pointers and leaks.
- **Concept Exercise**: *Election Day* (`election-day`, existing story, from `go/election-day`, as on the Fortran track): count votes through pointers.
- **Note**: The user chose (2026-12-20) to add `strings` as a prerequisite, so that an election result holds the candidate's name and is shown as a string, as in Go.

### `exceptions` ✅

- **Prerequisites**: `string-formatting`, `case-statements`
- **Teaches**: `raise` with `Exception.Create` and `CreateFmt`, `try ... except`, `on E : EClass do`, `E.Message`, re-raising, `try ... finally`, the common classes from `SysUtils` (`EConvertError`, `EDivByZero`, `ERangeError`, `EArgumentException`), and declaring an exception class in one line.
- **Concept Exercise**: *Calculator Conundrum* (`calculator-conundrum`, existing story, from `csharp/calculator-conundrum`): calculate, raising exceptions for bad operations and handling division by zero.
- **Note**: Tests check exception messages with a helper in `TestCases.pas`, as in `practice/hamming`.

### `classes` ✅

- **Prerequisites**: `records`, `exceptions`
- **Teaches**: Class types, fields, methods, `Self`, the constructor `Create` and destructor `Destroy`, `Free`, `try ... finally` around an object's life, `private` and `public`, class instances being references, and class variables.
- **Concept Exercise**: *Ellen's Alien Game* (`ellens-alien-game`, existing story, from `cpp/ellens-alien-game`, as on the Fortran track): model aliens that can be hit and teleported.
- **Note**: The user chose (2026-12-20) that the stub declares `TAlien` with every public method, but an empty `private` section: the student adds the fields, as on the Fortran track. Class variables stay in the docs only, so that the tests stay independent of each other.

### `properties` ✅

- **Prerequisites**: `classes`
- **Teaches**: `property` with `read` and `write`, through a field or a method, read-only properties, and checking a value in a setter.
- **Concept Exercise**: *Weighing Machine* (`weighing-machine`, existing story, from `csharp/weighing-machine`): model a weighing machine with a precision, a weight that cannot be negative, a tare adjustment, and a displayed weight; C#'s six tasks become four, so that the exercise stays accretive.
- **Note**: The user chose (2026-12-20) that the stub declares `TWeighingMachine` with its constructor, every property, and a getter or setter behind each one, but an empty `private` section: the student adds the fields, and may change a property to use a field directly.

### `inheritance` ✅

- **Prerequisites**: `classes`
- **Teaches**: Deriving a class, `inherited`, `virtual` and `override`, `abstract` methods, `is` and `as`, `TObject` as the root class, and `protected`.
- **Concept Exercise**: *Wizards and Warriors* (`wizards-and-warriors`, existing story, from `csharp/wizards-and-warriors`, as on the Fortran track): model two kinds of character; C#'s tasks 3 and 4 are merged, as on the Fortran track.
- **Note**: The user chose (2026-12-20) that the stub declares the three classes with every method except `TWizard`'s override of `Vulnerable`, which the student adds, and that it wraps `TWizard.DamagePoints` in `{$push}{$warn 5024 off}` ... `{$pop}`, since that override cannot use its `target` parameter, and the hint `Parameter "target" not used` is a compile error with the track's settings.

### `interfaces` ✅

- **Prerequisites**: `inheritance`
- **Teaches**: Interface types, classes that implement them, `{$interfaces COM}` reference counting beside `{$interfaces CORBA}`, and `TInterfacedObject`.
- **Concept Exercise**: None: docs only

### `dictionaries` ✅

- **Prerequisites**: `classes`
- **Teaches**: `TDictionary` from `Generics.Collections`, `specialize`, `Add`, `AddOrSetValue`, `Remove`, `ContainsKey`, `TryGetValue`, `Count`, iterating over `Keys` and pairs, and freeing the dictionary.
- **Concept Exercise**: *Gross Store* (`gross-store`, existing story, from `go/gross-store`): track units and a customer's bill in dictionaries.
- **Note**: A unit that specializes `TDictionary` needs `{$warn 4046 off}{$warn 5024 off}{$warn 5062 off}{$warn 5071 off}{$warn 6058 off}`, since `Generics.Collections` in 3.2.2 gives those messages about its own code, and the track's settings make them errors; the stub has the line, with a comment, and declares `TQuantities`, which the tests use. The `generics` concept will need the same line.

### `generics` ✅

- **Prerequisites**: `dictionaries`
- **Teaches**: Declaring a `generic` class and routine with type parameters, `specialize`, `Default(T)`, and `TList` from `Generics.Collections`.
- **Concept Exercise**: *Treasure Chest* (`treasure-chest`, existing story, from `elm/treasure-chest`): keep a treasure of any type behind a password.
- **Note**: The stub declares the generic class and its methods, and the student writes the fields and the methods; generic routines and constraints are in the docs only. In `TestCases.pas`, the `{$warn}` line comes after the `uses` clauses, since loading `FPCUnitTestUtils` resets it.

### `regular-expressions` ✅

- **Prerequisites**: `classes`
- **Teaches**: `ExecRegExpr` and `ReplaceRegExpr`, `TRegExpr` from the `RegExpr` unit, `Exec` and `ExecNext`, `Match`, `Replace`, and the pattern syntax it supports.
- **Concept Exercise**: *Regular Chatbot* (`regular-chatbot`, existing story, from `julia/regular-chatbot`): check commands and phone numbers, remove emojis, and extract links.
- **Note**: The `RegExpr` of Free Pascal 3.2.2 has no named groups, lookahead or lookbehind, and `.` matches a newline by default. `GetLinks` returns the links joined by `', '`, since dynamic arrays are not up the chain.

### `randomness` ✅

- **Prerequisites**: `string-formatting`
- **Teaches**: `Random` with and without a limit, `Randomize`, `RandSeed`, and `RandomRange` and `RandomFrom` from `Math`.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): generate random planets, registry numbers and stardates.
- **Note**: Arrays and `Char` are not up the chain, so the planet is a one-letter string, `RandomFrom` is in `about.md` only, and Julia's `pick_starships` became `ReplayStardate`, which practises `RandSeed`. `RandomFrom([2, 3, 5])` is ambiguous in 3.2.2; `about.md` explains the generic version.

### `dates-times` ✅

- **Prerequisites**: `string-formatting`, `exceptions`
- **Teaches**: `TDateTime` as a `double`, `EncodeDate` and `EncodeDateTime`, `DecodeDate`, `Now`, `FormatDateTime`, `ScanDateTime`, `DayOfWeek`, and date arithmetic from `DateUtils`.
- **Concept Exercise**: *Booking up for Beauty* (`booking-up-for-beauty`, existing story, from `julia/booking-up-for-beauty`, adapted as on the Ballerina track): parse, check and describe appointment dates.
- **Note**: In a pattern, `/` stands for the date separator (`-` by default), so task 1 reads `2023-07-25 13:45:00` rather than Julia's `07/25/2023 13:45:00`; the docs explain the slash. Unquoted letters in a `FormatDateTime` pattern raise `EConvertError`.

### `string-lists` ✅

- **Prerequisites**: `dynamic-arrays`, `classes`
- **Teaches**: `TStringList` from `Classes`, `Add`, `Count`, indexing, `Sort`, `IndexOf`, `Delimiter` and `DelimitedText`, `Text`, and name–value pairs.
- **Concept Exercise**: None: docs only
