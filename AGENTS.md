# Swimlane Flowchart Skill — Agent Instructions

This repository defines a reusable **swimlane flowchart design system** for generating
draw.io (`.drawio`) diagrams in a strict banking / microservice style.

**Any agent that reads this file:** when the user asks you to create, edit, or restyle a
swimlane / workflow / architecture diagram in draw.io, load and obey
[`skill/SKILL.md`](skill/SKILL.md) in full. It is the single source of truth for canvas
size, lane colors, shape styles, AWS icon tiles, orthogonal edge routing, the legend bar,
and the **required** layout-verification pipeline (run it before reporting done).

Do not deviate from the palette, fonts (Helvetica only), or the "What NOT to do" list.
