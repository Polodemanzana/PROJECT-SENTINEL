# Zeek Information Sources

Reference document for designing, deploying, configuring, integrating, and validating Zeek within PROJECT SENTINEL.

**Usage guideline:** prioritise the official Zeek documentation and use the documentation version corresponding to the installed release. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Zeek Documentation — Book of Zeek](https://docs.zeek.org/en/current/) | Main technical reference. |
| Introduction | [What is Zeek?](https://docs.zeek.org/en/current/about.html) | Understand Zeek's role in network security monitoring and traffic analysis. |
| Architecture | [Zeek architecture](https://docs.zeek.org/en/current/about.html#architecture) | Understand Zeek's event-driven architecture. |
| Quick start | [Quick Start Guide](https://docs.zeek.org/en/current/quickstart.html) | Run an initial capture and inspect generated logs. |

## 2. Installation and Operation

| Topic | Source | Use in the project |
|---|---|---|
| Installation | [Installing Zeek](https://docs.zeek.org/en/current/install.html) | Install Zeek on the selected Linux server. |
| Running Zeek | [Invoking Zeek](https://docs.zeek.org/en/current/quickstart.html#invoking-zeek) | Execute Zeek against an interface or packet capture. |
| ZeekControl | [ZeekControl](https://docs.zeek.org/en/current/tutorial/invoking-zeekctl.html) | Manage Zeek deployments and processes. |
| Cluster deployment | [Cluster Setup](https://docs.zeek.org/en/current/cluster/index.html) | Reference for scaling beyond a single sensor. |
| Troubleshooting | [Troubleshooting](https://docs.zeek.org/en/current/troubleshooting.html) | Diagnose deployment and analysis issues. |

## 3. Logs and Network Analysis

| Topic | Source | Use in the project |
|---|---|---|
| Logging framework | [Logging Framework](https://docs.zeek.org/en/current/frameworks/logging.html) | Understand how Zeek generates and manages logs. |
| Common logs | [Common Zeek Logs](https://docs.zeek.org/en/current/reference/logs/index.html) | Interpret conn.log, dns.log, http.log, ssl.log, and other records. |
| Log formats | [Log formats](https://docs.zeek.org/en/current/frameworks/logging.html#log-formats) | Configure and interpret structured output. |
| Packet analysis | [Packet analysis](https://docs.zeek.org/en/current/quickstart.html) | Use packet captures to validate protocol analysis. |

## 4. Scripting and Extensions

| Topic | Source | Use in the project |
|---|---|---|
| Scripting language | [Zeek Script Reference](https://docs.zeek.org/en/current/reference/index.html) | Understand the language used to extend analysis. |
| Scripts and events | [Zeek scripting](https://docs.zeek.org/en/current/scripting/index.html) | Develop or adapt event-based detections if required. |
| Package manager | [Zeek Package Manager](https://docs.zeek.org/projects/package-manager/en/stable/) | Review and manage optional packages. |

## 5. Integration with PROJECT SENTINEL

| Topic | Source | Use in the project |
|---|---|---|
| Structured logs | [Logging Framework](https://docs.zeek.org/en/current/frameworks/logging.html) | Identify fields and formats suitable for central collection. |
| Wazuh collection | [Wazuh log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/index.html) | Configure collection of Zeek log files where appropriate. |
| Custom log collection | [Wazuh localfile reference](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/localfile.html) | Configure the Wazuh agent to read selected Zeek logs. |

## 6. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| Connection analysis | [Common Zeek Logs](https://docs.zeek.org/en/current/reference/logs/index.html) | Generate controlled connections and inspect conn.log. |
| DNS visibility | [Common Zeek Logs](https://docs.zeek.org/en/current/reference/logs/index.html) | Perform test DNS queries and inspect dns.log. |
| HTTP visibility | [Common Zeek Logs](https://docs.zeek.org/en/current/reference/logs/index.html) | Generate authorised HTTP traffic and inspect http.log. |
| Central log collection | [Wazuh log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/index.html) | Confirm that selected Zeek events are collected centrally. |

## 7. Official Repositories and Community

- [Zeek on GitHub](https://github.com/zeek/zeek): source code.
- [Zeek documentation on GitHub](https://github.com/zeek/zeek-docs): documentation source.
- [Zeek package registry](https://packages.zeek.org/): community packages.

## 8. Applying These Sources to the TFG

1. Define which network segment or traffic source Zeek will monitor.
2. Install a release supported by the selected operating system.
3. Validate packet visibility before enabling additional scripts.
4. Identify which logs are useful for the project and avoid collecting unnecessary data.
5. Configure central collection only after local log generation is verified.
6. Document how Zeek complements Suricata: Zeek provides rich protocol and connection metadata, while Suricata focuses on signature- and rule-based detection.
7. Record sample logs and resource usage from controlled tests.

## 9. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | Book of Zeek, installation, logging, and scripting documentation | References selected for the planned Zeek deployment. |

---

Record the actual release, monitored interface, enabled logs, scripts, and test evidence in the relevant installation and evidence documents.
