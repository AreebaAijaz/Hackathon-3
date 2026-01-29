---
name: k8s-foundation
version: 1.0.0
description: Kubernetes cluster health and operations
requires: [kubectl]
---

# k8s-foundation

Check Kubernetes cluster health and retrieve cluster information.

## Commands

### Health Check
```bash
bash .claude/skills/k8s-foundation/scripts/health-check.sh
```
Returns cluster health status with component and node details.

### Cluster Info
```bash
bash .claude/skills/k8s-foundation/scripts/cluster-info.sh
```
Returns cluster configuration, version, and namespace list.

## On Error

Ensure Minikube is running: `minikube status`
Read REFERENCE.md for troubleshooting.
