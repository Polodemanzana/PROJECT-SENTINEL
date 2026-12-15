# Cowrie Information Sources

Reference document for designing, deploying, configuring, integrating, and validating the Cowrie honeypot within PROJECT SENTINEL.

**Usage guideline:** prioritise the official Cowrie documentation and use the documentation matching the installed release. Cowrie must remain isolated from production-like systems and sensitive networks. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Cowrie Documentation](https://docs.cowrie.org/en/stable/) | Main technical reference. |
| Introduction | [Cowrie README](https://docs.cowrie.org/en/stable/README.html) | Understand Cowrie's SSH/Telnet honeypot capabilities. |
| Architecture and components | [Cowrie documentation](https://docs.cowrie.org/en/stable/) | Review supported modes, logging, and output plugins. |

## 2. Installation and Configuration

| Topic | Source | Use in the project |
|---|---|---|
| Installation | [Installing Cowrie](https://docs.cowrie.org/en/stable/INSTALL.html) | Deploy Cowrie using the supported installation method. |
| Configuration | [Configuration reference](https://docs.cowrie.org/en/stable/INSTALL.html) | Configure listeners, authentication simulation, and honeypot behaviour. |
| Proxy mode | [Proxy mode](https://docs.cowrie.org/en/stable/PROXY.html) | Understand optional proxy operation; use only if required by the design. |
| Troubleshooting | [Cowrie documentation](https://docs.cowrie.org/en/stable/) | Consult the relevant troubleshooting guidance. |

## 3. Logging and Captured Activity

| Topic | Source | Use in the project |
|---|---|---|
| JSON output | [Cowrie README](https://docs.cowrie.org/en/stable/README.html) | Locate and interpret structured Cowrie event logs. |
| Output plugins | [Cowrie documentation](https://docs.cowrie.org/en/stable/) | Review supported methods for exporting honeypot events. |
| Session recordings | [Cowrie README](https://docs.cowrie.org/en/stable/README.html) | Understand terminal session logs and replay utilities. |
| Downloaded files | [Cowrie README](https://docs.cowrie.org/en/stable/README.html) | Locate files transferred during honeypot sessions. |

## 4. Integration with PROJECT SENTINEL

| Topic | Source | Use in the project |
|---|---|---|
| Wazuh log collection | [Wazuh log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/index.html) | Collect Cowrie JSON or text logs through a suitable agent or forwarding method. |
| Wazuh localfile configuration | [Wazuh localfile reference](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/localfile.html) | Configure collection of the selected Cowrie log files. |
| Threat intelligence | [MISP documentation](https://www.misp-project.org/documentation/) | Enrich relevant indicators only when there is a justified match. |

## 5. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| SSH interaction | [Installing Cowrie](https://docs.cowrie.org/en/stable/INSTALL.html) | Connect from an authorised test machine and verify that the session is recorded. |
| Failed authentication | [Cowrie configuration](https://docs.cowrie.org/en/stable/INSTALL.html) | Perform controlled login attempts and inspect the resulting events. |
| Command interaction | [Cowrie README](https://docs.cowrie.org/en/stable/README.html) | Execute harmless commands in the simulated shell and verify session logs. |
| Central log collection | [Wazuh log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/index.html) | Confirm that Cowrie events reach the SOC. |

## 6. Official Repositories and Community

- [Cowrie on GitHub](https://github.com/cowrie/cowrie): source code.
- [Cowrie documentation source](https://github.com/cowrie/cowrie/tree/main/docs): documentation and examples.

## 7. Applying These Sources to the TFG

1. Deploy Cowrie on a dedicated, isolated virtual machine or isolated network segment.
2. Do not expose the honeypot to internal administrative networks or real credentials.
3. Restrict outbound access and define safe management access.
4. Configure the required SSH/Telnet services and verify that the honeypot does not expose the underlying host.
5. Validate local event and session recording before forwarding logs.
6. Forward only the selected logs to Wazuh and preserve evidence of controlled interactions.
7. Treat downloaded files and captured indicators as untrusted; do not execute them on ordinary lab systems.

## 8. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | Cowrie installation, configuration, and output documentation | References selected for the planned honeypot deployment. |

---

The sources above are technical references. Record the actual installation method, version, listening ports, isolation controls, enabled output plugins, and test evidence in the relevant installation and evidence documents.
