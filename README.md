<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/logo-dark.svg">
    <img alt="project-time" src="docs/logo-light.svg" width="480">
  </picture>
</p>

> project-time is a spec-driven development workflow for AI coding agents.
> It takes a new project or a single feature through spec, plan, build and
> wrap, stops at gates for your approval, and keeps a memory of decisions,
> discoveries and pivots in your repo. After a context reset, or a switch from
> Claude Code to Codex, type `/project-time` (`$project-time` in Codex) and
> the work picks up where it stopped.

[![Release](https://img.shields.io/github/v/release/paull78/project-time)](CHANGELOG.md)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/agent%20skills-5-blue)](#the-five-skills)
[![Install](https://img.shields.io/badge/install-npx%20skills-blue)](#install)

<p align="center">
  <img alt="A new Claude Code session in a demo repo: /project-time reads the plan and git log, picks up at step 02, writes the tests first, implements, verifies, records two memory entries and stops at the Milestone 1 gate" src="docs/demo.gif" width="860">
</p>

<p align="center"><sub>A new session in a small demo repo (wordfreq, a word counter) picks up at step 02, builds it tests first, and stops at the milestone gate. Sped up 2.5 times after the first 14 seconds.</sub></p>

## Why project-time

A long feature outlives the agent's context window. The plan sits in a chat
that's gone after a compaction, and the reasons behind last week's decision are
written nowhere. project-time puts the whole state of the work in plain files in
the repo, and gives the agent a process that keeps them up to date.

- **It survives context resets.** Progress is written to disk before and after
  every step. On resume the agent checks the plan's progress board against
  `git log` and the working tree, then continues from the exact step, or stops
  and asks when they disagree. It never discards uncommitted work.

- **You decide at the gates.** The spec comes from an interview, one question
  per message with a recommended option first, and every settled behaviour gets
  an acceptance criterion a test can check. The build starts only after you
  approve the spec, and it waits at each milestone gate until you approve it or
  ask it to run through. The workflow never pushes or merges.

- **Every step can run on its own.** Milestones are vertical slices, the first
  one a walking skeleton. Each step is a file with the tests to write first, a
  verify command and its dependencies, so a fresh session or a sub-agent in its
  own git worktree can run it from the file alone. Steps that share nothing run
  in parallel.

- **Tests decide when a step is done.** Each test is seen failing before the code is
  written, and the verify command's output is quoted in the conversation. After
  three attempts on different hypotheses, a failing step is marked blocked with
  a record of what was tried.

- **Decisions keep their reasons.** Each decision is recorded with the why and
  the options rejected. A pivot supersedes the old entry and leaves it in place,
  so you can still read the first decision and what changed it. At wrap, what
  holds beyond the feature moves up to [project memory](#memory).

## When to use it

Use it for work that takes more than one session: a new project, or a feature
with real decisions in it.

Skip it for a one-line fix, a quick question or a throwaway script, where writing
a spec and a plan would take longer than the work itself.

## How it works

```
 spec ──────▶ plan ──────▶ build ─────────▶ wrap
 interview    milestones   step by step     final gate
 Gate 0       Gate 1       gate after       recap
                           each milestone   memory moves up
                                            archive
```

Every piece of work is a **cycle**: the first build of a new project, or a
feature on its own branch. You type `/project-time` and it reads the state on
disk, then hands off to the skill that owns it. Typing it again after a reset,
a day later or in another agent picks up the same cycle.

What ends up in your repo:

```
AGENTS.md                 standing rules for any agent (a marked block, versioned)
CLAUDE.md                 imports AGENTS.md for Claude Code
.claude/settings.json     Claude Code auto-memory off, so each fact has one home
docs/
├── memory/               project memory: INDEX.md, overview.md, area files
├── current/              the active cycle
│   ├── spec.md
│   ├── plan/             INDEX.md progress board, step-NN-*.md
│   ├── memory/           cycle memory
│   └── recap.md
└── archive/              finished cycles, one folder each
```

## Memory

project-time keeps two levels of memory, both inside the repo. **Cycle** memory,
in `docs/current/memory/`, belongs to the feature being built on this branch:
the agent writes down a decision, a discovery, a pivot or an issue the moment it
happens. **Project** memory, in `docs/memory/`, holds what is true now for the
whole repo and lives in git with the code. It changes only when a cycle wraps,
which promotes the cycle entries that still matter, replaces the entries they
change and rewrites a one-page overview; the history stays in `docs/archive/`.
Project memory is merged and compacted as it grows. Every session reads the
index of both, and where they disagree the cycle wins.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/memory-dark.svg">
    <img alt="Two levels of memory. Project, in docs/memory/, covers this repo. Cycle, in docs/current/memory/, covers the feature on this branch. At wrap, the entries that still matter move up to project memory; where the two disagree, the cycle wins." src="docs/memory-light.svg" width="860">
  </picture>
</p>

The workflow keeps nothing outside the repo. What holds in every project, such
as your preferences or a lesson that isn't about this codebase, belongs to your
agent's own memory or global instructions (`~/.claude/CLAUDE.md`,
`~/.codex/AGENTS.md` and so on). The wrap ends by listing the takeaways of that
kind, and what you do with them is up to you.

## See an example

[`examples/wall-dimensions`](examples/wall-dimensions) is a short cycle for a
floor-plan editor, based on a real one and simplified to fit on a few screens.
One feature is built in five steps, and a change of mind at the final gate
supersedes a decision from the spec. The example's README follows that change
through the spec, the plan and the memory, and shows sample entries at both
memory levels.

<p align="center">
  <a href="examples/wall-dimensions"><img alt="The floor-plan editor after the example cycle: a selected wall with its clear interior dimensions" src="examples/wall-dimensions/result.png" width="640"></a>
</p>

## The five skills

| Skill | Owns |
|---|---|
| [project-time](./project-time) | Entry point. Sets the repo up on first run (`docs/`, the `AGENTS.md` block, Claude Code auto-memory off) and routes to the phase that owns the current state. |
| [project-spec](./project-spec) | The interview, the spec, Gate 0, and amend mode for changing an approved spec mid-build. |
| [project-plan](./project-plan) | Milestones, step files, parallel-safe groups, Gate 1, and update mode after a pivot. |
| [project-build](./project-build) | The step loop: resume, tests first, verify, memory checkpoint, commit. Milestone gates and parallel runs. |
| [project-wrap](./project-wrap) | Final gate, then runs on its own: recap, compact project memory, archive. Also writes interim recaps. |

## Support

The skills follow the [Agent Skills](https://agentskills.io) format, read and
write only inside the repo, and don't rely on one agent's tools. An agent needs
to load `SKILL.md` skills, read the repo's `AGENTS.md`, and run git.

| Agent | Start it with | Status |
| --- | --- | --- |
| Claude Code | `/project-time` | Tested with the scenario suite. Phases hand off through the Skill tool, so they survive compaction. |
| Codex | `$project-time` | Tested: a real session upgraded the block, built one step and committed it. |
| oh-my-pi (`omp`), Pi | `/skill:project-time` | Expected to work from their docs; not tested. They read `~/.agents/skills/` and the repo's `AGENTS.md`. |
| OpenCode | name the skill: "use the project-time skill" | Expected to work from its docs; not tested. |
| Antigravity (app and `agy`), Copilot CLI | `/project-time` | Expected to work from their docs; not tested. |
| Gemini CLI | name the skill: "use the project-time skill" | Expected to work from its docs; not tested. It doesn't load `AGENTS.md` on its own, so the skills read the block themselves. |
| Cursor | | The installer sets it up; not tested. |

Phases hand off through the agent's skill tool where it has one (in Claude Code
this survives compaction), and otherwise by reading the next skill's `SKILL.md`.
Parallel steps need sub-agents in git worktrees; without them the steps run one
by one.

Needs git (the workflow offers `git init` if the folder isn't a repo) and Node,
for `npx`.

The workflow commits at every step, so the agent must be able to write to
`.git`. Codex's default `workspace-write` sandbox keeps it read-only. Add the
repo's `.git` folder to the writable roots, for example in
`~/.codex/config.toml`:

```toml
[sandbox_workspace_write]
writable_roots = ["/path/to/your/repo/.git"]
```

If a commit is refused, the workflow stops and says so.

## Install

With the [`skills`](https://github.com/vercel-labs/skills) CLI, all five at once:

```bash
npx skills add paull78/project-time --skill '*' --global
```

To install for several agents from one shared copy:

```bash
npx skills add paull78/project-time --skill '*' -g -y --agent claude-code codex antigravity
```

The `codex` entry installs into `~/.agents/skills/`, which Pi, oh-my-pi and
several other agents also read.

Then, in any repo:

```
/project-time
```

In Codex, type `$project-time` instead; the [support table](#support) lists the
other agents.

The first run sets the repo up and starts a cycle. Later runs continue it.

### What setup changes

In the repo, committed as `project-time: setup`:

- a marked block in `AGENTS.md` (created if missing), and `@AGENTS.md` in `CLAUDE.md`;
- `docs/memory/` with an index and an empty overview;
- `"autoMemoryEnabled": false` in `.claude/settings.json`. If Claude Code's
  auto-memory folder for this repo already holds entries, setup shows them,
  proposes moving each to project memory or dropping it, and empties the folder
  once you approve. This is the only thing the workflow touches outside the
  repo, and only in Claude Code.

The workflow commits on your branch as it goes, and never pushes or merges.

### Upgrading from 1.x

Version 2 drops the third, machine-wide memory level (`~/.agents/memory/`). The
next run in a repo rewrites its `AGENTS.md` block and stops reading and writing
that folder. Nothing is deleted: the folder and the `@~/.agents/memory/INDEX.md`
line in `~/.claude/CLAUDE.md` stay as they are, so Claude Code keeps reading
what's there until you remove the line. Keep the folder as your own notes, move
what you want into your agent's global instructions, or delete it.

## Works well with

These live in [paull78/skills](https://github.com/paull78/skills) and are optional:

- the `knowledge-*` lenses (Clean Architecture, Simple Made Easy, The Pragmatic
  Programmer and others), offered in the spec's challenge round;
- `human-write-time`, which `project-wrap` follows when it writes the recap;
- `instrument-time`, suggested when a step's verify keeps failing.

## Testing the skills

[`tools/scenarios`](tools/scenarios) holds scripted runs of the workflow through
headless `claude -p`, in throwaway git repos: setup, spec, plan, build, resume,
pivot, parallel steps, wrap, a feature cycle and two branches. Each script prints
`PASS:` lines or stops at the first `FAIL:`. Runs are slow and cost tokens; the
[scenarios README](tools/scenarios/README.md) has the details.

## License

[MIT](LICENSE)
