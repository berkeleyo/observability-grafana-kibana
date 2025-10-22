# Kubernetes Observability: Grafana & Kibana for Pods and Nodes 📊🧠

![Redaction Badge](https://img.shields.io/badge/REDACTED-no%20secrets%20or%20tenants-informational)  
> **Redaction statement:** This repository intentionally contains **no secrets, IP addresses, tenant IDs, cluster names, or organization identifiers**. Replace all `PLACEHOLDER_…` values with your own via environment variables or your secret store.

This repo is a production-ready, **documentation-first** template showing how to monitor **Kubernetes pods and nodes** using **Grafana** (metrics + logs) and **Kibana** (search/analytics on logs). It replaces ad‑hoc docs and demonstrates a clean structure you can clone, adapt, and push.

---

## 🚀 Scope

- **Metrics:** Node and pod metrics via Prometheus-compatible sources (e.g., kube-state-metrics, node-exporter). Visualized in **Grafana**.
- **Logs:** Container and node logs shipped by **Fluent Bit** →
  - either **Loki** (Grafana stack), or
  - **Elasticsearch** (ELK), visualized in **Kibana**.
- **Dashboards & Alerts:** Opinionated defaults with placeholders. No environment details included.
- **Ops Runbook:** Day‑2 operations, backup/restore, and safe rollback.

---

## 🧩 Architecture (Mermaid)

```mermaid
flowchart LR
  subgraph Cluster[Kubernetes Cluster]
    Pods[Workload Pods]
    Nodes[K8s Nodes]
    FB[Fluent Bit DaemonSet]
    KSM[kube-state-metrics]
    NE[node-exporter]
  end

  Pods --> FB
  Nodes --> FB
  KSM --> Prom[Prometheus/Agent]
  NE  --> Prom

  FB -- logs --> Loki[(Loki)]:::loki
  FB -- logs --> ES[(Elasticsearch)]:::es

  Prom -- metrics --> Grafana[(Grafana)]
  Loki -- logs --> Grafana
  ES   -- logs --> Kibana[(Kibana)]

  classDef loki fill:#dff,stroke:#099,stroke-width:1px;
  classDef es fill:#ffd,stroke:#aa0,stroke-width:1px;
```

---

## 📁 Repo Structure

```
.
├─ README.md
├─ RUNBOOK.md
├─ .gitignore
├─ docs/
│  ├─ OVERVIEW.md
│  ├─ ARCHITECTURE.md
│  ├─ CUTOVER_CHECKLIST.md
│  ├─ ROLLBACK.md
│  └─ SECURITY.md
└─ scripts/
   ├─ deploy.sh
   ├─ destroy.sh
   ├─ validate.sh
   ├─ backup_dashboards.sh
   ├─ example-alert.json
   └─ example-index-template.json
```

---

## 🔧 Quick Start

1. Clone this repo and create a new GitHub project.
2. Pick one log path:
   - **Loki path:** install Loki + Promtail/Fluent Bit.
   - **Elastic path:** install Elasticsearch + Kibana + Fluent Bit output plugin.
3. Install exporters: `node-exporter`, `kube-state-metrics` and a Prometheus/Agent.
4. Import the example alert and index template from `scripts/` (edit placeholders).
5. Follow **RUNBOOK.md** for day‑2 operations and backup.

> **Note:** This repo contains no manifests to avoid leaking cluster details. Use your own Helm values or Kustomize overlays, referencing placeholders (e.g., `PLACEHOLDER_NAMESPACE`).

---

## 🔄 Lifecycle Stages

- **Plan** → **Build** → **Validate** → **Cutover** → **Operate** → **Backup** → **Improve**

Each stage has concrete checklists in `docs/` and executable helpers in `scripts/`.

---

## ✅ Standards & Redaction

- No identifiers: cluster names, domains, IPs, tenant IDs, org names.
- All examples use `PLACEHOLDER_…`, never real values.
- Secrets live in your secret manager (e.g., Azure Key Vault, HashiCorp Vault, Kubernetes Secrets sealed with SealedSecrets).

---

## 🆘 Help

See **RUNBOOK.md** and `docs/ROLLBACK.md`. Open issues in your own fork if you need enhancements.