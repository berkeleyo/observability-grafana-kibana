# ROLLBACK

Use this if cutover fails or stability is at risk.

1. Freeze changes and collect context (what changed, when).
2. Repoint DNS/Ingress back to the previous stack.
3. Restore Grafana dashboards from JSON backups if required.
4. For Elasticsearch, restore the latest successful snapshot.
5. For Loki, restore from object store snapshot configuration.
6. Verify ingestion resumes and dashboards stabilize.
7. Conduct a blameless postmortem and create action items.