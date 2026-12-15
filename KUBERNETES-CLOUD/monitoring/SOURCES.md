# Cloud-Native Monitoring Information Sources

Reference document for Prometheus, Grafana, and Loki in the PROJECT SENTINEL Kubernetes cluster.

**Usage guideline:** the Loki Helm chart and log collector changed during 2026; always check the current documentation before deploying. Initial consultation date: 15 December 2026.

## 1. Loki

| Topic | Source | Use in the project |
|---|---|---|
| Monolithic Helm chart | [Install the monolithic Helm chart](https://grafana.com/docs/loki/latest/installation/helm/install-monolithic/) | Single-process Loki suitable for the lab. The `SingleBinary` mode is now called "monolithic". |
| Loki 3.5 release notes | [Loki v3.5 release notes](https://grafana.com/docs/loki/latest/release-notes/v3-5/) | Chart moved to the `grafana-community` Helm repository (16/03/2026); the MinIO subchart is deprecated. |

## 2. Log Collection

| Topic | Source | Use in the project |
|---|---|---|
| Promtail end of life | [Promtail](https://grafana.com/docs/loki/latest/send-data/promtail/) | Promtail reached end of life on 02/03/2026; use Grafana Alloy instead. |
| Migration to Alloy | [Grafana community — Promtail EOL](https://community.grafana.com/t/promtail-is-now-end-of-life-eol-how-to-migrate-to-grafana-alloy-for-existing-loki-server-deployments/162087) | Migration path from Promtail to Alloy. |

## 3. Applying These Sources to the TFG

1. Deploy Prometheus and Grafana with kube-prometheus-stack in the `monitoring` namespace.
2. Deploy Loki (monolithic, filesystem storage) in the `logging` namespace and Grafana Alloy as the collector.
3. Keep short retention in the staging environment because of limited laptop resources.
4. Record versions, dashboards, and evidence.

## 4. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Loki deployment and log collector | Pending deployment | Loki monolithic Helm docs, Loki 3.5 release notes, Promtail page, Grafana community | Loki monolithic + Grafana Alloy selected; Promtail discarded (EOL). |
| 15/12/2026 | Monitoring profile in staging | kube-prometheus-stack 96.2.2; Loki chart 22.1.1 (Loki 3.7.11); Alloy chart 1.17.0 | Chart default values of each chart | Loki monolithic needs `read`, `write` and `backend` replicas set to 0. All Prometheus targets up and Loki receives logs from every namespace. Adds about 1.3 GB RAM, so it is optional in `dev`. |

---
The sources above are technical references. Final configurations and results must be documented in the relevant installation and evidence sections of the repository.
