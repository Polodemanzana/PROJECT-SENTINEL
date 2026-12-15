# K8S-01 — Execution of a Privileged Container

## 1. Identifier and objective

**K8S-01.** Check that a privileged container cannot be started in a company namespace, and that the attempt leaves a trace the SOC can collect.

A privileged container has full access to the node (devices, kernel, other containers), so it is a common way to escape from a container to the host.

## 2. Environment and machines involved

| Item | Value |
|---|---|
| Cluster | Local staging, k3d single node, K3s v1.35.5-k3s1 |
| Namespace | `apps` (company workloads, policies enforced) |
| Tools | Kyverno 1.20.0 (`kyverno-policies` baseline, Enforce), K3s API audit log |
| Date | 15/12/2026 |

## 3. Reproducible procedure

```bash
kubectl -n apps run priv-test --image=alpine --restart=Never --privileged -- sleep 60
kubectl -n apps get pod priv-test
docker exec k3d-sentinel-server-0 grep '"priv-test"' /var/log/kubernetes/audit.log | tail -1
```

On the production nodes, read `/var/log/kubernetes/audit.log` on the server node instead of using `docker exec`.

## 4. Expected result

- The API server rejects the pod before it is created.
- The rejection names the policy `disallow-privileged-containers`.
- The audit log records the `create` request with status `Failure`, the user, and the source IP.

## 5. Alerts and tools that detected the activity

| Tool | Result |
|---|---|
| Kyverno | Denied the request: *Policy disallow-privileged-containers failed: Privileged mode is disallowed.* |
| K3s audit log | Event `verb=create`, `objectRef=apps/pods/priv-test`, `responseStatus.status=Failure` with the Kyverno message, user `system:admin`, and source IP. |
| Wazuh | Pending: the audit log will be collected by the Wazuh agent on the server node. |

## 6. Investigation and response performed

No response was needed: the control is preventive and the pod never existed. The audit event identifies who tried to create it and from where, which is the starting point of an investigation.

## 7. Actual result and evidence

**Passed.** The pod was denied and `kubectl get pod priv-test` returned `NotFound`. The audit log contains the failed request.

Evidence: [2026-12-15_kubernetes_K8S-01_privileged_container.txt](../../EVIDENCE/kubernetes/2026-12-15_kubernetes_K8S-01_privileged_container.txt)

**Detection time:** immediate; the denial is returned in the same API request.

## 8. Conclusion and possible improvements

- Kyverno prevents privileged containers in every non-platform namespace.
- Platform namespaces (`falco`, `monitoring`, `kube-system`, ...) are excluded because they need privileged access; a privileged pod there would only be visible in the audit log.
- Improvements: a Wazuh rule that raises an alert for denied `create` requests in the audit log, and repeating the test on the production nodes.
