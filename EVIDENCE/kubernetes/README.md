# Kubernetes Evidence

Command outputs captured on the local staging cluster (k3d, single node, K3s v1.35.5-k3s1). Each file starts with the capture date and lists every command followed by its output.

| File | Content | Related test |
|---|---|---|
| [2026-12-15_kubernetes_cluster_status.txt](2026-12-15_kubernetes_cluster_status.txt) | Node, pods in every namespace, and Argo CD Applications | — |
| [2026-12-15_kubernetes_K8S-01_privileged_container.txt](2026-12-15_kubernetes_K8S-01_privileged_container.txt) | Kyverno policies, denied privileged pod, and audit log entry | [K8S-01](../../TESTS/kubernetes/K8S-01_privileged_container.md) |
| [2026-12-15_kubernetes_K8S-02_vulnerable_image.txt](2026-12-15_kubernetes_K8S-02_vulnerable_image.txt) | Trivy VulnerabilityReport for Juice Shop and critical CVEs | [K8S-02](../../TESTS/kubernetes/K8S-02_vulnerable_image.md) |
| [2026-12-15_kubernetes_K8S-03_falco_runtime_detection.txt](2026-12-15_kubernetes_K8S-03_falco_runtime_detection.txt) | Reading `/etc/shadow` in a container and the Falco alert | [K8S-03](../../TESTS/kubernetes/K8S-03_runtime_detection.md) |

**Notes on the cluster status capture:** Juice Shop was deployed from the pull request branch through a temporary Application (`juice-shop-branch`), because the `juice-shop` Application points at `main` and the manifests are not there until the pull request is merged. That is why `juice-shop` shows `Unknown` in the capture.

Screenshots of the Argo CD and Grafana interfaces are still pending.
