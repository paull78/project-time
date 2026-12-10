# Changelog

## 2.0.0 · 2026-12-10

- Memory has two levels, cycle and project, both inside the repo. The machine-wide general level (`~/.agents/memory/`) is gone: sandboxed agents couldn't write to it, and only Claude Code was set up to read it. The wrap now lists the takeaways that hold beyond the repo and leaves them to you and your agent's own memory.
- The workflow writes nothing outside the repo. Setup no longer creates `~/.agents/memory/` or adds a line to `~/.claude/CLAUDE.md`. The one exception is moving old Claude Code auto-memory entries into project memory, with your approval.
- Upgrading: nothing is deleted. Your `~/.agents/memory/` folder and the import line in `~/.claude/CLAUDE.md` stay until you remove them.
- The skills no longer assume one agent. They say "invoke the skill" where they said `/project-time`, hand off through whatever skill mechanism the agent has, read the `AGENTS.md` block themselves when the agent didn't load it, and run parallel steps only where sub-agents and worktrees exist.
- Rules that used to sit in the author's general memory are now in the skills: open issues in one `issues.md` reviewed at every gate, a name next to every ID, what "build straight through" means at gates, a hands-on run and static checks in the build, worktrees that start from the cycle branch, and a recommended challenge round.
- When a sandbox refuses a commit, the workflow stops and tells you what to allow.
- The `AGENTS.md` block is at v6. Setup upgrades a v5 block in place.
- Tested with the scenario suite on Claude Code, and with one real session on Codex (block upgrade, a refused commit, one build step). Other agents are expected to work from their docs and are not tested.

## 1.1.1 · 2026-11-02

- The spec's challenge round can test a design against the repo's own architecture or a principle the user names, as well as the `knowledge-*` lenses. It takes the opposing side and stays on a point until the answer is clear.
- A recommended answer in the spec interview now says so when confidence in it is low.

## 1.1.0 · 2026-10-27

- After the final gate, the wrap runs without questions and reports what it moved. It asks only when a cycle pin could be for the repo or for this cycle, or when a new general line would contradict an existing one.
- General memory is frugal: only a big lesson that is general, proven, undisputed and new gets there, so most cycles add nothing. A narrow fact about a tool or library stays in project memory, and a merge adds only the new source to an existing line.
- Memory stays compact. Project memory keeps what is true now, with a promoted entry replacing the one it changes and the history left in `docs/archive/`. General memory stays under about 30 lessons and 10 pins: every wrap compacts a file over its limit, merging repeats and dropping lessons that only fit one repo, after saving a `.bak` copy for undo.
- The `AGENTS.md` block is at v5. Setup upgrades a v4 block in place.

## 1.0.0 · 2026-10-21

First release as its own repository. The skills were developed in [paull78/skills](https://github.com/paull78/skills) until now.

- Memory has three levels: cycle (`docs/current/memory/`), project (`docs/memory/`) and general (`~/.agents/memory/`, machine-wide). At wrap, lessons and standing rules that hold in every project are proposed for the general level one at a time. `~/.claude/CLAUDE.md` imports the general index, so Claude Code reads it in every session.
- Claude Code's per-folder auto-memory is turned off in a project-time repo, and setup offers a home for anything it already holds. Each fact has one place.
- The `AGENTS.md` block is at v4. Setup replaces an older block in place.
- The entry skill keeps its file templates in `project-time/templates.md` and reads them only when setup writes a file.
- Tested with the scenario suite on Claude Code, and one build step on Codex.
- A short example cycle in [`examples/wall-dimensions`](examples/wall-dimensions).

## Before 1.0.0

- 2026-10-19 · `AGENTS.md` block v3: repo memory goes to `docs/`, not to the agent's own memory folder.
- 2026-10-01 · Agents without a Skill tool (Codex and others) hand off between phases by reading the next skill's `SKILL.md`.
- 2026-09-29 · The five skills: `project-time`, `project-spec`, `project-plan`, `project-build` and `project-wrap`, made consistent with each other.
