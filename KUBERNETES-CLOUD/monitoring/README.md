# Cloud-Native Monitoring — Prometheus, Grafana, and Loki

This folder deploys the observability stack of the Kubernetes block: **Prometheus** collects metrics, **Grafana** visualises metrics and logs, **Loki** stores logs, and **Grafana Alloy** collects the logs of every pod. In PROJECT SENTINEL it shows the health of the cluster and the security tools, and it is a data source for the custom dashboard.

## Main components

| Component | Namespace | What it is and what it does |
|---|---|---|
| **Prometheus** (kube-prometheus-stack) | monitoring | Scrapes metrics from nodes, pods, kube-state-metrics, and ServiceMonitors (Trivy Operator). |
| **Prometheus Operator** | monitoring | Manages Prometheus and the ServiceMonitor/PodMonitor resources. |
| **Grafana** | monitoring | Dashboards. Prometheus and Loki are configured as data sources. |
| **node-exporter / kube-state-metrics** | monitoring | Node metrics and Kubernetes object state. |
| **Loki** (monolithic) | logging | Log storage and query engine, on a local persistent volume. |
| **Grafana Alloy** | logging | Reads pod logs through the Kubernetes API and pushes them to Loki. Replaces Promtail (end of life 02/03/2026). |

## How it works in the project

1. Prometheus scrapes the targets every 30 seconds and keeps the data for 7 days (2 in staging).
2. Alloy discovers every pod and sends its logs to Loki with the labels `namespace`, `pod`, and `container`.
3. Grafana queries both: metrics in PromQL and logs in LogQL, for example `{namespace="falco"}`.

## Configuration in this repository

[application.yaml](application.yaml) — three Applications:

| Application | Chart | Notes |
|---|---|---|
| kube-prometheus-stack | prometheus-community 96.2.2 | Alertmanager disabled; controller-manager, scheduler, proxy, and etcd scraping disabled (not reachable in K3s). |
| loki | grafana-community 22.1.1 | Monolithic, filesystem storage, caches and canary disabled; `read`/`write`/`backend` replicas set to 0. |
| alloy | grafana 1.17.0 | Single replica (Deployment), so logs are not duplicated. |

**Grafana password:** taken from the Secret `grafana-admin` (keys `admin-user`, `admin-password`) in `monitoring`, created outside Git. Staging creates it with a random password.

**Staging:** this stack adds about 1.3 GB of RAM, so it is optional: `kubectl apply -f ../argocd/root-dev-observability.yaml`.

**Persistence:** Loki uses a persistent volume. Prometheus keeps its data in an `emptyDir` and loses it on restart; add a `storageSpec` if the MTTD/MTTR metrics are taken from Prometheus.

## Access

```bash
kubectl -n monitoring port-forward svc/kube-prometheus-stack-grafana 3000:80   # http://localhost:3000
```

## Evidence and configuration checklist

1. Prometheus targets up.
2. Grafana dashboards for the cluster and for Trivy.
3. Loki queries showing Falco and application logs.

Staging evidence: [EVIDENCE/kubernetes](../../EVIDENCE/kubernetes/). Sources: [SOURCES.md](SOURCES.md).

**Security note:** never commit the Grafana password or the `grafana-admin` Secret.
