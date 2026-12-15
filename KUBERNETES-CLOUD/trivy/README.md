# Trivy — Vulnerability Scanning

Trivy is an open-source security scanner from Aqua Security that finds known vulnerabilities (CVEs), misconfigurations, and exposed secrets in container images and Kubernetes resources. In PROJECT SENTINEL it runs as **Trivy Operator**, which scans every workload in the cluster automatically and stores the results as Kubernetes resources.

## Main components

| Component | What it is and what it does |
|---|---|
| **Trivy Operator** | Watches workloads and launches a scan job whenever a new image or resource appears. |
| **Trivy server** | Keeps one shared vulnerability database, so scan jobs do not download it each time. |
| **VulnerabilityReport** | Custom resource with the CVEs found in one container image, with severity and fixed version. |
| **ConfigAuditReport / RbacAssessmentReport / ExposedSecretReport** | Results of the configuration, RBAC, and secret checks. |
| **Metrics** | `/metrics` endpoint scraped by Prometheus through a ServiceMonitor. |

## How Trivy works in the project

1. A workload is deployed (for example OWASP Juice Shop in `apps`).
2. The operator starts a scan job that checks the image against the vulnerability database.
3. The result is stored as a `VulnerabilityReport` next to the workload.
4. Prometheus collects the counts by severity, and Grafana shows them (dashboards 16652 or 21398).

```bash
kubectl get vulnerabilityreports -A
kubectl get configauditreports -A
```

## Configuration in this repository

[application.yaml](application.yaml) — chart `aqua/trivy-operator` 0.39.0:

- `builtInTrivyServer: true` (one shared database).
- `scanJobsConcurrentLimit: 3` in production, 1 in staging (laptop RAM).
- `serviceMonitor.enabled: true` in production; disabled in staging unless the monitoring profile is on.

## Evidence and configuration checklist

1. VulnerabilityReport of a vulnerable image (scenario K8S-02 in [TESTS/kubernetes](../../TESTS/kubernetes/)).
2. Grafana dashboard with the vulnerability counts.
3. Decision taken for critical findings (fix, accept, or block).

Staging evidence: [EVIDENCE/kubernetes](../../EVIDENCE/kubernetes/). Sources: [SOURCES.md](SOURCES.md).
