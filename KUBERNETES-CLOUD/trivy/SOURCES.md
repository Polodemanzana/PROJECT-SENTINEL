# Trivy Information Sources

Reference document for vulnerability scanning in the PROJECT SENTINEL Kubernetes cluster with Trivy Operator.

**Usage guideline:** prioritise the official Trivy Operator documentation for the installed version; several search results point to older versions. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Metrics

| Topic | Source | Use in the project |
|---|---|---|
| Prometheus metrics | [Trivy Operator — Metrics](https://aquasecurity.github.io/trivy-operator/latest/tutorials/integrations/metrics) | The operator exposes `/metrics` (vulnerabilities, exposed secrets, RBAC and config audits); enable the `serviceMonitor` in the Helm values. |

## 2. Visualisation

| Topic | Source | Use in the project |
|---|---|---|
| Grafana dashboard | [Trivy Operator Reports (16652)](https://grafana.com/grafana/dashboards/16652) | Ready-made dashboard for the reports. |
| Grafana dashboard | [Trivy Operator Dashboard (21398)](https://grafana.com/grafana/dashboards/21398) | Alternative dashboard for vulnerability metrics. |

## 3. Applying These Sources to the TFG

1. Deploy Trivy Operator with the ServiceMonitor enabled.
2. Deploy a vulnerable image (for example, OWASP Juice Shop) and check the generated `VulnerabilityReport`.
3. Keep vulnerability IDs out of metric labels unless needed, to avoid high cardinality.
4. Record the scanned images, findings, and evidence.

## 4. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Trivy Operator metrics and dashboards | Pending deployment | Trivy Operator metrics page and Grafana dashboards 16652 and 21398 | ServiceMonitor + Grafana dashboards selected. |
| 15/12/2026 | Trivy Operator in staging | Chart aqua/trivy-operator 0.39.0 (operator 0.37.0) | [Trivy Operator chart values](https://github.com/aquasecurity/trivy-operator/blob/main/deploy/helm/values.yaml) | Built-in Trivy server enabled; 1 concurrent scan in `dev`. VulnerabilityReports generated for all running images. ServiceMonitor only enabled with monitoring. |

---
The sources above are technical references. Final configurations and results must be documented in the relevant installation and evidence sections of the repository.
