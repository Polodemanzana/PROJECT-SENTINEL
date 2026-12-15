# Argo CD Information Sources

Reference document for the GitOps deployment of the Kubernetes components within PROJECT SENTINEL.

**Usage guideline:** prioritise the official Argo CD documentation for the installed release branch. Initial consultation date: 15 December 2026.

## 1. Main Documentation

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Argo CD Documentation](https://argo-cd.readthedocs.io/) | Main technical reference. |
| Cluster bootstrapping | [Cluster bootstrapping (app of apps)](https://argo-cd.readthedocs.io/en/release-3.3/operator-manual/cluster-bootstrapping/) | One root Application that creates the Applications of every component. |

## 2. Repository Layout and Environments

| Topic | Source | Use in the project |
|---|---|---|
| App-of-apps example | [hendrikmaus/argo-cd-app-of-apps](https://github.com/hendrikmaus/argo-cd-app-of-apps) | Local (k3d) app-of-apps example using sync waves to order dependencies. |
| App-of-apps pattern | [CNCF — App of Apps pattern in Argo CD](https://www.cncf.io/blog/2025/10/07/managing-kubernetes-workloads-using-the-app-of-apps-pattern-in-argocd-2/) | Explanation of the pattern and how to structure child Applications. |

**Project notes:** one root Application per environment, each pointing at its Kustomize overlay (`dev` = k3d staging, `prod` = K3s nodes). kube-prometheus-stack and Kyverno ship very large CRDs, so their Applications need `syncOptions: [ServerSideApply=true]`.

## 3. Applying These Sources to the TFG

1. Install Argo CD once by hand, then let the root Application manage everything else.
2. Use sync waves: policies first, then monitoring, then security tools, then workloads.
3. Never store repository credentials in Git; create them as Secrets in the cluster.
4. Record every synchronisation issue and its fix.

## 4. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | GitOps layout with app of apps and Kustomize overlays | Pending deployment | Argo CD cluster bootstrapping, hendrikmaus/argo-cd-app-of-apps, CNCF blog | Root Application per environment and sync waves selected. |
| 15/12/2026 | Argo CD installation and app of apps | Chart argo/argo-cd 10.20.12 (Argo CD v3.6.6) | Argo CD chart default values; cluster bootstrapping documentation | Installed without Dex and notifications; Application health check added so sync waves wait for child apps. Known issue: after adding new CRDs to a running cluster the application controller must be restarted. |

---
The sources above are technical references. Final configurations and results must be documented in the relevant installation and evidence sections of the repository.
