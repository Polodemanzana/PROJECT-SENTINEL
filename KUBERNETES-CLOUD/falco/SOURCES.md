# Falco Information Sources

Reference document for deploying Falco on K3s and forwarding its events to the PROJECT SENTINEL SOC.

**Usage guideline:** Falco documentation is versioned per release (`v0-xx.falco.org`). Always check the page matching the installed Falco and Helm chart version. Initial consultation date: 15 December 2026.

## 1. Installation on K3s

| Topic | Source | Use in the project |
|---|---|---|
| Environments (K3s) | [Falco v0.40 — Environments](https://v0-40.falco.org/docs/setup/enviroments) | K3s uses a different container runtime socket than Falco's default. |
| Environments (Helm flags) | [Falco v0.38 — Environments](https://v0-38.falco.org/docs/setup/enviroments/) | Helm values `collectors.containerd.enabled=true` and `collectors.containerd.socket=/run/k3s/containerd/containerd.sock`. |
| Helm chart | [Falco chart README](https://github.com/falcosecurity/charts/blob/master/charts/falco/README.md) | Check the exact value names for the installed chart version; they changed between versions. |

## 2. Integration with PROJECT SENTINEL

| Topic | Source | Use in the project |
|---|---|---|
| Wazuh integration | [Cloud native security with Wazuh and Falco](https://wazuh.com/blog/cloud-native-security-with-wazuh-and-falco/) | Falco writes JSON events to a file, the Wazuh agent reads it with `localfile` (json), and custom rules in `falco_rules.xml` raise the alerts. Written for Wazuh 4.11.1. |
| Falco + Wazuh DaemonSet | [sochub/falco-wazuh](https://github.com/sochub/falco-wazuh) | Community example packaging Falco and the Wazuh agent together; minimal documentation. |

**Project notes:** no native Falcosidekick output to Wazuh was found. Falcosidekick will send a webhook to Shuffle for automated response, and the file output will feed Wazuh.

## 3. Applying These Sources to the TFG

1. Confirm the node kernel supports the modern eBPF driver before deploying.
2. Set the K3s containerd socket so events include container and pod metadata.
3. Validate detections locally (for example, a privileged container or a shell in a pod) before forwarding to Wazuh.
4. Record the Falco version, enabled rules, and test evidence.

## 4. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Falco on K3s (containerd socket) | Pending deployment | Falco v0.38/v0.40 environments pages and chart README | Socket path confirmed; Helm value name must be checked against the chart version. |
| 15/12/2026 | Falco → Wazuh forwarding | Pending deployment | Wazuh blog and sochub/falco-wazuh | File + Wazuh agent method selected; no Falcosidekick output for Wazuh found. |
| 15/12/2026 | Falco deployment in staging | Chart falcosecurity/falco 9.2.2 (Falco 0.45.2), modern eBPF driver | [Falco chart values](https://github.com/falcosecurity/charts/blob/master/charts/falco/values.yaml) | The K3s socket is already in the chart default CRI list. JSON file output validated (`Read sensitive file untrusted` after reading `/etc/shadow`). Falcosidekick left disabled until the Shuffle URL exists. |

---
The sources above are technical references. Final configurations and results must be documented in the relevant installation and evidence sections of the repository.
