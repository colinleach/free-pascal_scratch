#!/usr/bin/env python3
"""Helper for the review-syllabus skill.

Run from the root of the Free Pascal track repository:

    review_tool.py prepare OUT [--batch-size N]
    review_tool.py run OUT EXERCISE [SOLUTION.pas]
    review_tool.py verify OUT

prepare  fills OUT, a new or empty directory outside the repository, with:
         - snapshot/   the concepts and concept exercises, without design.md;
         - brief.md    the reviewers' brief, with each concept's prerequisite chain;
         - batches.md  the concepts split into batches, in prerequisite order;
         - reports/    an empty directory for the reviewers' reports.
run      runs an exercise's tests with `make test=all` in a temporary
         directory, against SOLUTION, or against the stub if none is given.
         Every test is run, as the test runner does.
verify   runs every exemplar, which must pass, and every stub, which must
         compile and stop at `not ok 0 - Please implement your solution.`
         It also reports exercises whose copies of shared/ (Makefile,
         test.pas, lib/) differ from shared/.

run and verify read only OUT/snapshot, so they work from any directory.
"""

import argparse
import json
import filecmp
import os
import re
import shutil
import signal
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
TIMEOUT = 120


def load_syllabus(config):
    """Return (order, exercises, ancestors); order lists prerequisites first."""
    exercises = {}
    for ex in config["exercises"].get("concept", []):
        if ex.get("status") == "deprecated":
            continue
        for concept in ex["concepts"]:
            exercises[concept] = ex
    listed = [c["slug"] for c in config["concepts"]]
    prereqs = {c: exercises[c]["prerequisites"] if c in exercises else [] for c in listed}

    ancestors = {}

    def find(c, path=()):
        if c in path:
            sys.exit("error: the prerequisites have a cycle: " + " -> ".join(path + (c,)))
        if c not in prereqs:
            sys.exit(f"error: `{path[-1]}` has an unknown prerequisite `{c}`")
        if c not in ancestors:
            ancestors[c] = set(prereqs[c]).union(*(find(p, path + (c,)) for p in prereqs[c]))
        return ancestors[c]

    for c in listed:
        find(c)

    # config.json's order, except that a concept never comes before a
    # prerequisite; concepts with no exercise go last.
    order, waiting = [], [c for c in listed if c in exercises]
    while waiting:
        c = next(c for c in waiting if ancestors[c] <= set(order))
        order.append(c)
        waiting.remove(c)
    order += [c for c in listed if c not in exercises]
    return order, exercises, ancestors


def split(items, size):
    """Split items into runs of at most size, as even as possible."""
    count = -(-len(items) // size)
    base, extra = divmod(len(items), count)
    result, start = [], 0
    for i in range(count):
        end = start + base + (i < extra)
        result.append(items[start:end])
        start = end
    return result


def prepare(out, size):
    if not Path("config.json").exists() or not Path("exercises/concept").is_dir():
        sys.exit("error: run this from the root of the track repository")
    repo = Path.cwd().resolve()
    out = out.resolve()
    if out == repo or repo in out.parents:
        sys.exit("error: OUT must be outside the repository")
    if out.exists() and any(out.iterdir()):
        sys.exit(f"error: {out} is not empty")

    order, exercises, ancestors = load_syllabus(json.loads(Path("config.json").read_text()))
    snapshot = out / "snapshot"
    ignore = shutil.ignore_patterns("design.md", "build")
    shutil.copytree("concepts", snapshot / "concepts", ignore=ignore)
    shutil.copytree("exercises/concept", snapshot / "exercises/concept", ignore=ignore)
    shutil.copy("config.json", snapshot)
    shutil.copytree("shared", snapshot / "shared")
    (out / "reports").mkdir()

    table = ["| Concept | Exercise | Concepts the learner knows |", "| --- | --- | --- |"]
    for c in order:
        if c in exercises:
            known = ", ".join(a for a in order if a in ancestors[c]) or "(none)"
            table.append(f"| {c} | {exercises[c]['slug']} | {known} |")
        else:
            table.append(f"| {c} | (docs only) | (no prerequisites in config.json) |")

    brief = (HERE / "brief.md").read_text()
    for key, value in {"{{OUT}}": str(out), "{{TOOL}}": str(Path(__file__).resolve()),
                       "{{REPO}}": str(repo), "{{CHAINS}}": "\n".join(table)}.items():
        brief = brief.replace(key, value)
    (out / "brief.md").write_text(brief)

    lines = ["# Batches", ""]
    batches = split(order, size)
    for i, batch in enumerate(batches, 1):
        lines += [f"## batch-{i}", ""]
        first = set.intersection(*([ancestors[c] for c in batch if c in exercises] or [set()]))
        before = [a for a in order if a in first and a not in batch]
        lines.append("Known to the learner in every concept of this batch: " + (", ".join(before) or "nothing") + ".")
        lines.append("")
        for c in batch:
            lines.append(f"- {c} ({exercises[c]['slug'] if c in exercises else 'docs only'})")
            unrelated = [d for d in batch if d != c and d in exercises and c in exercises
                         and d not in ancestors[c] and c not in ancestors[d]]
            if unrelated:
                lines.append(f"  - on another branch from: {', '.join(unrelated)}")
        lines.append("")
        (out / f"batch-{i}").mkdir()
    (out / "structure").mkdir()
    (out / "batches.md").write_text("\n".join(lines))

    taught = sum(c in exercises for c in order)
    print(f"{taught} concepts with an exercise, {len(order) - taught} docs only, "
          f"{len(batches)} batches")
    print(f"Wrote {out}/: snapshot/, brief.md, batches.md, reports/")


def run_command(command, cwd):
    """Return (exit status or None for a timeout, output)."""
    # A new session, so that a timeout also kills the test program.
    process = subprocess.Popen(command, cwd=cwd, stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT, text=True, errors="replace",
                               start_new_session=True)
    try:
        text, _ = process.communicate(timeout=TIMEOUT)
    except subprocess.TimeoutExpired:
        os.killpg(process.pid, signal.SIGKILL)
        process.communicate()
        return None, f"timed out after {TIMEOUT} seconds\n"
    return process.returncode, text


def solution_name(source):
    """The solution file named in the exercise's .meta/config.json."""
    return json.loads((source / ".meta/config.json").read_text())["files"]["solution"][0]


def build_and_run(out, slug, solution):
    """Return (exit status or None for a timeout, output)."""
    source = out.resolve() / "snapshot/exercises/concept" / slug
    if not source.is_dir():
        sys.exit(f"error: no concept exercise `{slug}` in the snapshot")
    name = solution_name(source)
    with tempfile.TemporaryDirectory() as tmp:
        shutil.copytree(source, tmp, dirs_exist_ok=True,
                        ignore=shutil.ignore_patterns(".meta", ".docs", "build"))
        shutil.copy(solution or source / name, Path(tmp) / name)
        return run_command(["make", "-B", "test=all"], tmp)


def results(text):
    """Return (planned, passing, failing, stopped) from the TAP output, or None.

    stopped is True if the run ended at a routine not yet written.
    """
    plan = re.search(r"^1\.\.(\d+)$", text, re.M)
    if not plan:
        return None
    passing = len(re.findall(r"^ok \d+ - ", text, re.M))
    failing = len(re.findall(r"^not ok [1-9]\d* - ", text, re.M))
    stopped = bool(re.search(r"^not ok 0 - Please implement your solution\.$", text, re.M))
    return int(plan.group(1)), passing, failing, stopped


def stale_shared(source, shared):
    """Return the files of shared/ that differ from the exercise's copies."""
    stale = []
    for path in sorted(p for p in shared.rglob("*") if p.is_file()):
        relative = path.relative_to(shared)
        copy = source / relative
        if not copy.is_file() or not filecmp.cmp(path, copy, shallow=False):
            stale.append(str(relative))
    return stale


def verify(out):
    bad = 0
    root = out.resolve() / "snapshot/exercises/concept"
    shared = out.resolve() / "snapshot/shared"
    for source in sorted(p for p in root.iterdir() if p.is_dir()):
        slug = source.name
        problems, notes = [], []
        status, text = build_and_run(out, slug, source / ".meta/exemplar.pas")
        result = results(text)
        if status != 0 or not result or result[1] != result[0]:
            problems.append("exemplar fails" if result else "exemplar does not compile")
        status, text = build_and_run(out, slug, None)
        result = results(text)
        if status is None:
            problems.append("stub times out")
        elif not result:
            problems.append("stub does not compile")
        else:
            planned, passing, failing, stopped = result
            if passing:
                notes.append(f"stub passes {passing} of {planned}")
            if failing:
                notes.append(f"stub fails {failing} tests before stopping")
            if not stopped:
                problems.append("stub does not stop at `Please implement your solution.`")
        stale = stale_shared(source, shared)
        if stale:
            problems.append("differs from shared/: " + ", ".join(stale))
        print(f"{slug}: {'; '.join(problems) or 'ok'}{' (' + '; '.join(notes) + ')' if notes else ''}")
        bad += bool(problems)
    print(f"\n{bad} exercises with problems")
    return 1 if bad else 0


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    p = commands.add_parser("prepare")
    p.add_argument("out", type=Path)
    p.add_argument("--batch-size", type=int, default=5)
    p = commands.add_parser("run")
    p.add_argument("out", type=Path)
    p.add_argument("exercise")
    p.add_argument("solution", type=Path, nargs="?")
    p = commands.add_parser("verify")
    p.add_argument("out", type=Path)
    args = parser.parse_args()
    if args.command == "prepare":
        if args.batch_size < 1:
            parser.error("--batch-size must be at least 1")
        prepare(args.out, args.batch_size)
        return 0
    if args.command == "run":
        status, text = build_and_run(args.out, args.exercise, args.solution)
        print(text, end="")
        return 1 if status is None else status
    return verify(args.out)


if __name__ == "__main__":
    sys.exit(main())
