# Feature Specification: Phase 1 - Foundation & Setup

**Feature Branch**: `001-phase1-foundation-setup`
**Created**: 2026-01-28
**Status**: Draft
**Input**: User description: "Phase 1: Foundation & Setup for Hackathon III - Environment setup + foundational skills for autonomous AI agents"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Environment Verification (Priority: P1)

As a developer starting Hackathon III, I need to verify that all required tools are installed and properly configured so that I can begin building Skills-based agentic infrastructure.

**Why this priority**: Without a verified environment, no other work can proceed. This is the foundation for all subsequent phases.

**Independent Test**: Can be fully tested by running a verification script that checks all 6 tool installations and delivers confirmation of readiness.

**Acceptance Scenarios**:

1. **Given** a fresh development environment, **When** I run `docker --version`, **Then** Docker version information is displayed (not an error)
2. **Given** Docker is running, **When** I run `minikube status`, **Then** the output shows "Running" status with 4 CPUs and 8GB RAM configured
3. **Given** Minikube is running, **When** I run `kubectl cluster-info`, **Then** cluster endpoint information is displayed
4. **Given** a configured environment, **When** I run `helm version`, **Then** Helm version information is displayed
5. **Given** Claude Code installed, **When** I run `claude --version`, **Then** Claude Code version is displayed
6. **Given** Goose installed, **When** I run `goose --version`, **Then** Goose version is displayed
7. **Given** all tools installed, **When** I run the verification script, **Then** all 6 checks pass with green status

---

### User Story 2 - Repository Structure Setup (Priority: P2)

As a developer, I need both project repositories initialized with the correct directory structure so that Skills can be stored and executed properly.

**Why this priority**: Repository structure is required before Skills can be created. Depends on environment being verified first.

**Independent Test**: Can be fully tested by checking directory structure and git status in both repositories.

**Acceptance Scenarios**:

1. **Given** a working environment, **When** I initialize skills-library repository, **Then** git is initialized with a main/master branch
2. **Given** skills-library exists, **When** I check directory structure, **Then** `.claude/skills/` directory exists
3. **Given** skills-library exists, **When** I check root directory, **Then** README.md and .gitignore files exist
4. **Given** a working environment, **When** I initialize learnflow-app repository, **Then** git is initialized with a main/master branch
5. **Given** learnflow-app exists, **When** I check directory structure, **Then** `.claude/skills/` directory exists
6. **Given** learnflow-app exists, **When** I check root directory, **Then** README.md and .gitignore files exist

---

### User Story 3 - agents-md-gen Skill Creation (Priority: P3)

As an AI agent (Claude Code or Goose), I need an agents-md-gen skill that autonomously generates AGENTS.md files so that repositories are properly documented per AAIF standards.

**Why this priority**: This is a foundational skill that demonstrates the MCP Code Execution pattern. Depends on repository structure being ready.

**Independent Test**: Can be fully tested by invoking the skill with a single prompt and verifying AGENTS.md is generated.

**Acceptance Scenarios**:

1. **Given** skills-library repository, **When** I navigate to `.claude/skills/agents-md-gen/`, **Then** SKILL.md, REFERENCE.md, and scripts/ directory exist
2. **Given** agents-md-gen skill exists, **When** I count tokens in SKILL.md, **Then** it contains approximately 100 tokens or fewer
3. **Given** Claude Code is active, **When** I prompt "generate AGENTS.md using agents-md-gen skill", **Then** AGENTS.md is created autonomously
4. **Given** Goose is active, **When** I prompt "generate AGENTS.md using agents-md-gen skill", **Then** AGENTS.md is created autonomously
5. **Given** skill execution completes, **When** I check conversation context, **Then** scripts did not load into context (0 tokens consumed by scripts)

---

### User Story 4 - k8s-foundation Skill Creation (Priority: P4)

As an AI agent (Claude Code or Goose), I need a k8s-foundation skill that autonomously checks Kubernetes cluster health so that infrastructure readiness can be verified.

**Why this priority**: This skill demonstrates cross-platform compatibility and Kubernetes integration. Depends on repository structure and environment.

**Independent Test**: Can be fully tested by invoking the skill with a single prompt and verifying cluster health report is returned.

**Acceptance Scenarios**:

1. **Given** skills-library repository, **When** I navigate to `.claude/skills/k8s-foundation/`, **Then** SKILL.md, REFERENCE.md, and scripts/ directory exist
2. **Given** k8s-foundation skill exists, **When** I count tokens in SKILL.md, **Then** it contains approximately 100 tokens or fewer
3. **Given** Claude Code is active, **When** I prompt "check K8s cluster health using k8s-foundation skill", **Then** cluster health report is returned autonomously
4. **Given** Goose is active, **When** I prompt "check K8s cluster health using k8s-foundation skill", **Then** cluster health report is returned autonomously
5. **Given** skill execution completes, **When** I check conversation context, **Then** scripts did not load into context (0 tokens consumed by scripts)

---

### Edge Cases

- What happens when Docker is installed but not running? The verification script reports Docker as failed with actionable error message.
- What happens when Minikube cluster has insufficient resources? The verification script warns about resource constraints and suggests fix.
- What happens when a skill script fails mid-execution? The agent receives a clear error message from stderr and can report it to the user.
- What happens when network connectivity is lost during skill execution? Scripts fail gracefully with timeout errors.
- What happens when .gitignore already exists with conflicting patterns? The setup preserves existing patterns and appends new ones.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Verification script MUST check all 6 tools (Docker, Minikube, kubectl, Helm, Claude Code, Goose) and report pass/fail status for each
- **FR-002**: Verification script MUST return exit code 0 only when all checks pass
- **FR-003**: Repository initialization MUST create `.claude/skills/` directory structure in both skills-library and learnflow-app
- **FR-004**: Repository initialization MUST create README.md with project description and .gitignore with appropriate patterns
- **FR-005**: Each skill MUST have SKILL.md (~100 tokens), REFERENCE.md (on-demand), and scripts/ directory
- **FR-006**: Skill scripts MUST be executable (chmod +x applied to all .sh files)
- **FR-007**: SKILL.md files MUST include YAML frontmatter with skill metadata
- **FR-008**: Skills MUST execute autonomously from a single prompt without requiring follow-up interaction
- **FR-009**: Skills MUST work identically on both Claude Code and Goose without modification
- **FR-010**: Scripts MUST execute via MCP code execution and NOT load into agent conversation context
- **FR-011**: Minikube cluster MUST be configured with --cpus=4 --memory=8192 --driver=docker
- **FR-012**: All git commit messages MUST reflect agentic workflow (e.g., "Claude: deployed X using Y skill")

### Key Entities

- **Skill**: A reusable, autonomous capability consisting of SKILL.md (instructions), REFERENCE.md (context), and scripts/ (executable code)
- **Repository**: A git-initialized project containing Skills and supporting infrastructure (skills-library or learnflow-app)
- **Verification Script**: A bash script that checks tool installation status and reports results
- **Agent**: An AI assistant (Claude Code or Goose) that can read Skills and execute scripts

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 6 tool verification checks pass on first run after setup
- **SC-002**: Both repositories (skills-library, learnflow-app) are initialized within 15 minutes of starting setup
- **SC-003**: agents-md-gen skill generates valid AGENTS.md from single prompt in under 30 seconds
- **SC-004**: k8s-foundation skill returns cluster health report from single prompt in under 30 seconds
- **SC-005**: SKILL.md files contain 100 tokens or fewer each (measurable via token counter)
- **SC-006**: Script execution consumes 0 tokens in agent conversation context
- **SC-007**: Both skills work on Claude Code and Goose without code modification
- **SC-008**: Git commit history shows agentic workflow patterns in 100% of commits made by agents

## Assumptions

- WSL is properly configured on Windows systems with access to Docker
- User has administrative permissions to install software if needed
- Network connectivity is available for downloading dependencies
- User has Anthropic API access for Claude Code authentication
- User has Block API access for Goose authentication
- Minikube will use Docker driver (not hyperkit, virtualbox, etc.)
- Standard bash shell available in WSL environment

## Out of Scope

- Infrastructure skills (Phase 2)
- Backend microservices (Phase 3)
- Frontend application (Phase 4)
- CI/CD pipeline setup
- Production deployment configuration
- Multi-cluster Kubernetes setup
- Custom MCP server development
