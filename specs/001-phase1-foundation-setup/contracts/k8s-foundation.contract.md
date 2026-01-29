# Contract: k8s-foundation Skill

**Type**: Skill (SKILL.md + scripts/)
**Location**: `.claude/skills/k8s-foundation/`

## Purpose

Provide Kubernetes cluster health checks and foundational operations for AI agents.

## Skill Structure

```
k8s-foundation/
├── SKILL.md           # ~100 tokens, agent instructions
├── REFERENCE.md       # Extended K8s context if needed
└── scripts/
    ├── health-check.sh    # Cluster health verification
    └── cluster-info.sh    # Detailed cluster information
```

## SKILL.md Interface

### Frontmatter (YAML)

```yaml
---
name: k8s-foundation
version: 1.0.0
description: Kubernetes cluster health and operations
requires: [kubectl, helm]
---
```

### Instructions (~100 tokens target)

```markdown
# k8s-foundation

Kubernetes cluster health checks and operations.

## Commands

### Health Check
Execute: `bash .claude/skills/k8s-foundation/scripts/health-check.sh`
Returns: Cluster health status (HEALTHY/DEGRADED/UNHEALTHY)

### Cluster Info
Execute: `bash .claude/skills/k8s-foundation/scripts/cluster-info.sh`
Returns: Detailed cluster configuration

## On Error
Ensure Minikube is running: `minikube status`
```

## Script Interface: health-check.sh

### Invocation

```bash
bash .claude/skills/k8s-foundation/scripts/health-check.sh [--json]
```

### Arguments

| Argument | Required | Description |
|----------|----------|-------------|
| `--json` | No | Output results in JSON format |

### Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Cluster healthy |
| 1 | Cluster degraded (some issues) |
| 2 | Cluster unhealthy (critical issues) |
| 3 | Cannot connect to cluster |

### Output (Human-Readable)

```
╔════════════════════════════════════════════╗
║       Kubernetes Cluster Health            ║
╠════════════════════════════════════════════╣
║ Cluster:     minikube                      ║
║ Status:      HEALTHY                       ║
║ API Server:  ✅ Responding                 ║
║ etcd:        ✅ Healthy                    ║
║ Scheduler:   ✅ Healthy                    ║
║ Controller:  ✅ Healthy                    ║
╠════════════════════════════════════════════╣
║ Nodes:       1/1 Ready                     ║
║ Pods:        12/12 Running (kube-system)   ║
║ Resources:   CPU 45%, Memory 62%           ║
╚════════════════════════════════════════════╝
```

### Output (JSON)

```json
{
  "timestamp": "2026-01-28T12:00:00Z",
  "cluster_name": "minikube",
  "status": "HEALTHY",
  "components": {
    "api_server": {"status": "healthy", "latency_ms": 12},
    "etcd": {"status": "healthy"},
    "scheduler": {"status": "healthy"},
    "controller_manager": {"status": "healthy"}
  },
  "nodes": {
    "total": 1,
    "ready": 1,
    "not_ready": 0
  },
  "pods": {
    "namespace": "kube-system",
    "total": 12,
    "running": 12,
    "pending": 0,
    "failed": 0
  },
  "resources": {
    "cpu_percent": 45,
    "memory_percent": 62
  }
}
```

## Script Interface: cluster-info.sh

### Invocation

```bash
bash .claude/skills/k8s-foundation/scripts/cluster-info.sh [--json]
```

### Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Information retrieved successfully |
| 1 | Partial information (some commands failed) |
| 2 | Cannot connect to cluster |

### Output (Human-Readable)

```
╔════════════════════════════════════════════╗
║       Kubernetes Cluster Information       ║
╠════════════════════════════════════════════╣
║ Context:     minikube                      ║
║ Server:      https://192.168.49.2:8443     ║
║ Version:     v1.28.4                       ║
╠════════════════════════════════════════════╣
║ Node: minikube                             ║
║   OS:        Ubuntu 22.04                  ║
║   Container: docker://24.0.7               ║
║   CPUs:      4                             ║
║   Memory:    8192Mi                        ║
╠════════════════════════════════════════════╣
║ Namespaces:                                ║
║   - default                                ║
║   - kube-system                            ║
║   - kube-public                            ║
║   - kube-node-lease                        ║
╚════════════════════════════════════════════╝
```

### Output (JSON)

```json
{
  "timestamp": "2026-01-28T12:00:00Z",
  "context": "minikube",
  "server": "https://192.168.49.2:8443",
  "version": {
    "server": "v1.28.4",
    "client": "v1.28.4"
  },
  "nodes": [
    {
      "name": "minikube",
      "os": "Ubuntu 22.04",
      "container_runtime": "docker://24.0.7",
      "cpus": 4,
      "memory_mb": 8192,
      "status": "Ready"
    }
  ],
  "namespaces": [
    "default",
    "kube-system",
    "kube-public",
    "kube-node-lease"
  ]
}
```

## Health Check Logic

### API Server Check

```bash
kubectl cluster-info 2>/dev/null
if [ $? -eq 0 ]; then
    echo "API Server: healthy"
else
    echo "API Server: unreachable"
fi
```

### Component Status Check

```bash
kubectl get componentstatuses -o json 2>/dev/null | \
    jq -r '.items[] | "\(.metadata.name): \(.conditions[0].type)"'
```

### Node Status Check

```bash
kubectl get nodes -o json | \
    jq -r '.items[] | select(.status.conditions[] | select(.type=="Ready" and .status=="True")) | .metadata.name'
```

### Pod Status Check

```bash
kubectl get pods -n kube-system -o json | \
    jq '{total: .items | length, running: [.items[] | select(.status.phase=="Running")] | length}'
```

## Error Messages

| Condition | Message |
|-----------|---------|
| No kubeconfig | "ERROR: kubectl not configured. Run 'minikube start' first" |
| Cluster unreachable | "ERROR: Cannot connect to cluster. Is Minikube running?" |
| Timeout | "ERROR: Cluster health check timed out after 30s" |
| Permission denied | "ERROR: Insufficient permissions to query cluster" |

## Token Efficiency

| Component | Target Tokens | Notes |
|-----------|---------------|-------|
| SKILL.md | ~80-100 | Minimal instructions |
| REFERENCE.md | 0 (on-demand) | K8s troubleshooting guide |
| scripts/*.sh | 0 | Execute only, never loaded |

## Cross-Agent Compatibility

| Requirement | Implementation |
|-------------|----------------|
| No MCP integration | Pure kubectl/bash commands |
| Standard I/O | stdout for results, stderr for errors |
| Exit codes | Standard 0/1/2 convention |
| No agent-specific APIs | Standard shell scripting only |

## Dependencies

- kubectl (configured with cluster access)
- bash 5.x
- jq (for JSON processing)
- Standard Unix utilities (grep, awk)
