# Concept tree for the Free Pascal syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Green boxes have the concept and its exercise written; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `interfaces`, `string-lists`.

```mermaid
graph TD

start(("Start")) -->|basics| basics["lasagna"]
style basics fill:#0f0

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#0f0

booleans -->|numbers| numbers["currency-exchange"]
style numbers fill:#0f0

numbers -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals -->|strings| strings["log-levels"]
style strings fill:#0f0

conditionals -->|loops| loops["interest-is-interesting"]
style loops fill:#0f0

strings -->|case-statements| case-statements["blackjack"]
style case-statements fill:#0f0

strings -->|chars| chars["squeaky-clean"]
loops -->|chars| chars["squeaky-clean"]
style chars fill:#0f0

loops -->|arrays| arrays["bird-watcher"]
style arrays fill:#0f0

arrays -->|dynamic-arrays| dynamic-arrays["elyses-enchantments"]
style dynamic-arrays fill:#0f0

arrays -->|procedures| procedures["lasagna-master"]
strings -->|procedures| procedures["lasagna-master"]
style procedures fill:#0f0

procedures -->|default-parameters| default-parameters["lillys-lasagna-leftovers"]
style default-parameters fill:#0f0

case-statements -->|enums| enums["logs-logs-logs"]
style enums fill:#0f0

enums -->|sets| sets["attack-of-the-trolls"]
style sets fill:#0f0

procedures -->|records| records["need-for-speed"]
style records fill:#0f0

records -->|overloading| overloading["wizards-and-warriors-2"]
enums -->|overloading| overloading["wizards-and-warriors-2"]
default-parameters -->|overloading| overloading["wizards-and-warriors-2"]
style overloading fill:#0f0

overloading -->|operator-overloading| operator-overloading["hyperia-forex"]
style operator-overloading fill:#0f0

strings -->|string-formatting| string-formatting["party-robot"]
style string-formatting fill:#0f0

dynamic-arrays -->|multi-dimensional-arrays| multi-dimensional-arrays["exercism-matrix"]
style multi-dimensional-arrays fill:#0f0

multi-dimensional-arrays -->|procedural-types| procedural-types["cheese-club"]
procedures -->|procedural-types| procedural-types["cheese-club"]
style procedural-types fill:#0f0

strings -->|integer-types| integer-types["hyperinflation-hits-hyperia"]
style integer-types fill:#0f0

conditionals -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

conditionals -->|recursion| recursion["pipers-pie"]
style recursion fill:#0f0

records -->|pointers| pointers["election-day"]
style pointers fill:#0f0

string-formatting -->|exceptions| exceptions["calculator-conundrum"]
case-statements -->|exceptions| exceptions["calculator-conundrum"]
style exceptions fill:#0f0

records -->|classes| classes["ellens-alien-game"]
exceptions -->|classes| classes["ellens-alien-game"]
style classes fill:#0f0

classes -->|properties| properties["weighing-machine"]
style properties fill:#0f0

classes -->|inheritance| inheritance["wizards-and-warriors"]
style inheritance fill:#0f0

classes -->|dictionaries| dictionaries["gross-store"]
style dictionaries fill:#0f0

dictionaries -->|generics| generics["treasure-chest"]
style generics fill:#0f0

classes -->|regular-expressions| regular-expressions["regular-chatbot"]
style regular-expressions fill:#0f0

string-formatting -->|randomness| randomness["captains-log"]
style randomness fill:#0f0

exceptions -->|dates-times| dates-times["booking-up-for-beauty"]
style dates-times fill:#0f0
```
