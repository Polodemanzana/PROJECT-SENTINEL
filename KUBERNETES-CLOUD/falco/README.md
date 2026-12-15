# Falco — Runtime Threat Detection

Falco is a CNCF runtime security tool. It observes system calls on each node through an eBPF probe and evaluates them against rules, so it detects suspicious behaviour while containers are running: shells inside containers, reading sensitive files, unexpected connections to the Kubernetes API, privilege escalation, and similar activity. In PROJECT SENTINEL it is the detection layer of the Kubernetes block and the source of Kubernetes events for the SOC.

## Main components

| Component | What it is and what it does |
|---|---|
| **Falco (DaemonSet)** | One pod per node that captures system calls with the modern eBPF driver and applies the rules. |
| **Rules** | Conditions on system-call fields (process, file, container, pod). The default ruleset is maintained by the Falco project. |
| **Container plugin** | Enriches events with container and pod metadata from containerd. |
| **Outputs** | Where alerts are sent: stdout, a JSON file, or Falcosidekick (webhooks and other integrations). |

## How Falco works in the project

1. The eBPF probe sends system calls from every container on the node to Falco.
2. When an event matches a rule, Falco produces an alert with the process, file, container, pod, and namespace.
3. Alerts are written as JSON to **`/var/log/falco/events.json`** on the node (and to stdout, which Loki collects).
4. The Wazuh agent installed on each node reads that file and forwards the alerts to the Wazuh Manager.

## Configuration in this repository

[application.yaml](application.yaml) — chart `falcosecurity/falco` 9.2.2 (Falco 0.45.2):

- `driver.kind: modern_ebpf` (needs kernel BTF: `/sys/kernel/btf/vmlinux`).
- JSON output to `/var/log/falco/events.json` through a `hostPath` volume.
- The K3s containerd socket is already in the chart's default CRI socket list.

## Connection to the SOC

| Destination | How | Status |
|---|---|---|
| Wazuh | Wazuh agent on each node with `<localfile><log_format>json</log_format><location>/var/log/falco/events.json</location></localfile>` and custom rules (`falco_rules.xml`) in the Manager | Pending Wazuh agents on the K3s nodes |
| Shuffle | Enable `falcosidekick.enabled: true` and `falcosidekick.config.webhook.address: <Shuffle webhook URL>` | Pending Shuffle |
| Loki / Grafana | Falco stdout collected by Alloy | Working |

**Log rotation:** Falco does not rotate `events.json`. Add a `logrotate` rule with `copytruncate` on every node.

## Evidence and configuration checklist

1. Falco version, driver, and node kernel.
2. Alerts generated in the attack scenarios (see [TESTS/kubernetes](../../TESTS/kubernetes/)).
3. Alerts received in Wazuh.

Staging evidence: [EVIDENCE/kubernetes](../../EVIDENCE/kubernetes/). Sources: [SOURCES.md](SOURCES.md).

**Note:** Falco timestamps are in UTC.
