# Argo CD — GitOps

Argo CD is a declarative GitOps continuous-delivery tool for Kubernetes. It watches a Git repository and keeps the cluster in the state described there: if a resource is changed by hand, Argo CD reports the drift and puts it back. In PROJECT SENTINEL it deploys every Kubernetes component from this repository, so the cluster can be rebuilt at any time and every change is traceable in Git.

## Main components

| Component | What it is and what it does |
|---|---|
| **Application** | Custom resource that links a source (Git path or Helm chart) to a destination namespace. |
| **Application controller** | Compares the desired state with the live state and synchronises the differences. |
| **Repo server** | Renders manifests from Git, Kustomize, or Helm. |
| **API server / UI** | Web interface and API for viewing and operating the Applications. |

## How it is used in the project (app of apps)

1. Argo CD is installed once with Helm using [values.yaml](values.yaml) (no Dex, no notifications).
2. A **root Application** points at a Kustomize overlay in [../overlays](../overlays/) and creates one Application per component.
3. Each component folder holds its own `application.yaml`: Helm chart, pinned version, and values.
4. **Sync waves** set the order: Kyverno and Prometheus (wave 0) → policies, Falco, Trivy, Loki (wave 1) → Alloy and Juice Shop (wave 2). `values.yaml` adds a health check so a wave waits until the previous Applications are Healthy.
5. Automated sync with `prune` and `selfHeal`: removed files are deleted from the cluster and manual changes are reverted.

## Environments

| Root Application | Overlay | Use |
|---|---|---|
| [root-dev.yaml](root-dev.yaml) | `overlays/dev` | Local staging: security components only, 1 concurrent Trivy scan, 2-day Prometheus retention. |
| [root-dev-observability.yaml](root-dev-observability.yaml) | `monitoring/` | Optional in staging: Prometheus, Grafana, Loki, Alloy (~1.3 GB RAM). |
| [root-prod.yaml](root-prod.yaml) | `overlays/prod` | Production K3s nodes: every component. |

## Installation

```bash
helm repo add argo https://argoproj.github.io/argo-helm
helm upgrade --install argocd argo/argo-cd --version 10.20.12 -n argocd --create-namespace -f values.yaml
kubectl apply -f root-prod.yaml
kubectl -n argocd port-forward svc/argocd-server 8080:443   # UI at https://localhost:8080
```

The initial `admin` password is in the Secret `argocd-initial-admin-secret`. Change it and delete that Secret after the first login.

## Known issues

- Kyverno and kube-prometheus-stack ship very large CRDs: their Applications use `ServerSideApply=true`.
- After new CRDs are added to a running cluster, the diff can fail with `unable to resolve parseableType`. Restart the controller: `kubectl -n argocd rollout restart statefulset argocd-application-controller`.

## Evidence and configuration checklist

1. Argo CD version and installed values.
2. Every Application Synced/Healthy (screenshot of the UI).
3. A drift test: change a resource by hand and show Argo CD reverting it.

Staging evidence: [EVIDENCE/kubernetes](../../EVIDENCE/kubernetes/). Sources: [SOURCES.md](SOURCES.md).

**Security note:** the repository is public, so no credentials are needed. If it becomes private, add a read-only token as a cluster Secret, never in Git.
