# Contract: verify-environment.sh

**Type**: Bash Script
**Location**: `skills-library/scripts/verify-environment.sh`

## Purpose

Verify that all required development tools are installed and operational.

## Interface

### Invocation

```bash
./scripts/verify-environment.sh [--json]
```

### Arguments

| Argument | Required | Description |
|----------|----------|-------------|
| `--json` | No | Output results in JSON format |

### Exit Codes

| Code | Meaning |
|------|---------|
| 0 | All tools verified successfully |
| 1 | One or more tools failed verification |
| 2 | Script error (invalid arguments, etc.) |

## Output Format

### Human-Readable (Default)

```
╔════════════════════════════════════════════╗
║     Environment Verification Results       ║
╠════════════════════════════════════════════╣
║ ✅ Docker          v24.0.7                 ║
║ ✅ Minikube        v1.32.0    Running      ║
║ ✅ kubectl         v1.28.4    Connected    ║
║ ✅ Helm            v3.13.2                 ║
║ ✅ Claude Code     v1.0.0     Authenticated║
║ ✅ Goose           v0.5.0     Ready        ║
╠════════════════════════════════════════════╣
║ Status: ALL CHECKS PASSED                  ║
╚════════════════════════════════════════════╝
```

### JSON Format (--json)

```json
{
  "timestamp": "2026-01-28T12:00:00Z",
  "overall_status": "PASS",
  "tools": [
    {
      "name": "docker",
      "status": "PASS",
      "version": "24.0.7",
      "message": "Docker daemon running"
    },
    {
      "name": "minikube",
      "status": "PASS",
      "version": "1.32.0",
      "message": "Cluster running with 4 CPUs, 8GB RAM"
    },
    {
      "name": "kubectl",
      "status": "PASS",
      "version": "1.28.4",
      "message": "Connected to minikube cluster"
    },
    {
      "name": "helm",
      "status": "PASS",
      "version": "3.13.2",
      "message": "Helm ready"
    },
    {
      "name": "claude",
      "status": "PASS",
      "version": "1.0.0",
      "message": "Authenticated"
    },
    {
      "name": "goose",
      "status": "PASS",
      "version": "0.5.0",
      "message": "Ready"
    }
  ],
  "passed": 6,
  "failed": 0
}
```

## Verification Logic

### Docker
```bash
# Check installation
docker --version

# Check daemon running
docker info > /dev/null 2>&1
```

### Minikube
```bash
# Check installation
minikube version

# Check cluster status
minikube status --format='{{.Host}}'
# Expected: Running

# Check resources
minikube config get cpus    # Expected: ≥4
minikube config get memory  # Expected: ≥8192
```

### kubectl
```bash
# Check installation
kubectl version --client

# Check cluster connection
kubectl cluster-info
```

### Helm
```bash
# Check installation
helm version --short
```

### Claude Code
```bash
# Check installation
claude --version

# Check authentication (may vary by version)
claude auth status 2>/dev/null || echo "Auth check not available"
```

### Goose
```bash
# Check installation
goose --version
```

## Error Messages

| Condition | Message |
|-----------|---------|
| Docker not installed | "Docker not found. Install from https://docs.docker.com/get-docker/" |
| Docker daemon not running | "Docker daemon not running. Start Docker Desktop or run 'sudo systemctl start docker'" |
| Minikube not installed | "Minikube not found. Install from https://minikube.sigs.k8s.io/docs/start/" |
| Minikube not running | "Minikube cluster not running. Run 'minikube start --cpus=4 --memory=8192 --driver=docker'" |
| Insufficient resources | "Minikube has insufficient resources. Run 'minikube delete && minikube start --cpus=4 --memory=8192'" |
| kubectl not installed | "kubectl not found. Install from https://kubernetes.io/docs/tasks/tools/" |
| kubectl not connected | "kubectl cannot connect to cluster. Ensure Minikube is running" |
| Helm not installed | "Helm not found. Install from https://helm.sh/docs/intro/install/" |
| Claude not installed | "Claude Code not found. Install from https://claude.ai/claude-code" |
| Goose not installed | "Goose not found. Install from https://block.github.io/goose/" |

## Dependencies

- bash (5.x recommended)
- Standard Unix utilities (grep, awk, sed)
- No external packages required
