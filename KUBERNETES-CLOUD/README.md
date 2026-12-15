# Kubernetes and Cloud Security

K3s-based cloud-native environment. Document the architecture, nodes, namespaces, deployments, policies, events, and connection to the SOC.

- `k3s/`: lightweight cluster installation and configuration.
- `argocd/`: GitOps and declarative deployments.
- `falco/`: runtime detection of suspicious behaviour.
- `trivy/`: vulnerability scanning of images and components.
- `kyverno/`: security and admission policies.
- `monitoring/`: Prometheus, Grafana, and Loki.
- `apps/`: company workloads to protect (OWASP Juice Shop).
- `overlays/`: Kustomize overlays — `base` lists every Argo CD Application, `dev` (local staging) lowers resource usage, `prod` is for the K3s nodes.

## GitOps layout

Argo CD is installed once with Helm (`argocd/values.yaml`). A root Application (`argocd/root-dev.yaml` or `argocd/root-prod.yaml`) points at an overlay and creates one Application per component. Each component folder holds its own `application.yaml` (Helm chart, pinned version, and values).

| Application | Namespace | Chart / source | Sync wave |
|---|---|---|---|
| kyverno | kyverno | kyverno/kyverno 3.10.0 | 0 |
| kube-prometheus-stack | monitoring | prometheus-community/kube-prometheus-stack 96.2.2 | 0 |
| kyverno-policies | kyverno | kyverno/kyverno-policies 3.10.0 (baseline, Enforce) | 1 |
| falco | falco | falcosecurity/falco 9.2.2 (modern eBPF) | 1 |
| trivy-operator | trivy-system | aqua/trivy-operator 0.39.0 | 1 |
| loki | logging | grafana-community/loki 22.1.1 (monolithic) | 1 |
| alloy | logging | grafana/alloy 1.17.0 | 2 |
| juice-shop | apps | `apps/juice-shop/manifests` | 2 |

Kyverno enforces the Pod Security Standards baseline in every namespace except the platform ones (kube-system, kyverno, argocd, falco, trivy-system, monitoring, logging), so a privileged pod in `apps` is rejected.

## Local staging (k3d)

Requirements: Docker Desktop (WSL2), k3d, kubectl, and Helm. The staging cluster has a single node and is sized for a 16 GB laptop with WSL limited to 5 GB RAM / 4 CPU (`%UserProfile%\.wslconfig`).

```powershell
.\k3s\staging\staging.ps1 up     # create cluster, install Argo CD, apply root-dev
.\k3s\staging\staging.ps1 down   # delete the cluster
```

The `dev` overlay deploys only the security components (Kyverno, Falco, Trivy, Juice Shop): with everything enabled the node ran out of memory and the API server timed out. Monitoring is an optional second root Application:

```powershell
kubectl apply -f argocd\root-dev-observability.yaml    # Prometheus, Grafana, Loki, Alloy (~1.3 GB more)
```

The script prints the port-forward commands and the Grafana password. The password is random and only stored in the cluster Secret `monitoring/grafana-admin`.

### Validated in staging (15/12/2026)

Test reports: [TESTS/kubernetes](../TESTS/kubernetes/). Evidence: [EVIDENCE/kubernetes](../EVIDENCE/kubernetes/).

- All Applications Synced/Healthy (security profile and with monitoring).
- Kyverno rejects a privileged pod in `apps` (`disallow-privileged-containers`).
- Falco writes alerts to `/var/log/falco/events.json` (for example *Read sensitive file untrusted* after `cat /etc/shadow`).
- Trivy Operator creates `VulnerabilityReport` resources for the running images.
- Loki receives logs from every namespace; Prometheus has all targets up.
- The K3s audit log is written to `/var/log/kubernetes/audit.log`.

### Troubleshooting

- **`unable to resolve parseableType for ... ServiceMonitor`** after adding monitoring to a running cluster: Argo CD cached the API schemas before the CRDs existed. Restart the controller: `kubectl -n argocd rollout restart statefulset argocd-application-controller`.
- **`Timeout: request did not complete` on CRDs:** the node is out of memory (check swap with `docker exec k3d-sentinel-server-0 free -m`). Turn off the monitoring profile or give WSL more memory.
- If you delete the `monitoring` namespace, recreate the Secret `grafana-admin` before enabling monitoring again.

## Production (K3s nodes)

1. Install K3s on the nodes with the audit flags shown in `k3s/staging/k3d-staging.yaml` and copy `k3s/audit-policy.yaml` to `/etc/rancher/k3s/audit.yaml`.
2. Create the Secret `grafana-admin` in `monitoring` (keys `admin-user`, `admin-password`).
3. `helm upgrade --install argocd argo/argo-cd --version 10.20.12 -n argocd --create-namespace -f argocd/values.yaml`
4. `kubectl apply -f argocd/root-prod.yaml`

## Connection to the SOC (pending SOC servers)

- **Falco → Wazuh:** Falco writes JSON alerts to `/var/log/falco/events.json` on every node; the Wazuh agent on the node reads it with a `localfile` block (`log_format json`).
- **K3s audit → Wazuh:** the API server writes `/var/log/kubernetes/audit.log` on the server node; collect it with the Wazuh agent too.
- **Falco → Shuffle:** enable Falcosidekick with a webhook output when the Shuffle URL exists.
