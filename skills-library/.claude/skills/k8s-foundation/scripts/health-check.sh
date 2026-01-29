#!/usr/bin/env bash
# health-check.sh - Kubernetes cluster health verification
# Usage: bash .claude/skills/k8s-foundation/scripts/health-check.sh [--json]
set -uo pipefail

JSON_MODE=false
[[ "${1:-}" == "--json" ]] && JSON_MODE=true

# Check cluster connectivity
if ! kubectl cluster-info &>/dev/null; then
    if $JSON_MODE; then
        echo '{"status":"UNREACHABLE","error":"Cannot connect to cluster"}'
    else
        echo "ERROR: Cannot connect to cluster. Is Minikube running?"
    fi
    exit 2
fi

# Gather data
CONTEXT=$(kubectl config current-context 2>/dev/null || echo "unknown")
NODES_TOTAL=$(kubectl get nodes --no-headers 2>/dev/null | wc -l | tr -d ' ')
NODES_READY=$(kubectl get nodes --no-headers 2>/dev/null | grep -c ' Ready' || echo 0)
PODS_TOTAL=$(kubectl get pods -n kube-system --no-headers 2>/dev/null | wc -l | tr -d ' ')
PODS_RUNNING=$(kubectl get pods -n kube-system --no-headers 2>/dev/null | grep -c 'Running' || echo 0)

# Determine status
STATUS="HEALTHY"
if [[ "$NODES_READY" -lt "$NODES_TOTAL" ]]; then
    STATUS="DEGRADED"
fi
if [[ "$NODES_READY" -eq 0 ]]; then
    STATUS="UNHEALTHY"
fi

if $JSON_MODE; then
    cat <<EOF
{"status":"$STATUS","context":"$CONTEXT","nodes":{"total":$NODES_TOTAL,"ready":$NODES_READY},"pods":{"namespace":"kube-system","total":$PODS_TOTAL,"running":$PODS_RUNNING}}
EOF
else
    echo "Cluster: $CONTEXT"
    echo "Status:  $STATUS"
    echo "Nodes:   $NODES_READY/$NODES_TOTAL Ready"
    echo "Pods:    $PODS_RUNNING/$PODS_TOTAL Running (kube-system)"
fi

[[ "$STATUS" == "HEALTHY" ]] && exit 0 || exit 1
