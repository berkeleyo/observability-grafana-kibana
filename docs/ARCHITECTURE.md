# ARCHITECTURE

- **Metrics path:** node-exporter + kube-state-metrics → Prometheus/Agent → Grafana.
- **Logs path (option A):** Fluent Bit → Loki → Grafana.
- **Logs path (option B):** Fluent Bit → Elasticsearch → Kibana.
- **Ingress:** private or public per your risk profile.
- **Storage:** object store for Loki, durable disks for Elasticsearch.
- **Auth:** SSO/OIDC recommended; no local static credentials in Git.