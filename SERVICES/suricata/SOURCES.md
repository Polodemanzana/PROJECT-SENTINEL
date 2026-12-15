# Suricata Information Sources

Reference document for designing, deploying, configuring, integrating, and validating Suricata within PROJECT SENTINEL.

**Usage guideline:** prioritise the official Suricata documentation and select the documentation branch matching the version installed in the lab. The `latest` documentation may change over time. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Suricata Documentation](https://docs.suricata.io/en/latest/) | Main technical reference. |
| Introduction | [What is Suricata?](https://docs.suricata.io/en/latest/what-is-suricata.html) | Understand Suricata's role as an IDS, IPS, and network security monitoring engine. |
| User guide | [User Guide](https://docs.suricata.io/en/latest/userguide/index.html) | Main configuration and operation reference. |
| Architecture and modes | [Running Suricata](https://docs.suricata.io/en/latest/ manpages/suricata.html) | Review operating modes and execution options. |

## 2. Installation and Configuration

| Topic | Source | Use in the project |
|---|---|---|
| Installation | [Installation Guide](https://docs.suricata.io/en/latest/install.html) | Install Suricata on the selected Linux server. |
| Quick start | [Quickstart](https://docs.suricata.io/en/latest/quickstart.html) | Perform an initial deployment and validation. |
| Configuration | [Configuration](https://docs.suricata.io/en/latest/configuration/suricata-yaml.html) | Configure network interfaces, HOME_NET, outputs, and detection settings. |
| Command-line options | [Suricata man page](https://docs.suricata.io/en/latest/manpages/suricata.html) | Check supported command-line parameters. |
| Troubleshooting | [Troubleshooting](https://docs.suricata.io/en/latest/troubleshooting.html) | Diagnose startup, capture, and rule-loading issues. |

## 3. Rules and Detection

| Topic | Source | Use in the project |
|---|---|---|
| Rule format | [Rule format](https://docs.suricata.io/en/latest/rules/intro.html) | Understand signatures and create controlled detection rules. |
| Rule keywords | [Rule keywords](https://docs.suricata.io/en/latest/rules/) | Reference supported rule conditions and actions. |
| Rule management | [Suricata-Update](https://docs.suricata.io/en/latest/rule-management/suricata-update.html) | Download, update, and manage rule sources. |
| Rule testing | [Rule testing](https://docs.suricata.io/en/latest/rule-management/rule-reload.html) | Validate rule changes and reload behaviour. |

## 4. Logging and Event Output

| Topic | Source | Use in the project |
|---|---|---|
| EVE JSON | [EVE JSON Output](https://docs.suricata.io/en/latest/output/eve/index.html) | Understand the JSON event stream used for centralised analysis. |
| Logging configuration | [Output configuration](https://docs.suricata.io/en/latest/output/index.html) | Enable and configure relevant event outputs. |
| Statistics | [Statistics](https://docs.suricata.io/en/latest/performance/statistics.html) | Review capture and detection performance. |

## 5. Integration with PROJECT SENTINEL

| Topic | Source | Use in the project |
|---|---|---|
| Wazuh integration | [Wazuh Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/network-ids-integration.html) | Configure Wazuh to collect Suricata EVE JSON events. |
| JSON event format | [EVE JSON Output](https://docs.suricata.io/en/latest/output/eve/eve-json-format.html) | Identify fields available for alert analysis and dashboard use. |
| AF_PACKET capture | [AF_PACKET](https://docs.suricata.io/en/latest/capture-hardware/af-packet.html) | Reference packet capture configuration on Linux interfaces. |

## 6. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| Port scan detection | [Rule format](https://docs.suricata.io/en/latest/rules/intro.html) | Generate an authorised scan in the isolated lab and verify the corresponding event. |
| Suspicious network traffic | [EVE JSON Output](https://docs.suricata.io/en/latest/output/eve/index.html) | Generate controlled traffic and inspect EVE events. |
| Rule update | [Suricata-Update](https://docs.suricata.io/en/latest/rule-management/suricata-update.html) | Update rules and verify that they load successfully. |
| Wazuh event ingestion | [Wazuh Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/network-ids-integration.html) | Confirm that Suricata events appear in Wazuh. |

## 7. Official Repositories and Community

- [Suricata on GitHub](https://github.com/OISF/suricata): source code.
- [Suricata-Update on GitHub](https://github.com/OISF/suricata-update): rule management tool.
- [Emerging Threats Open Rules](https://rules.emergingthreats.net/): community rule source; review licensing and suitability before use.

## 8. Applying These Sources to the TFG

1. Confirm the operating system, network interface, and Suricata version before installation.
2. Define HOME_NET and the interfaces to monitor according to the final network design.
3. Enable only the event outputs required for the project, especially EVE JSON.
4. Install and update a suitable ruleset before running detection tests.
5. Validate alerts locally before forwarding events to Wazuh.
6. Record the ruleset, configuration changes, test traffic, and resulting alerts.
7. Monitor resource usage and packet drops during tests.

## 9. Consultation and Version Log

Complete this log whenever a source is used for a specific installation, configuration change, or test.

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | Suricata User Guide, Installation Guide, EVE JSON, and Wazuh integration guide | References selected for the planned Suricata deployment. |

---

The sources above are technical references. Record the actual installed version, interface names, HOME_NET, enabled rules, configuration files, and test evidence in the relevant installation and evidence documents.
