# Swimlane Flowchart Skill

A reusable, agent-agnostic **skill** for generating [draw.io](https://draw.io) (`.drawio`)
swimlane flowcharts in a strict banking / microservice design system: fixed 1900×1120 canvas,
locked lane color palette, AWS icon tiles, orthogonal-only edges, a legend bar, and a built-in
layout-verification pipeline.

The full instruction set lives in **[`skill/SKILL.md`](skill/SKILL.md)**. Everything below is
just how to wire it into your AI agent of choice.

---

## Quick install (all agents)

```bash
git clone https://github.com/<you>/swimlane-flowchart-skill.git
cd swimlane-flowchart-skill
./install.sh            # symlinks the skill into every agent it detects
```

`install.sh` is idempotent — re-run it any time. Prefer a manual setup? See below.

---

## Manual setup per agent

The skill is plain Markdown, so any agent that reads project/context files can use it.

### Claude Code
Skills live in `~/.claude/skills/<name>/SKILL.md` (global) or `.claude/skills/<name>/` (per-project).
```bash
mkdir -p ~/.claude/skills/swimlane-flowchart
ln -sf "$PWD/skill/SKILL.md" ~/.claude/skills/swimlane-flowchart/SKILL.md
```
Then invoke with `/swimlane-flowchart` or just ask for a swimlane diagram — the `description`
frontmatter triggers it automatically.

### Gemini CLI
Gemini reads `GEMINI.md` (and nested `AGENTS.md`) as context. Point it at the skill:
```bash
ln -sf "$PWD/skill/SKILL.md" ./GEMINI.md     # in the repo you're working in
```
Or add to your global `~/.gemini/GEMINI.md`:
```
See ./skill/SKILL.md for the swimlane flowchart design system; obey it for any .drawio work.
```

### Codex / OpenAI Codex CLI
Codex auto-loads `AGENTS.md` from the working directory and parents. This repo ships one at the
root — copy or symlink it where you work:
```bash
ln -sf "$PWD/AGENTS.md" /path/to/your/project/AGENTS.md
```

### OpenCode
OpenCode auto-loads `AGENTS.md` from the working directory (and global rules from
`~/.config/opencode/AGENTS.md`). Symlink it:
```bash
mkdir -p ~/.config/opencode
ln -sf "$PWD/AGENTS.md" ~/.config/opencode/AGENTS.md
```

### Antigravity
Antigravity reads `AGENTS.md` for project/global rules. Link the root file:
```bash
mkdir -p ~/.antigravity
ln -sf "$PWD/AGENTS.md" ~/.antigravity/AGENTS.md
```

### Cursor / Windsurf / other agents
Any agent supporting an `AGENTS.md` or rules file: point it at `skill/SKILL.md`. The
root `AGENTS.md` already does this in one line.

---

## What you get

- **Canvas & lanes** — 1900×1120, full-width lanes summing to 1880px, pastel lane tints.
- **Shapes** — process nodes, decision diamonds, start/end terminals, success/fail boxes, sub-process containers — all with exact hex + style strings.
- **Icons** — AWS icon tiles from `diagrams.mingrammer.com`, mapped per node type.
- **Edges** — orthogonal only, 4 flow types (data/response/success/failure), masked labels.
- **Legend bar** — required, bordered, dynamically lists only shapes present.
- **Verification pipeline** — a Node.js layout validator (overlap / lane-width / out-of-bounds /
  edge-through-node checks) that must report ALL CLEAR before a diagram is considered done.

## License

MIT — see [`LICENSE`](LICENSE).
