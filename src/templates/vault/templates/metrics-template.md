# Application Metrics: {{DATE_TIME}}

> **Note:** This template is CLI- and AI-friendly. Placeholders `{{KEY}}` should be replaced automatically by scripts or AI agents.

## 1. System Health

- Uptime: {{SYS_UPTIME}} <!-- e.g., 99.9% -->
- Error rate: {{SYS_ERROR_RATE}} <!-- e.g., 0.1% -->
- P95 latency: {{SYS_P95_LATENCY}} <!-- e.g., 120ms -->
- P99 latency: {{SYS_P99_LATENCY}} <!-- optional -->
- Request throughput: {{SYS_THROUGHPUT}} <!-- requests/sec -->

## 2. Infrastructure

- Active instances: {{INFRA_ACTIVE_INSTANCES}} <!-- staging/production -->
- CPU usage avg: {{INFRA_CPU_AVG}} <!-- e.g., 45% -->
- Memory usage avg: {{INFRA_MEM_AVG}} <!-- e.g., 3.2GB -->
- Storage used: {{INFRA_STORAGE_USED}} <!-- e.g., 5GB -->
- Monthly cost MTD: {{INFRA_COST_MTD}} <!-- e.g., $1,200 -->
- Projected monthly cost: {{INFRA_COST_PROJECTED}} <!-- e.g., $3,600 -->

## 3. Application / Business Metrics

- MRR: {{BUSINESS_MRR}} <!-- Monthly Recurring Revenue -->
- Active users: {{BUSINESS_ACTIVE_USERS}}
- New signups (daily): {{BUSINESS_NEW_SIGNUPS}}
- Churn rate: {{BUSINESS_CHURN_RATE}} <!-- Optional -->
- Conversion rate: {{BUSINESS_CONVERSION_RATE}} <!-- Optional -->

## 4. Cost Breakdown

- Compute: {{COST_COMPUTE}}
- Storage: {{COST_STORAGE}}
- AI/API: {{COST_API}}
- Network / CDN: {{COST_NETWORK}} <!-- Optional -->
- Other: {{COST_OTHER}}

## 5. Alerts & Incidents

| Alert / Incident ID | Severity       | Status            | Notes / Action Taken |
| ------------------- | -------------- | ----------------- | -------------------- |
| {{ALERT1_ID}}       | {{ALERT1_SEV}} | {{ALERT1_STATUS}} | {{ALERT1_NOTES}}     |
| {{ALERT2_ID}}       | {{ALERT2_SEV}} | {{ALERT2_STATUS}} | {{ALERT2_NOTES}}     |

> AI or monitoring scripts can auto-populate new alerts from logs, monitoring tools, or incident management platforms.

## 6. Notes / Observations

- {{NOTES_GENERAL}}
- {{NOTES_TRENDS}} <!-- e.g., performance improvements, cost anomalies -->
- {{NOTES_ACTIONS}} <!-- Optional: recommended next steps or optimizations -->
