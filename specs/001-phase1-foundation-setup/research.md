# Research: Phase 1 - Foundation & Setup

**Branch**: `001-phase1-foundation-setup`
**Date**: 2026-01-28
**Status**: Complete

## Research Questions Resolved

### RQ-001: Optimal Directory Structure for Skills

**Question**: Where should skills be stored to maximize discoverability and agent compatibility?

**Decision**: `.claude/skills/<skill-name>/`

**Rationale**:
- The `.claude/` prefix is already used by Claude Code for configuration
- Hidden directories (dot-prefix) keep project root clean
- Consistent path enables predictable skill discovery
- Both Claude Code and Goose can access this path without special configuration

**Research Sources**:
- Claude Code documentation conventions
- AAIF skill structure recommendations
- Common agentic tooling patterns

### RQ-002: Script Language for Maximum Compatibility

**Question**: What scripting languages ensure cross-platform, cross-agent compatibility?

**Decision**: Python 3.11+ for generation tasks, Bash 5.x for system operations

**Rationale**:
- **Python**: Pre-installed on most systems, excellent for text processing, JSON handling, and complex logic
- **Bash**: Universal on Unix-like systems (including WSL), native for system commands
- Both are interpreted (no compilation step)
- Both have predictable execution paths in WSL, Linux, and macOS

**Alternatives Evaluated**:
| Language | Pros | Cons | Decision |
|----------|------|------|----------|
| Python only | Single language, powerful | Verbose for simple commands | Partial use |
| Bash only | Native, fast | Complex string manipulation | Partial use |
| Node.js | Modern, async | Extra runtime dependency | Rejected |
| PowerShell | Windows native | Poor Linux/macOS support | Rejected |

### RQ-003: Token Efficiency Measurement

**Question**: How do we measure and verify token efficiency?

**Decision**: Compare context window usage before/after skill execution

**Measurement Approach**:
1. **SKILL.md Token Count**: Use OpenAI tokenizer or Claude's token counter
2. **Script Token Cost**: Should be 0 (scripts execute, don't load)
3. **Total Conversation Impact**: Measure context growth during skill execution

**Target Metrics**:
- SKILL.md: ≤100 tokens
- Scripts: 0 tokens in context
- REFERENCE.md: Loaded only on-demand (typically 0 tokens)
- Overall reduction: 80-98% vs traditional inline code approach

### RQ-004: Cross-Agent Compatibility Requirements

**Question**: What technical requirements ensure skills work on both Claude Code and Goose?

**Decision**: Standardize on universal interfaces

**Requirements Identified**:
1. **No MCP Server Integration**: Skills cannot require agent-specific MCP configurations
2. **Standard I/O**: Scripts use stdin/stdout/stderr exclusively
3. **Exit Codes**: 0 for success, non-zero for failure
4. **Error Messages**: Human-readable, actionable error text to stderr
5. **No Agent-Specific APIs**: Avoid Claude-only or Goose-only features in scripts

**Verification Process**:
- Test each skill on Claude Code first
- Test same skill on Goose without modification
- If modification required, skill fails cross-agent test

### RQ-005: Minikube vs Alternatives

**Question**: Which Kubernetes distribution is best for development?

**Decision**: Minikube with Docker driver

**Comparison**:
| Distribution | WSL2 Support | Resource Control | Ease of Use | Decision |
|--------------|--------------|------------------|-------------|----------|
| Minikube | Excellent | --cpus, --memory | High | Selected |
| Kind | Good | Limited | Medium | Rejected |
| K3s | Good | Manual | Medium | Rejected |
| Docker Desktop K8s | Variable | Limited | High | Rejected |

**Rationale**:
- Minikube has the best documentation for WSL2
- Docker driver eliminates VM overhead
- Resource flags (--cpus=4, --memory=8192) provide precise control
- Familiar to most Kubernetes developers

### RQ-006: YAML Frontmatter Format

**Question**: What metadata should SKILL.md frontmatter contain?

**Decision**: Minimal but complete metadata

**Required Fields**:
```yaml
---
name: skill-name           # Unique identifier
version: 1.0.0             # Semantic version
description: Brief text    # One-line description
requires: []               # Dependencies (tools, other skills)
---
```

**Optional Fields**:
```yaml
author: agent-name         # Creator attribution
tags: [category, type]     # Discovery tags
platform: [wsl, linux]     # Platform requirements
```

**Rationale**:
- Minimal required fields reduce SKILL.md token count
- Optional fields enable richer catalogs without mandate
- Format consistent with Hugo, Jekyll, and other static site generators

## Technology Stack Summary

| Component | Technology | Version | Purpose |
|-----------|------------|---------|---------|
| Container Runtime | Docker | Latest | Container execution |
| Kubernetes | Minikube | 1.32+ | Local K8s cluster |
| K8s CLI | kubectl | 1.28+ | Cluster management |
| Package Manager | Helm | 3.x | K8s application deployment |
| AI Agent 1 | Claude Code | Latest | Primary development agent |
| AI Agent 2 | Goose | Latest | Cross-agent verification |
| Script Language 1 | Python | 3.11+ | Generation scripts |
| Script Language 2 | Bash | 5.x | System scripts |

## Best Practices Identified

### Skill Development

1. **Start with SKILL.md**: Write instructions first, then implement scripts
2. **Token Budget**: Always verify SKILL.md stays under 100 tokens
3. **Test Early**: Verify skill works before adding complexity
4. **Document Errors**: Scripts must provide actionable error messages

### Repository Structure

1. **Consistent Naming**: Use lowercase-hyphenated skill names
2. **Isolated Skills**: Each skill in its own directory, no shared state
3. **Clear Separation**: SKILL.md for agents, scripts for execution

### Cross-Agent Testing

1. **Claude First**: Develop and test with Claude Code
2. **Goose Second**: Verify unchanged skill works
3. **Document Differences**: If behavior differs, investigate and fix
