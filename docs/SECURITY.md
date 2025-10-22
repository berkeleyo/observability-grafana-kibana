# SECURITY

- **Redaction policy:** Never commit secrets, IPs, tenant IDs, cluster names, or org identifiers.
- **Secrets management:** Use your vault (AKV, Vault) + Kubernetes Secrets (sealed).
- **Network:** Prefer private ingress with identity-aware proxy; restrict egress.
- **RBAC:** Least-privilege for Grafana/Kibana service accounts.
- **Audit:** Enable audit logs on clusters and observability backends.
- **Compliance:** Retention and access aligned to your policies.