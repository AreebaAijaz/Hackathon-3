---
name: agents-md-gen
version: 1.0.0
description: Generate AGENTS.md from repository structure
requires: [python]
---

# agents-md-gen

Generate an AGENTS.md file documenting available skills and project conventions.

## Usage

Execute the generation script from the repository root:

```bash
python .claude/skills/agents-md-gen/scripts/generate.py
```

The script scans `.claude/skills/` for skill directories and writes `AGENTS.md` to the repository root.

## On Error

Read REFERENCE.md for troubleshooting and format details.
