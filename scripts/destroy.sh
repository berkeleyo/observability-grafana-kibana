#!/usr/bin/env bash
set -euo pipefail

echo "[destroy] Removing stack (placeholder)..."

: "${PLACEHOLDER_NAMESPACE:=observability}"

# Example teardown sequence (replace with your real commands)
# helm uninstall kibana -n "${PLACEHOLDER_NAMESPACE}" || true
# helm uninstall elastic -n "${PLACEHOLDER_NAMESPACE}" || true
# helm uninstall fb -n "${PLACEHOLDER_NAMESPACE}" || true
# helm uninstall grafana -n "${PLACEHOLDER_NAMESPACE}" || true
# helm uninstall prom -n "${PLACEHOLDER_NAMESPACE}" || true
# helm uninstall loki -n "${PLACEHOLDER_NAMESPACE}" || true
# kubectl delete ns "${PLACEHOLDER_NAMESPACE}" --ignore-not-found

echo "[destroy] Done."