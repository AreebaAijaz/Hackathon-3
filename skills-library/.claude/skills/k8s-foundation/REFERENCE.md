# Reference: k8s-foundation

## Purpose

Provides Kubernetes cluster health checks and information retrieval for AI agents. Scripts interact directly with kubectl to verify cluster status.

## Scripts

### health-check.sh

Checks overall cluster health by verifying:
- Cluster connectivity (kubectl cluster-info)
- Node readiness (all nodes in Ready state)
- Pod status in kube-system namespace

**Status Values**:
- `HEALTHY`: All nodes ready, system pods running
- `DEGRADED`: Some nodes not ready or pods failing
- `UNHEALTHY`: No nodes ready
- `UNREACHABLE`: Cannot connect to cluster

**Exit Codes**:
| Code | Meaning |
|------|---------|
| 0 | Cluster healthy |
| 1 | Cluster degraded or unhealthy |
| 2 | Cannot connect to cluster |

### cluster-info.sh

Retrieves detailed cluster configuration:
- Current context name
- API server endpoint
- Kubernetes server and client versions
- List of namespaces

**Exit Codes**:
| Code | Meaning |
|------|---------|
| 0 | Information retrieved |
| 2 | Cannot connect to cluster |

## JSON Mode

Both scripts support `--json` flag for machine-readable output:

```bash
bash .claude/skills/k8s-foundation/scripts/health-check.sh --json
bash .claude/skills/k8s-foundation/scripts/cluster-info.sh --json
```

## Troubleshooting

### Cannot connect to cluster
```bash
# Check Minikube status
minikube status

# Start if stopped
minikube start --cpus=4 --memory=8192 --driver=docker

# Update kubeconfig
minikube update-context
```

### Nodes not ready
```bash
# Check node details
kubectl describe nodes

# Check for resource pressure
kubectl top nodes
```

### System pods failing
```bash
# Check kube-system pod status
kubectl get pods -n kube-system

# Check pod logs
kubectl logs -n kube-system <pod-name>
```

## Requirements

- kubectl configured with cluster access
- bash (Git Bash on Windows, native on Linux/macOS)
- python (for JSON version parsing)

## Token Efficiency

| Component | Tokens |
|-----------|--------|
| SKILL.md | ~85 |
| health-check.sh (execution) | 0 |
| cluster-info.sh (execution) | 0 |
| REFERENCE.md | 0 (on-demand) |
| Script output | ~15 |
| **Total per execution** | **~100** |
