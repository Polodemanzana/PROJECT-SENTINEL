# K8S-03 — Suspicious Activity Inside a Running Container

## 1. Identifier and objective

**K8S-03.** Check that suspicious activity inside a container that is already running (an attacker reading credentials after gaining a shell) is detected at runtime.

This complements K8S-01 and K8S-02: the container passes the admission policies and the image scan, so detection depends on runtime monitoring.

## 2. Environment and machines involved

| Item | Value |
|---|---|
| Cluster | Local staging, k3d single node, K3s v1.35.5-k3s1 |
| Namespace | `apps` |
| Tools | Falco 0.45.2 (modern eBPF), JSON output to `/var/log/falco/events.json` |
| Date | 15/12/2026 |

## 3. Reproducible procedure

```bash
kubectl -n apps run shell-test --image=alpine --restart=Never -- sleep 300
kubectl -n apps exec shell-test -- sh -c 'cat /etc/shadow > /dev/null'
docker exec k3d-sentinel-server-0 grep shell-test /var/log/falco/events.json | tail -1
kubectl -n apps delete pod shell-test
```

On the production nodes, read `/var/log/falco/events.json` on the node that runs the pod.

## 4. Expected result

Falco raises an alert for reading `/etc/shadow` that includes the process, the command, the container, the image, the pod, and the namespace.

## 5. Alerts and tools that detected the activity

| Tool | Result |
|---|---|
| Falco | Rule **Read sensitive file untrusted**, priority *Warning*: `file=/etc/shadow process=cat command=cat /etc/shadow container_name=shell-test container_image_repository=docker.io/library/alpine k8s_pod_name=shell-test k8s_ns_name=apps`. |
| Loki | The same alert is available in Falco's logs when the monitoring profile is enabled. |
| Wazuh | Pending: the Wazuh agent on each node will read `events.json`. |

## 6. Investigation and response performed

The alert identifies the pod, namespace, image, and exact command, which is enough to isolate or delete the pod. Automated response (Falcosidekick → Shuffle) is pending the Shuffle deployment.

## 7. Actual result and evidence

**Passed.** The alert was written to `events.json` within the same second as the command.

Evidence: [2026-12-15_kubernetes_K8S-03_falco_runtime_detection.txt](../../EVIDENCE/kubernetes/2026-12-15_kubernetes_K8S-03_falco_runtime_detection.txt)

**Detection time:** under 1 second. Falco timestamps are in UTC (17:25:06 UTC = 18:25:06 local time).

## 8. Conclusion and possible improvements

- Runtime detection works with the default Falco rules and K3s metadata enrichment.
- The default rule *Terminal shell in container* only fires for interactive sessions with a TTY (`kubectl exec -it`); the test used a non-interactive command.
- Improvements: forward alerts to Wazuh, add Falcosidekick → Shuffle to isolate the pod automatically, and measure MTTD/MTTR on the production cluster.
