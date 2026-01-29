# Implementation Plan: Phase 1 - Foundation & Setup

**Branch**: `001-phase1-foundation-setup` | **Date**: 2026-01-28 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/001-phase1-foundation-setup/spec.md`

## Summary

Establish a fully functional development environment and create two foundational skills (agents-md-gen and k8s-foundation) that demonstrate the MCP Code Execution pattern. This phase proves that Skills work autonomously across both Claude Code and Goose agents, validating the token efficiency approach before scaling to more complex phases.

**Technical Approach**: Sequential validation - each component verified working before proceeding to next. Environment → Repositories → First Skill → Second Skill → Integration Tests.

## Technical Context

**Language/Version**: Bash 5.x (verification scripts), Python 3.11+ (skill scripts)
**Primary Dependencies**: Docker, Minikube 1.32+, kubectl 1.28+, Helm 3.x, Claude Code CLI, Goose CLI
**Storage**: File system only (no database for Phase 1)
**Testing**: Manual verification scripts, cross-agent testing (Claude Code + Goose)
**Target Platform**: WSL2 on Windows, native Linux/macOS
**Project Type**: Multi-repository (skills-library + learnflow-app)
**Performance Goals**: Skill execution <30 seconds, SKILL.md <100 tokens
**Constraints**: No direct MCP integration in agent configs, must work on WSL
**Scale/Scope**: 2 repositories, 2 skills, 6 tool verifications

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Requirement | Phase 1 Compliance |
|-----------|-------------|-------------------|
| I. Skills as Product | Autonomous, token-efficient, cross-agent | ✅ Both skills designed for single-prompt autonomy |
| II. Token Efficiency | SKILL.md ~100 tokens, scripts 0 tokens | ✅ Structure enforced in skill design |
| III. Cross-Agent Compatibility | Works on Claude Code AND Goose | ✅ Verification on both agents required |
| IV. Agentic Autonomy | Single prompt to deployment | ✅ No interactive prompts in skill design |
| V. AAIF Standards | SKILL.md + scripts/ + REFERENCE.md | ✅ Directory structure follows standard |
| VI. Documentation Completeness | All code via Skills, complete audit trail | ✅ PHRs capture interactions |

**Gate Status**: ✅ PASS - No violations detected

## Project Structure

### Documentation (this feature)

```text
specs/001-phase1-foundation-setup/
├── plan.md              # This file
├── research.md          # Phase 0: Architecture decisions
├── data-model.md        # Phase 1: Entity definitions
├── quickstart.md        # Phase 1: Getting started guide
├── contracts/           # Phase 1: Script interfaces
│   ├── verify-tools.contract.md
│   ├── agents-md-gen.contract.md
│   └── k8s-foundation.contract.md
└── tasks.md             # Phase 2: Implementation tasks
```

### Source Code (repository structure)

```text
# skills-library repository
skills-library/
├── .claude/
│   └── skills/
│       ├── agents-md-gen/
│       │   ├── SKILL.md          # ~100 tokens
│       │   ├── REFERENCE.md      # On-demand context
│       │   └── scripts/
│       │       └── generate.py   # AGENTS.md generator
│       └── k8s-foundation/
│           ├── SKILL.md          # ~100 tokens
│           ├── REFERENCE.md      # On-demand context
│           └── scripts/
│               ├── health-check.sh
│               └── cluster-info.sh
├── scripts/
│   └── verify-environment.sh     # 6-tool verification
├── README.md
├── AGENTS.md                     # Auto-generated
└── .gitignore

# learnflow-app repository
learnflow-app/
├── .claude/
│   └── skills/                   # Empty, for future skills
├── README.md
├── AGENTS.md                     # Auto-generated
└── .gitignore
```

**Structure Decision**: Multi-repository setup with shared skill patterns. skills-library is the primary skill development repo; learnflow-app receives skills for deployment.

## Complexity Tracking

> No violations requiring justification.

## Architecture Decisions

### AD-001: Directory Structure (.claude/skills/)

**Decision**: Use `.claude/skills/<skill-name>/` as the skill location
**Rationale**:
- `.claude/` prefix signals AI-agent-specific tooling
- Consistent with Claude Code conventions
- Hidden directory keeps repository root clean
- Path is predictable for both agents

**Alternatives Rejected**:
- `skills/` at root: Conflicts with potential source directories
- `.agents/skills/`: Less recognizable, no established convention
- `lib/skills/`: Implies library code, not agent tooling

### AD-002: Script Language Selection

**Decision**: Use Python for generation scripts, Bash for system commands
**Rationale**:
- Python: Better for text generation, JSON handling, complex logic
- Bash: Native for system commands (kubectl, docker, helm)
- Both available in all target environments (WSL, Linux, macOS)
- No compilation required, immediate execution

**Alternatives Rejected**:
- All Bash: Harder to maintain complex generation logic
- All Python: Overkill for simple system commands
- Node.js: Additional runtime dependency

### AD-003: YAML Frontmatter in SKILL.md

**Decision**: Require YAML frontmatter with skill metadata
**Rationale**:
- Machine-parseable metadata (name, version, author)
- Enables skill discovery and cataloging
- Follows documentation standards (similar to Jekyll, Hugo)
- Agents can extract metadata without reading full content

**Format**:
```yaml
---
name: skill-name
version: 1.0.0
author: agent-name
description: Brief description
requires: [dependency1, dependency2]
---
```

### AD-004: Verification Approach

**Decision**: Automated verification script with colored output
**Rationale**:
- Consistent, repeatable checks
- Immediate feedback on failures
- Exit codes enable scripting
- Human-readable output for debugging

**Alternatives Rejected**:
- Manual checks: Error-prone, not reproducible
- CI-only verification: Delays feedback loop
- Agent-driven verification: Consumes tokens unnecessarily

### AD-005: Kubernetes Distribution Selection

**Decision**: Minikube with Docker driver
**Rationale**:
- Best Windows/WSL2 compatibility
- Docker driver avoids VM overhead
- Familiar to most developers
- Good resource control (--cpus, --memory flags)

**Alternatives Rejected**:
- Kind: More complex networking, less intuitive
- K3s: Lighter but less feature-complete
- Docker Desktop Kubernetes: Inconsistent behavior across platforms

## Implementation Phases

### Phase 1: Environment Setup
1. Verify/install Docker
2. Verify/install Minikube
3. Start Minikube cluster (4 CPUs, 8GB RAM)
4. Verify kubectl connectivity
5. Verify/install Helm
6. Verify Claude Code authentication
7. Verify Goose authentication
8. Create verification script

### Phase 2: Repository Structure
1. Create skills-library directory
2. Initialize git repository
3. Create .claude/skills/ structure
4. Create README.md and .gitignore
5. Repeat for learnflow-app
6. Initial commits with agentic workflow messages

### Phase 3: agents-md-gen Skill
1. Create skill directory structure
2. Write SKILL.md (~100 tokens)
3. Write REFERENCE.md
4. Implement generate.py script
5. Test with Claude Code
6. Test with Goose
7. Verify token efficiency

### Phase 4: k8s-foundation Skill
1. Create skill directory structure
2. Write SKILL.md (~100 tokens)
3. Write REFERENCE.md
4. Implement health-check.sh
5. Implement cluster-info.sh
6. Test with Claude Code
7. Test with Goose
8. Verify token efficiency

### Phase 5: Integration & Documentation
1. Run full verification suite
2. Generate AGENTS.md in both repos
3. Document token efficiency metrics
4. Create Phase 1 completion checklist
5. Commit all changes with proper messages

## Risk Mitigation

| Risk | Mitigation |
|------|------------|
| Docker not running on WSL | Verification script checks Docker daemon, provides WSL-specific fix instructions |
| Minikube resource constraints | Clear error messages with resource requirements |
| Cross-agent incompatibility | Test on both agents before marking complete |
| Token count exceeds target | Review and refactor SKILL.md content |
