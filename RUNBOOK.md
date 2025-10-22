# RUNBOOK – Kubernetes Observability (Grafana & Kibana)

This runbook describes day‑2 operations for metrics and logs on Kubernetes. It is **vendor‑neutral** and uses placeholders only.

---

## 1) Deploy / Update

1. Prepare values:
   - `PLACEHOLDER_NAMESPACE`
   - Storage classes and retention for Loki/Elasticsearch
   - Grafana/Kibana admin bootstrap (use secret manager)
2. Deploy using your tooling (Helm/Kustomize/ArgoCD):
   - Loki OR Elasticsearch (choose one or both)
   - Fluent Bit DaemonSet with outputs (Loki and/or Elasticsearch)
   - Prometheus/Agent + exporters (node-exporter, kube-state-metrics)
   - Grafana and/or Kibana
3. Run `scripts/deploy.sh` as a template for sequencing.

## 2) Validation

- `scripts/validate.sh` runs basic smoke checks:
  - HTTP 200 for Grafana/Kibana ingress
  - expected datasource/dashboards exist (via API calls optional)
  - sample log arrives (recent timestamp) and metrics scrape targets are up

## 3) Backups

- Grafana dashboards via API → JSON (see `scripts/backup_dashboards.sh`)
- Loki indexes: rely on object store snapshots (if configured)
- Elasticsearch: use snapshot lifecycle management to object storage
- Store backups in a versioned bucket with lifecycle policies

## 4) Changes / Releases

- Use GitOps where possible (Argo CD/Flux). Merge to main triggers rollout.
- All config must be parameterized; no hard‑coded endpoints or credentials.

## 5) On‑call Cheatsheet

- Grafana down → check ingress, pod, datasource connectivity
- Kibana red → check ES cluster health (`green/yellow/red`), disk watermarks
- Logs missing → Fluent Bit DaemonSet status, output plugin errors
- Metrics missing → Prometheus targets, scrape errors, service discovery

## 6) SLA / SLO Ideas

- UI availability: ≥ 99.9%
- Ingestion latency: p95 < 10s for logs, < 15s for metrics
- Retention: logs N days, metrics M days (capacity-backed)

## 7) Rollback

See `docs/ROLLBACK.md` for a safe, step‑by‑step rollback flow.

---

**Security:** Never store secrets in Git. Use environment variables + secret manager. Redaction policy: do not commit IPs, tenant IDs, domains, or org names.