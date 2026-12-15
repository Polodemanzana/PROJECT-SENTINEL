# K8S-02 — Deployment of a Vulnerable Image

## 1. Identifier and objective

**K8S-02.** Check that a container image with known vulnerabilities is detected automatically when it is deployed in the cluster.

## 2. Environment and machines involved

| Item | Value |
|---|---|
| Cluster | Local staging, k3d single node, K3s v1.35.5-k3s1 |
| Workload | OWASP Juice Shop `bkimminich/juice-shop:v19.1.1` (intentionally vulnerable) in `apps` |
| Tools | Argo CD (deployment), Trivy Operator 0.37.0 with the built-in Trivy server |
| Date | 15/12/2026 |

## 3. Reproducible procedure

1. Deploy Juice Shop through Argo CD (Application `juice-shop`, path `KUBERNETES-CLOUD/apps/juice-shop/manifests`).
2. Wait for the Trivy scan job to finish (a few minutes on the first scan).
3. Read the report:

```bash
kubectl -n apps get vulnerabilityreports \
  -o custom-columns=NAME:.metadata.name,IMAGE:.report.artifact.repository,TAG:.report.artifact.tag,CRITICAL:.report.summary.criticalCount,HIGH:.report.summary.highCount
```

## 4. Expected result

- Trivy Operator creates a `VulnerabilityReport` for the Juice Shop container without manual action.
- The report lists critical and high vulnerabilities with the affected package and the fixed version.

## 5. Alerts and tools that detected the activity

| Tool | Result |
|---|---|
| Trivy Operator | `VulnerabilityReport` for `bkimminich/juice-shop:v19.1.1`: **50 critical, 238 high, 108 medium, 23 low**. |
| Prometheus / Grafana | Counts available through the Trivy metrics when the monitoring profile is enabled. |

Examples of critical findings: CVE-2026-33937 (handlebars, remote code execution), CVE-2015-9235 (jsonwebtoken, verification bypass), CVE-2019-10744 (lodash, prototype pollution), CVE-2026-31789 (OpenSSL).

## 6. Investigation and response performed

The image is intentionally vulnerable and is kept as the attack target. In a real case the response would be to update the affected packages, or to block the image with a Kyverno image-verification policy.

## 7. Actual result and evidence

**Passed.** The report was generated automatically. Trivy scanned 26 workloads in the cluster in total, including the platform components.

Evidence: [2026-12-15_kubernetes_K8S-02_vulnerable_image.txt](../../EVIDENCE/kubernetes/2026-12-15_kubernetes_K8S-02_vulnerable_image.txt)

**Detection time:** minutes (scan job duration). With one concurrent scan in staging, the first full scan of the cluster takes longer.

## 8. Conclusion and possible improvements

- Vulnerable images are detected automatically, but they are not blocked: Trivy reports and Kyverno would have to enforce.
- Improvements: send critical findings to the SOC (Wazuh or TheHive) and show them on the custom dashboard; consider a policy that blocks images with critical vulnerabilities outside the `apps` demo namespace.
