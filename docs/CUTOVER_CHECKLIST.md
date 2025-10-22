# CUTOVER CHECKLIST

1. ✅ Pre-flight validation (validate.sh passes, dashboards load)
2. 🔐 SSO integrated for Grafana/Kibana (OIDC/OAuth2)
3. 📦 Retention set (logs/metrics) and capacity alarms configured
4. 🧪 Sample log and metric visible for a live workload
5. 🚦 Maintenance window agreed and comms sent
6. 🔁 Backups taken (dashboards, ES snapshots, Loki snapshots)
7. 🚀 DNS/Ingress switch (if moving from old stack)
8. 🩺 Post-cutover checks: ingestion rate, index health, alert noise