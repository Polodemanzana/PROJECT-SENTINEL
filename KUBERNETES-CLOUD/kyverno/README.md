# Kyverno — Admission and Security Policies

Kyverno is a CNCF policy engine for Kubernetes. It runs as an admission webhook: every request to create or change a resource passes through Kyverno, which can allow it, deny it, or modify it according to policies. In PROJECT SENTINEL it is the **prevention** layer of the Kubernetes block: insecure workloads are rejected before they run.

## Main components

| Component | What it is and what it does |
|---|---|
| **Admission controller** | Webhook that validates and mutates requests to the Kubernetes API. |
| **Background controller** | Applies generate and mutate-existing policies to resources that already exist. |
| **Reports controller** | Writes PolicyReports with the result of every policy on every resource. |
| **Cleanup controller** | Deletes resources according to cleanup policies. |
| **Policies** | Pod Security Standards (baseline profile) from the `kyverno-policies` chart. |

## How Kyverno works in the project

1. A user or Argo CD sends a request to create a pod.
2. Kyverno evaluates the baseline policies: no privileged containers, no host namespaces, no `hostPath` volumes, no host ports, no added capabilities, and similar rules.
3. If a policy fails in an enforced namespace, the request is **denied** with the policy name and reason, and the denial is recorded in the K3s audit log (collected by Wazuh).

## Configuration in this repository

[application.yaml](application.yaml) — charts `kyverno` and `kyverno-policies` 3.10.0 (Kyverno v1.20.0):

- `podSecurityStandard: baseline` with `validationFailureAction: Enforce`.
- Excluded namespaces (they need privileged access): `kube-system`, `kyverno`, `argocd`, `falco`, `trivy-system`, `monitoring`, `logging`.
- Any other namespace, including `apps`, is enforced.

When a new platform namespace needs an exception, add it to `vpolExclude.excludeNamespaces` and record the reason.

## Evidence and configuration checklist

1. List of active policies (`kubectl get validatingpolicies`).
2. Privileged container denied in `apps` (scenario K8S-01 in [TESTS/kubernetes](../../TESTS/kubernetes/)).
3. Every exception and its justification.

Staging evidence: [EVIDENCE/kubernetes](../../EVIDENCE/kubernetes/). Sources: [SOURCES.md](SOURCES.md).
