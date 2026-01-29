# Skills Library

Reusable AI agent skills for Hackathon III - Reusable Intelligence and Cloud-Native Mastery.

## Overview

This repository contains autonomous, token-efficient skills that work across both Claude Code and Goose AI agents using the MCP Code Execution pattern.

## Structure

```
.claude/skills/           # Skill definitions
  <skill-name>/
    SKILL.md              # ~100 tokens, agent instructions
    REFERENCE.md          # On-demand context
    scripts/              # Executable scripts (0 tokens in context)
scripts/                  # Utility scripts
docs/                     # Documentation
```

## Skills

| Skill | Description | Status |
|-------|-------------|--------|
| agents-md-gen | Generate AGENTS.md documentation | In Progress |
| k8s-foundation | Kubernetes cluster health and operations | In Progress |

## Token Efficiency Pattern

- **SKILL.md**: ~100 tokens (agent reads this)
- **scripts/**: 0 tokens (agent executes, never loads)
- **REFERENCE.md**: On-demand (loaded only when needed)

## Usage

```
# Claude Code
"Generate AGENTS.md using agents-md-gen skill"

# Goose
"Generate AGENTS.md using agents-md-gen skill"
```
