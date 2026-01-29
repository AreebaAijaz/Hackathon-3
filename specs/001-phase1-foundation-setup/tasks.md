# Tasks: Phase 1 - Foundation & Setup

**Input**: Design documents from `/specs/001-phase1-foundation-setup/`
**Prerequisites**: plan.md (loaded), spec.md (loaded), research.md (loaded), data-model.md (loaded), contracts/ (loaded)

**Tests**: Not explicitly requested in spec. Acceptance criteria serve as manual verification.

**Organization**: Tasks are grouped by user story (US1-US4) from spec.md to enable independent implementation and testing.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3, US4)
- Include exact file paths in descriptions

## Path Conventions

- **Multi-repository**: `skills-library/` and `learnflow-app/` as sibling directories
- **Skills location**: `.claude/skills/<skill-name>/`
- **Scripts location**: `scripts/` at repository root (utilities), `.claude/skills/<skill-name>/scripts/` (skill scripts)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project directory initialization and baseline configuration

- [x] T001 Create parent project directory at D:/Hackathon-3/ for skills-library and learnflow-app
- [x] T002 [P] Initialize skills-library directory at D:/Hackathon-3/skills-library/
- [x] T003 [P] Initialize learnflow-app directory at D:/Hackathon-3/learnflow-app/

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: All tools installed and verified, repository structures complete. MUST be done before any skill work.

**CRITICAL**: No user story work can begin until this phase is complete.

### Tool Installation & Verification

- [x] T004 Verify Docker installation and daemon status by running `docker --version` and `docker ps`
- [x] T005 Install and start Minikube cluster with `minikube start --cpus=4 --memory=8192 --driver=docker`
- [x] T006 Verify kubectl connectivity by running `kubectl cluster-info`
- [x] T007 Verify Helm installation by running `helm version` and `helm repo add bitnami https://charts.bitnami.com/bitnami`
- [x] T008 [P] Verify Claude Code installation by running `claude --version`
- [x] T009 [P] Verify Goose installation by running `goose --version`

### Repository Structure

- [x] T010 Create .claude/skills/ directory and scripts/ directory in D:/Hackathon-3/skills-library/
- [x] T011 Create README.md with project description in D:/Hackathon-3/skills-library/README.md
- [x] T012 Create .gitignore with standard patterns in D:/Hackathon-3/skills-library/.gitignore
- [x] T013 [P] Create .claude/skills/ directory in D:/Hackathon-3/learnflow-app/
- [x] T014 [P] Create README.md with application description in D:/Hackathon-3/learnflow-app/README.md
- [x] T015 [P] Create .gitignore with standard patterns in D:/Hackathon-3/learnflow-app/.gitignore

### Verification Script

- [x] T016 Create verification script at D:/Hackathon-3/skills-library/scripts/verify-environment.sh that checks all 6 tools (Docker, Minikube, kubectl, Helm, Claude Code, Goose) with pass/fail output and exit code 0/1
- [x] T017 Run verify-environment.sh and confirm all 6 checks pass
- [x] T018 Commit all foundational work with agentic commit message in skills-library
- [x] T019 Commit all foundational work with agentic commit message in learnflow-app

**Checkpoint**: Foundation ready - both repos initialized, all tools verified, user story implementation can begin

---

## Phase 3: User Story 1 - Environment Verification (Priority: P1) MVP

**Goal**: Automated verification that all 6 required tools are installed and functional

**Independent Test**: Run `bash scripts/verify-environment.sh` — all 6 checks pass with green status and exit code 0

### Implementation for User Story 1

- [x] T020 [US1] Enhance verify-environment.sh at D:/Hackathon-3/skills-library/scripts/verify-environment.sh to check Docker version and daemon status with colored output
- [x] T021 [US1] Add Minikube status check (must show "Running" with 4 CPUs, 8GB RAM) to verify-environment.sh
- [x] T022 [US1] Add kubectl cluster-info check to verify-environment.sh
- [x] T023 [US1] Add Helm version check to verify-environment.sh
- [x] T024 [US1] Add Claude Code version check to verify-environment.sh
- [x] T025 [US1] Add Goose version check to verify-environment.sh
- [x] T026 [US1] Add summary section with overall PASS/FAIL status and exit code logic to verify-environment.sh
- [x] T027 [US1] Run complete verification script and validate all 6 checks pass
- [x] T028 [US1] Commit verification script with message "Claude: created environment verification script"

**Checkpoint**: Environment verification fully automated and passing

---

## Phase 4: User Story 2 - Repository Structure Setup (Priority: P2)

**Goal**: Both repositories initialized with correct structure for skills development

**Independent Test**: Verify `.claude/skills/` exists in both repos, README.md and .gitignore present, git log shows initial commits

### Implementation for User Story 2

- [x] T029 [US2] Validate skills-library directory structure matches spec (`.claude/skills/`, `scripts/`, README.md, .gitignore)
- [x] T030 [US2] Validate learnflow-app directory structure matches spec (`.claude/skills/`, README.md, .gitignore)
- [x] T031 [US2] Verify git log in skills-library shows agentic commit messages
- [x] T032 [US2] Verify git log in learnflow-app shows agentic commit messages

**Checkpoint**: Both repositories verified complete and properly structured

---

## Phase 5: User Story 3 - agents-md-gen Skill (Priority: P3)

**Goal**: Create agents-md-gen skill that autonomously generates AGENTS.md files, demonstrating token efficiency pattern

**Independent Test**: Single prompt "Generate AGENTS.md using agents-md-gen skill" produces valid AGENTS.md on both Claude Code and Goose

### Implementation for User Story 3

- [x] T033 [US3] Create skill directory at D:/Hackathon-3/skills-library/.claude/skills/agents-md-gen/scripts/
- [x] T034 [US3] Write SKILL.md (~100 tokens) with YAML frontmatter (name, version, description, requires) at D:/Hackathon-3/skills-library/.claude/skills/agents-md-gen/SKILL.md
- [x] T035 [US3] Write generate.py script that scans repo structure and produces AGENTS.md at D:/Hackathon-3/skills-library/.claude/skills/agents-md-gen/scripts/generate.py
- [x] T036 [US3] Set executable permissions on generate.py with chmod +x
- [x] T037 [US3] Write REFERENCE.md with AGENTS.md format explanation, examples, and troubleshooting at D:/Hackathon-3/skills-library/.claude/skills/agents-md-gen/REFERENCE.md
- [x] T038 [US3] Verify SKILL.md token count is ≤100 tokens
- [x] T039 [US3] Test agents-md-gen with Claude Code: single prompt "Generate AGENTS.md using agents-md-gen skill" produces valid AGENTS.md autonomously
- [ ] T040 [US3] Test agents-md-gen with Goose: same prompt produces valid AGENTS.md without modification
- [x] T041 [US3] Verify script execution consumed 0 tokens in agent context (scripts not loaded)
- [x] T042 [US3] Commit skill with message "Claude: created agents-md-gen skill with token efficiency pattern"

**Checkpoint**: First skill complete, token efficiency pattern proven, cross-agent compatibility confirmed

---

## Phase 6: User Story 4 - k8s-foundation Skill (Priority: P4)

**Goal**: Create k8s-foundation skill that autonomously checks Kubernetes cluster health, proving pattern reusability

**Independent Test**: Single prompt "Check K8s cluster health using k8s-foundation skill" returns health report on both Claude Code and Goose

### Implementation for User Story 4

- [x] T043 [US4] Create skill directory at D:/Hackathon-3/skills-library/.claude/skills/k8s-foundation/scripts/
- [x] T044 [US4] Write SKILL.md (~100 tokens) with YAML frontmatter at D:/Hackathon-3/skills-library/.claude/skills/k8s-foundation/SKILL.md
- [x] T045 [US4] Write health-check.sh script that verifies API server, nodes, and pods at D:/Hackathon-3/skills-library/.claude/skills/k8s-foundation/scripts/health-check.sh
- [x] T046 [US4] Write cluster-info.sh script that returns cluster configuration at D:/Hackathon-3/skills-library/.claude/skills/k8s-foundation/scripts/cluster-info.sh
- [x] T047 [US4] Set executable permissions on all scripts with chmod +x
- [x] T048 [US4] Write REFERENCE.md with K8s health check docs and troubleshooting at D:/Hackathon-3/skills-library/.claude/skills/k8s-foundation/REFERENCE.md
- [x] T049 [US4] Verify SKILL.md token count is ≤100 tokens
- [x] T050 [US4] Test k8s-foundation with Claude Code: single prompt returns cluster health report autonomously
- [ ] T051 [US4] Test k8s-foundation with Goose: same prompt returns cluster health report without modification
- [x] T052 [US4] Verify script execution consumed 0 tokens in agent context
- [x] T053 [US4] Commit skill with message "Claude: created k8s-foundation skill for cluster operations"

**Checkpoint**: Second skill complete, pattern reusability proven across both agents

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Final validation, documentation, and Phase 2 readiness

- [x] T054 Generate AGENTS.md in skills-library using agents-md-gen skill at D:/Hackathon-3/skills-library/AGENTS.md
- [x] T055 [P] Generate AGENTS.md in learnflow-app using agents-md-gen skill at D:/Hackathon-3/learnflow-app/AGENTS.md
- [x] T056 Run full verification suite (verify-environment.sh) and save results
- [x] T057 Document token efficiency metrics (SKILL.md token counts, script token costs, comparison vs inline approach) in D:/Hackathon-3/skills-library/docs/token-efficiency.md
- [x] T058 Create Phase 1 completion checklist at D:/Hackathon-3/skills-library/docs/phase1-completion.md
- [x] T059 Verify git history shows proper agentic commit messages in both repositories
- [x] T060 Final commit with message "Claude: completed Phase 1 foundation - all skills verified"

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup - BLOCKS all user stories
- **US1 - Environment Verification (Phase 3)**: Depends on Phase 2 (tools installed)
- **US2 - Repository Structure (Phase 4)**: Depends on Phase 2 (repos initialized)
- **US3 - agents-md-gen (Phase 5)**: Depends on Phase 4 (repos structured)
- **US4 - k8s-foundation (Phase 6)**: Depends on Phase 3 (environment verified) and Phase 5 (pattern proven)
- **Polish (Phase 7)**: Depends on all user stories complete

### User Story Dependencies

- **US1 (P1)**: Can start after Phase 2 - No dependencies on other stories
- **US2 (P2)**: Can start after Phase 2 - Parallel with US1
- **US3 (P3)**: Depends on US2 (repository structure must exist for skill storage)
- **US4 (P4)**: Depends on US1 (environment must be verified) and US3 (pattern must be proven first)

### Within Each User Story

- Directory structure before files
- SKILL.md before scripts (defines interface)
- Scripts before REFERENCE.md (implementation before docs)
- All files before testing
- Claude Code test before Goose test
- All tests pass before commit

### Parallel Opportunities

- T002 + T003: Both repo initializations can run in parallel
- T008 + T009: Claude Code and Goose verification in parallel
- T010-T012 + T013-T015: skills-library and learnflow-app structure in parallel
- T054 + T055: AGENTS.md generation in both repos in parallel
- US1 + US2 can run in parallel after Phase 2

---

## Parallel Example: Phase 2 Foundational

```bash
# Parallel: AI agent verification
Task: "Verify Claude Code installation by running claude --version"
Task: "Verify Goose installation by running goose --version"

# Parallel: learnflow-app structure (while skills-library is set up)
Task: "Create .claude/skills/ directory in learnflow-app"
Task: "Create README.md in learnflow-app"
Task: "Create .gitignore in learnflow-app"
```

## Parallel Example: User Story 3

```bash
# Sequential within story (dependencies):
Task: "Create skill directory"           # First
Task: "Write SKILL.md"                   # Then
Task: "Write generate.py script"         # Then
Task: "Write REFERENCE.md"              # Then (parallel with token check)
Task: "Verify token count"              # Then
Task: "Test with Claude Code"           # Then
Task: "Test with Goose"                 # Last
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational (CRITICAL - blocks all stories)
3. Complete Phase 3: User Story 1 - Environment Verification
4. **STOP and VALIDATE**: Run verification script independently
5. Environment confirmed ready

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add US1 (Environment Verification) → Verify independently (MVP!)
3. Add US2 (Repository Structure) → Verify independently
4. Add US3 (agents-md-gen) → Verify independently → Pattern proven!
5. Add US4 (k8s-foundation) → Verify independently → Reusability proven!
6. Each story adds value without breaking previous stories

### Single Developer Strategy

1. Complete Setup + Foundational sequentially
2. US1 + US2 in parallel (different repos/scripts)
3. US3 sequentially (depends on repos)
4. US4 sequentially (depends on pattern)
5. Polish after all stories pass

---

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Each user story is independently completable and testable
- Commit after each completed user story with agentic messages
- Stop at any checkpoint to validate story independently
- All scripts must be chmod +x before testing
- Token efficiency verification is mandatory for US3 and US4
