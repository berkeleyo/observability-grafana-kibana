#!/usr/bin/env bash
set -euo pipefail

echo "[deploy] Starting templated deployment..."

# These are placeholders; replace with your tooling (Helm, Kustomize, ArgoCD).
: "${PLACEHOLDER_NAMESPACE:=observability}"
: "${PLACEHOLDER_STACK:=loki}" # loki|elastic|both

echo "Namespace: ${PLACEHOLDER_NAMESPACE}"
echo "Stack:     ${PLACEHOLDER_STACK}"

# Example sequence (replace with your real commands)
# kubectl create ns "${PLACEHOLDER_NAMESPACE}" || true
# helm upgrade --install loki grafana/loki -n "${PLACEHOLDER_NAMESPACE}" -f values/loki.yaml
# helm upgrade --install prom grafana/prometheus -n "${PLACEHOLDER_NAMESPACE}" -f values/prom.yaml
# helm upgrade --install grafana grafana/grafana -n "${PLACEHOLDER_NAMESPACE}" -f values/grafana.yaml
# helm upgrade --install fb fluent/fluent-bit -n "${PLACEHOLDER_NAMESPACE}" -f values/fluentbit.yaml
# helm upgrade --install elastic elastic/elasticsearch -n "${PLACEHOLDER_NAMESPACE}" -f values/es.yaml
# helm upgrade --install kibana elastic/kibana -n "${PLACEHOLDER_NAMESPACE}" -f values/kibana.yaml

echo "[deploy] Done (placeholders executed)."