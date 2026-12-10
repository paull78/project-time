# project-time templates

Read by `project-time` setup and cycle start. Copy each one as is, filling the `<placeholders>`.

## AGENTS.md block (v6)

```markdown
<!-- project-time:start v6 -->
## Project workflow (project-time)

This repo runs the project-time workflow. Its state lives in `docs/`: the files are the source of truth, the conversation is scratch. The workflow reads and writes only inside this repo, so it runs the same in any agent.

**Memory has two levels.** Each has an `INDEX.md` (`## Pinned`, then one line per area) and area files.

| Level | Where | Holds | Changed |
|---|---|---|---|
| cycle | `docs/current/memory/` | the feature being built on this branch | as things happen |
| project | `docs/memory/` | what is true now for this repo: code, product, working rules, this machine's setup | only by `project-wrap` (and setup, moving old auto-memory in) |

The rest of `docs/`: `docs/current/` is the active cycle (`spec.md`, `plan/INDEX.md` with `plan/step-NN-*.md`, `memory/`); `docs/archive/<date>-<slug>/` holds finished cycles.

**Session start.** Read `docs/memory/INDEX.md`. If `docs/current/` exists, also read `docs/current/memory/INDEX.md` and `docs/current/plan/INDEX.md`. Open area files only when they relate to the work at hand. Where the two levels disagree, the cycle wins. Pins from both apply.

**Recording.** Write to the cycle level as soon as it happens, before moving on:
- a decision (with the why and the rejected options), a discovery, a pivot, an issue;
- anything the user asks to pin or remember: a one-liner under `## Pinned` in the cycle INDEX, as `- <slug>.<NN> · <the rule>`. With no active cycle, a pin waits for the next cycle: say so.

What holds beyond this repo (a preference of the user, a lesson for every project) is outside the workflow. It belongs in your agent's own global memory or instructions: use that if you have it, otherwise give the user the line to keep.

Entries go in area files by topic, each area listed in one line in the INDEX:

    ### <slug>.<NN> · <decision|discovery|pivot|issue> · <YYYY-MM-DD> · <phase or step>
    <the fact>
    **Why:** <reason; rejected options>

An issue that isn't fixed on the spot goes in one cycle area file, `issues.md`, one entry each. It is reviewed at every gate, where a fixed one gets `Fixed: <date> · <how>` appended. At wrap the ones still open go to the recap and, if they outlive the cycle, to project memory.

NN is the highest number in the cycle plus one, pins included. Never delete a cycle entry. A pivot adds a new entry marked `Supersedes <id>` and appends `Superseded by <id>` to the old one. If the old one is in project memory, add `- <old> → <new> · <one line>` under `## Overrides` in the cycle INDEX instead.

**Flowing up.** At wrap, the cycle entries that still matter are promoted to project memory, which keeps only what is true now: a promoted entry replaces the one it changes, and the history stays in `docs/archive/`. Project memory is merged and compacted as entries arrive, so it stays small.

**Claude Code auto-memory is off** in this repo (`.claude/settings.json`): what is worth keeping about this repo goes to one of the two levels.

**Commits.** The workflow commits at setup, cycle start, gates, each finished build step, spec amendments, plan updates, parallel-run start and record, interim recaps, and wrap, each with only the files that step touched. Messages start with `<slug>:` or `<slug> step NN:`. Never push, and never merge a feature branch into the default branch. If a commit is refused (a sandbox that keeps `.git` read-only), stop and tell the user: resuming relies on the commits.

**Names with IDs.** In a message to the user, never a bare step, milestone or memory ID: pair it with its name, as in `step 05 (guide fit guard)`.

**Straight through.** When the user says to build without stopping, that is the yes at every gate, Gate 0 included. Still run each gate's checks and its hands-on run, take your recommended option where you would have asked, and at the end list those choices and anything that would widen the scope.

**Sub-agents** never write under `docs/`. They report back; the main agent records.

**To continue work,** invoke the `project-time` skill (`/project-time`, or your agent's form of it).
<!-- project-time:end -->
```

## docs/memory/INDEX.md

```markdown
# Memory: project

Durable project memory: what is true now. Changed only when a cycle wraps; the history is in `docs/archive/`.

## Pinned

## Areas
- overview.md · what the system is, its main parts, where things live
```

## docs/memory/overview.md

```markdown
# Overview

What the system is, its main parts and where they live, how to run and test it. Rewritten at every wrap; empty until the first cycle wraps.
```

## docs/current/spec.md

```markdown
# Spec: <slug>

Cycle: <slug> · Type: <project|feature> · Branch: <branch> · Status: draft

## Open questions
- Everything: the interview has not started.
```

## docs/current/memory/INDEX.md

```markdown
# Memory: <slug> (cycle)

## Pinned

## Overrides

## Areas
```
