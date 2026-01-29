#!/usr/bin/env bash
# verify-environment.sh - Verify all Phase 1 prerequisites
# Usage: bash scripts/verify-environment.sh [--json]
set -uo pipefail

JSON_MODE=false
[[ "${1:-}" == "--json" ]] && JSON_MODE=true

PASS=0
FAIL=0
RESULTS=()

check_tool() {
    local name="$1"
    local cmd="$2"
    local version=""
    local status="FAIL"

    if version=$(eval "$cmd" 2>/dev/null); then
        version=$(echo "$version" | head -1 | tr -d '\r')
        status="PASS"
        PASS=$((PASS + 1))
    else
        version="NOT FOUND"
        FAIL=$((FAIL + 1))
    fi

    if $JSON_MODE; then
        RESULTS+=("{\"tool\":\"$name\",\"status\":\"$status\",\"version\":\"$version\"}")
    else
        if [[ "$status" == "PASS" ]]; then
            printf "  ✅  %-16s %s\n" "$name" "$version"
        else
            printf "  ❌  %-16s %s\n" "$name" "$version"
        fi
    fi
}

if ! $JSON_MODE; then
    echo "╔════════════════════════════════════════════════╗"
    echo "║       Environment Verification Results         ║"
    echo "╠════════════════════════════════════════════════╣"
fi

check_tool "Docker" "docker --version"
check_tool "Minikube" "minikube version --short"
check_tool "kubectl" "kubectl version --client --short 2>/dev/null || kubectl version --client -o json 2>/dev/null | python3 -c \"import sys,json;print(json.load(sys.stdin)['clientVersion']['gitVersion'])\" 2>/dev/null || kubectl version --client 2>/dev/null"
check_tool "Helm" "helm version --short"
check_tool "Claude Code" "claude --version"

# Goose may not be in PATH on Windows; check common locations
GOOSE_CMD="goose --version"
if ! command -v goose &>/dev/null; then
    for p in "$HOME/goose/goose.exe" "$HOME/goose/goose"; do
        if [[ -f "$p" ]]; then
            GOOSE_CMD="\"$p\" --version"
            break
        fi
    done
fi
check_tool "Goose" "$GOOSE_CMD"

if $JSON_MODE; then
    JOINED=$(IFS=,; echo "${RESULTS[*]}")
    printf '{"pass":%d,"fail":%d,"total":6,"tools":[%s]}\n' "$PASS" "$FAIL" "$JOINED"
else
    echo "╠════════════════════════════════════════════════╣"
    if [[ $FAIL -eq 0 ]]; then
        echo "║  Status: ALL 6 CHECKS PASSED                  ║"
    else
        echo "║  Status: $FAIL CHECK(S) FAILED                    ║"
    fi
    echo "╚════════════════════════════════════════════════╝"
fi

exit $FAIL
