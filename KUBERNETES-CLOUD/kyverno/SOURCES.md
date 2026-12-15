# Kyverno Information Sources

Reference document for the admission and security policies of the PROJECT SENTINEL Kubernetes cluster.

**Usage guideline:** prioritise the official Kyverno documentation and the chart values matching the installed version. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Charts

| Topic | Source | Use in the project |
|---|---|---|
| Pod Security Standards policies | [Kyverno — Pod Security](https://kyverno.io/policies/pod-security) | Baseline and restricted policy sets used by the `kyverno-policies` chart. |
| Policy chart values | [kyverno-policies values](https://github.com/kyverno/kyverno/blob/main/charts/kyverno-policies/values.yaml) | `podSecurityStandard`, `validationFailureAction`, and namespace exclusions (`vpolExclude`). |

## 2. Applying These Sources to the TFG

1. Enforce the baseline profile everywhere except the platform namespaces that need privileged access.
2. Test the "privileged container" attack scenario in the `apps` namespace and keep the denial message as evidence.
3. Record every policy exception and the reason for it.

## 3. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Pod Security Standards with Kyverno in staging | Charts kyverno and kyverno-policies 3.10.0 (Kyverno v1.20.0) | kyverno-policies chart values | Baseline in Enforce mode, excluding kube-system, kyverno, argocd, falco, trivy-system, monitoring, and logging. A privileged pod in `apps` was denied by `disallow-privileged-containers`. Kyverno and kube-prometheus-stack need `ServerSideApply=true` in Argo CD because of their large CRDs. |

---
The sources above are technical references. Final configurations and results must be documented in the relevant installation and evidence sections of the repository.
