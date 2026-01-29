#!/usr/bin/env bash
# cluster-info.sh - Kubernetes cluster information
# Usage: bash .claude/skills/k8s-foundation/scripts/cluster-info.sh [--json]
set -uo pipefail

JSON_MODE=false
[[ "${1:-}" == "--json" ]] && JSON_MODE=true

# Check cluster connectivity
if ! kubectl cluster-info &>/dev/null; then
    if $JSON_MODE; then
        echo '{"error":"Cannot connect to cluster"}'
    else
        echo "ERROR: Cannot connect to cluster. Is Minikube running?"
    fi
    exit 2
fi

# Gather data
CONTEXT=$(kubectl config current-context 2>/dev/null || echo "unknown")
SERVER=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}' 2>/dev/null || echo "unknown")
SERVER_VER=$(kubectl version -o json 2>/dev/null | python -c "import sys,json;print(json.load(sys.stdin)['serverVersion']['gitVersion'])" 2>/dev/null || echo "unknown")
CLIENT_VER=$(kubectl version -o json 2>/dev/null | python -c "import sys,json;print(json.load(sys.stdin)['clientVersion']['gitVersion'])" 2>/dev/null || echo "unknown")
NAMESPACES=$(kubectl get namespaces --no-headers -o custom-columns=':metadata.name' 2>/dev/null | tr '\n' ',' | sed 's/,$//')

if $JSON_MODE; then
    NS_JSON=$(kubectl get namespaces --no-headers -o custom-columns=':metadata.name' 2>/dev/null | sed 's/^/"/;s/$/"/' | tr '\n' ',' | sed 's/,$//')
    cat <<EOF
{"context":"$CONTEXT","server":"$SERVER","version":{"server":"$SERVER_VER","client":"$CLIENT_VER"},"namespaces":[$NS_JSON]}
EOF
else
    echo "Context:    $CONTEXT"
    echo "Server:     $SERVER"
    echo "K8s Server: $SERVER_VER"
    echo "K8s Client: $CLIENT_VER"
    echo "Namespaces: $NAMESPACES"
fi
