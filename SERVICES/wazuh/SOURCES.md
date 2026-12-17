# Wazuh Information Sources

Reference document for designing, deploying, administering, integrating, and validating Wazuh within PROJECT SENTINEL.

**Usage guideline:** prioritise official Wazuh documentation and always consult the documentation matching the installed version. Pages under `/current/` may change with new releases. Initial access date: 1 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation portal | [Wazuh Documentation](https://documentation.wazuh.com/current/) | General index and technical reference. |
| Introduction | [Getting started](https://documentation.wazuh.com/current/getting-started/index.html) | Concepts, capabilities, and getting started. |
| Architecture | [Wazuh architecture](https://documentation.wazuh.com/current/getting-started/architecture.html) | Agent → Server → Indexer → Dashboard workflow and communication ports. |
| Components | [Wazuh components](https://documentation.wazuh.com/current/getting-started/components/index.html) | Roles of the agent, server, indexer, and dashboard. |
| Wazuh Server | [Wazuh server component](https://documentation.wazuh.com/current/getting-started/components/wazuh-server.html) | Event analysis, rules, and alerts. |
| Wazuh Indexer | [Wazuh indexer component](https://documentation.wazuh.com/current/getting-started/components/wazuh-indexer.html) | Alert indexing and storage. |
| Wazuh Dashboard | [Wazuh dashboard component](https://documentation.wazuh.com/current/getting-started/components/wazuh-dashboard.html) | Visualisation, agent management, and administration. |

## 2. Installation, Requirements, and Maintenance

| Topic | Source | Use in the project |
|---|---|---|
| All-in-One quickstart | [Quickstart](https://documentation.wazuh.com/current/quickstart.html) | Lab installation with all central components on a single server. |
| Full guide | [Installation guide](https://documentation.wazuh.com/current/installation-guide/index.html) | Step-by-step installation, distributed deployments, and agents. |
| Requirements | [Quickstart — requirements](https://documentation.wazuh.com/current/quickstart.html) | Check CPU, RAM, storage, and supported operating systems before expanding the lab. |
| Upgrades | [Upgrade guide](https://documentation.wazuh.com/current/upgrade-guide/index.html) | Upgrade central components and agents in a controlled manner. |
| Backups | [Backup guide](https://documentation.wazuh.com/current/user-manual/backup/index.html) | Back up and restore central components and agents. |
| Troubleshooting | [Troubleshooting](https://documentation.wazuh.com/current/user-manual/troubleshooting/index.html) | Diagnose installation, communication, and service issues. |

## 3. Windows/Linux Agents and Endpoints

| Topic | Source | Use in the project |
|---|---|---|
| Agent installation | [Wazuh agent installation](https://documentation.wazuh.com/current/installation-guide/wazuh-agent/index.html) | Install the agent on Windows Server, Windows 11, and Linux servers. |
| Agent management | [Wazuh agent — user manual](https://documentation.wazuh.com/current/user-manual/agent/index.html) | Agent deployment, enrolment, connectivity, status, and management. |
| Registration/enrolment | [Agent enrollment](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/index.html) | Enrol endpoints with the Manager and troubleshoot enrolment issues. |
| Centralised configuration | [Centralized configuration (agent.conf)](https://documentation.wazuh.com/current/user-manual/reference/centralized-configuration.html) | Apply common configurations to agent groups from the server. |
| Local configuration | [Local configuration (ossec.conf)](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/index.html) | Configure modules and log sources on each endpoint. |

## 4. Detection and Monitoring Capabilities

| Capability | Source | Application in PROJECT SENTINEL |
|---|---|---|
| Capabilities overview | [Capabilities](https://documentation.wazuh.com/current/user-manual/capabilities/index.html) | Main reference for enabling and configuring modules. |
| Log collection | [Log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/index.html) | Collect events from Windows, Linux, and applications. |
| Syslog reception | [Configuring syslog](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/syslog.html) | Receive logs from OPNsense, Suricata, or other supported devices. |
| File Integrity Monitoring | [FIM](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/index.html) | Detect the creation, modification, and deletion of critical files. |
| Security Configuration Assessment | [SCA](https://documentation.wazuh.com/current/user-manual/capabilities/sec-config-assessment/index.html) | Check insecure configurations and hardening measures. |
| Vulnerability detection | [Vulnerability detection](https://documentation.wazuh.com/current/user-manual/capabilities/vulnerability-detection/index.html) | Identify vulnerable software on inventoried endpoints. |
| System inventory | [System inventory](https://documentation.wazuh.com/current/user-manual/capabilities/system-inventory/index.html) | Collect operating-system, package, process, and other endpoint data. |
| Container monitoring | [Container security](https://documentation.wazuh.com/current/user-manual/capabilities/container-security/index.html) | Explore Docker monitoring as part of the container-security workstream. |
| Active Response | [Active Response](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/index.html) | Execute automated actions for selected alerts, with safety controls. |

## 5. Rules, Decoders, and Event Analysis

| Topic | Source | Use in the project |
|---|---|---|
| Analysis engine | [Data analysis](https://documentation.wazuh.com/current/user-manual/ruleset/index.html) | Understand the collection, decoding, rule evaluation, and alert-generation workflow. |
| Rules | [Rules](https://documentation.wazuh.com/current/user-manual/ruleset/rules/index.html) | Review existing rules and create custom rules for the attack scenarios. |
| Custom rules | [Custom rules](https://documentation.wazuh.com/current/user-manual/ruleset/rules/custom.html) | Create and store custom detection rules without modifying the vendor ruleset. |
| XML rule syntax | [Rules syntax](https://documentation.wazuh.com/current/user-manual/ruleset/ruleset-xml-syntax/rules.html) | Reference for rule IDs, levels, parent conditions, fields, groups, descriptions, and matching expressions. |
| Decoders | [Decoders](https://documentation.wazuh.com/current/user-manual/ruleset/decoders/index.html) | Interpret logs from services and external tools. |
| Custom decoders | [Custom decoders](https://documentation.wazuh.com/current/user-manual/ruleset/decoders/custom.html) | Create or adapt decoders when the default decoders do not extract the required fields. |
| Rule testing | [Testing decoders and rules](https://documentation.wazuh.com/current/user-manual/ruleset/testing.html) | Validate decoders and rules against sample events before deploying them. |
| Logtest command | [wazuh-logtest reference](https://documentation.wazuh.com/current/user-manual/reference/tools/wazuh-logtest.html) | Command-line options for checking rule matches and debugging. |
| MITRE ATT&CK | [MITRE ATT&CK mapping](https://documentation.wazuh.com/current/user-manual/ruleset/mitre.html) | Map alerts and detected techniques to MITRE ATT&CK. |

**Custom ruleset note:** the PROJECT SENTINEL Linux, Windows, and correlation rules are maintained as project files. For the installed Wazuh 4.14.10 legacy ruleset, deployment and testing must follow the matching 4.x documentation and the instructions in the project rules README. Do not edit vendor files under `/var/ossec/ruleset/rules/`; use `/var/ossec/etc/rules/` for custom rules. The documentation under `/current/` can evolve, so check version-specific compatibility before applying instructions.

## 6. API, External Integrations, and Email Notifications

| Topic | Source | Use in the project |
|---|---|---|
| REST API | [Wazuh server API](https://documentation.wazuh.com/current/user-manual/api/index.html) | Query alerts, agents, status, and inventory, and manage actions from the custom dashboard. |
| Endpoint reference | [API reference](https://documentation.wazuh.com/current/user-manual/api/reference.html) | Review available parameters and operations. |
| External API integration | [External API integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Configure Wazuh Integrator to forward selected alerts to external services. |
| Integration configuration | [integration — ossec.conf reference](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/integration.html) | Reference for the `<integration>` block, filters, JSON alert format, and custom integration naming. |
| Custom integration scripts | [External API integration — custom integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Follow the Wazuh requirements for script location, executable permissions, ownership, interpreter line, arguments, and JSON alert parsing. |
| Shuffle integration | [Wazuh — Shuffle integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html#shuffle) | Send alerts to SOAR workflows through a webhook. |
| MISP integration | [Threat hunting](https://documentation.wazuh.com/current/getting-started/use-cases/threat-hunting.html) | Reference for enriching alerts with indicators of compromise. |
| Network IDS integration | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/integrate-network-ids.html) | Incorporate events from IDS tools into Wazuh analysis. |

**PROJECT SENTINEL email integration:** the custom script `custom-gmail-html` is configured as a Wazuh custom integration and receives an alert JSON file from the Integrator. It filters for level 15 or higher and sends a multipart plain-text/HTML email through Gmail SMTP. The Gmail SMTP transport and Python implementation references are recorded in `SERVICES/python/SOURCES.md`. The real SMTP credentials are stored outside the repository in `/var/ossec/etc/email-notifier.env` and must never be committed.

## 7. Practical Use Cases for Lab Validation

| Use case | Source | Proposed test |
|---|---|---|
| Brute force | [Detecting a brute-force attack](https://documentation.wazuh.com/current/proof-of-concept-guide/detecting-brute-force-attack.html) | Generate controlled failed authentication attempts and verify the alert. |
| File modification | [FIM use cases](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/use-cases.html) | Modify a monitored file and verify the event. |
| Vulnerability detection | [Vulnerability detection](https://documentation.wazuh.com/current/user-manual/capabilities/vulnerability-detection/index.html) | Check the inventory and reported vulnerabilities. |
| IDS integration | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/integrate-network-ids.html) | Send IDS events and verify their analysis in Wazuh. |
| Suspicious command execution | [Monitoring execution of malicious commands](https://documentation.wazuh.com/current/proof-of-concept-guide/monitoring-malicious-commands.html) | Run non-destructive test commands and verify detection. |
| Automated response | [Active Response use cases](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/active-response.html) | Validate a response in an isolated environment before connecting it to the firewall. |
| Custom rule validation | [Testing decoders and rules](https://documentation.wazuh.com/current/user-manual/ruleset/testing.html) | Submit representative Linux and Windows log samples to `wazuh-logtest` and confirm the expected rule ID and level. |
| Custom email notification | [Custom integration documentation](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Verify the script manually with a sample alert, then generate a qualifying Wazuh alert and confirm Integrator execution and email delivery. |

## 8. Official Repositories and Community

- [Wazuh on GitHub](https://github.com/wazuh/wazuh): project source code.
- [Wazuh documentation on GitHub](https://github.com/wazuh/wazuh-documentation): official documentation.
- [Wazuh packages](https://packages.wazuh.com/): package repository.
- [Wazuh blog](https://wazuh.com/blog/): technical articles and news.
- [Wazuh community](https://groups.google.com/g/wazuh): community questions and experiences.

## 9. Applying These Sources to the TFG

1. Review the architecture and requirements before modifying the Manager VM.
2. Keep the documentation version aligned with the version installed in the lab.
3. Document the installation of Windows and Linux agents, including enrolment and status checks.
4. Enable and progressively validate log collection, FIM, SCA, inventory, and vulnerability detection.
5. Create custom rules and decoders only after understanding and testing the existing ones.
6. Integrate Syslog/Suricata and then Shuffle, MISP, and the dashboard through APIs.
7. Test Active Response first in an isolated environment with authorisation rules, avoiding automatic blocks that could interrupt lab administration.
8. For each change, record the date, version, source consulted, configuration applied, evidence, result, and issues.
9. Keep custom rule files, test cases, integration scripts, and evidence under version control; never include live credentials or secrets.

## 11. Agent Availability, Inventory, and Container Deployment

| Topic | Source | Use in the project |
|---|---|---|
| Agent status and management | [Wazuh agent management](https://documentation.wazuh.com/current/user-manual/agent/index.html) | Review agent registration, status, connectivity, and lifecycle. |
| Agent connection and enrolment | [Agent enrollment](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/index.html) | Configure secure enrolment and troubleshoot endpoint connectivity. |
| Agent configuration | [Centralized agent configuration](https://documentation.wazuh.com/current/user-manual/reference/centralized-configuration.html) | Apply role-based shared settings without editing every endpoint independently. |
| System inventory | [System inventory / Syscollector](https://documentation.wazuh.com/current/user-manual/capabilities/system-inventory/index.html) | Verify collected OS, package, process, and network-interface inventory. |
| Container security | [Container security](https://documentation.wazuh.com/current/user-manual/capabilities/container-security/index.html) | Understand Wazuh container visibility and host/runtime monitoring options. |
| Wazuh REST API | [Wazuh API reference](https://documentation.wazuh.com/current/user-manual/api/reference.html) | Query agent status and inventory for availability monitoring and the custom dashboard. |

**PROJECT SENTINEL deployment note:** the current known agents are the local `siem` agent (ID `000`) and Windows Server domain controller `dc01` (ID `001`, previously confirmed Active). The planned endpoint/container inventory is maintained in [AGENTS.md](AGENTS.md). One agent per persistent container is the target where the container OS and runtime support it; minimal or immutable containers should instead be monitored through host/runtime logs. Availability monitoring must be validated end-to-end: disconnected status, generated notification, and recovery to Active are separate checks.

## 10. Consultation and Version Log

Complete this log whenever a source is used for a specific installation, change, or test.

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 24/11/2026 | Wazuh All-in-One installation on Ubuntu Server | Wazuh 4.14 | Official All-in-One installation documentation and Quickstart | Consulted during the Wazuh service installation. |
| 24/11/2026 | Agent installation and enrolment on Windows Server AD | Wazuh 4.14 | Official Windows agent documentation | Consulted during installation of the AD agent. |
| 15/12/2026 | Linux, Windows, and correlation custom rules | Wazuh 4.14.10 | Custom rules, XML rule syntax, custom decoders, and rule-testing documentation | Reviewed the official rule structure, custom rule storage, ID range guidance, decoder dependencies, and `wazuh-logtest` workflow. The generated project rules still require validation on the live lab Manager. |
| 17/12/2026 | SCA on Windows Server 2022 and Ubuntu 24.04 | Wazuh 4.14.10 | SCA documentation and CIS policy evidence | Windows CIS Benchmark v2.0.0 dashboard evidence recorded (99 passed, 260 failed, 359 checks, 27% displayed score); Ubuntu 24.04 policy completion confirmed in Manager log. |
| 17/12/2026 | Agent availability and endpoint/container rollout planning | Wazuh 4.14.10 | Agent management, agent enrolment, centralised configuration, system inventory, and API references | Documented known `siem` and `dc01` agents and created a planned rollout inventory. Availability alerts and remaining endpoint/container agents are not yet marked implemented. |
| 15/12/2026 | Gmail email notification through Wazuh Integrator | Wazuh 4.14.10; Python 3.12 | Wazuh external API/custom integration and `ossec.conf` integration references; Python SMTP references are recorded in `SERVICES/python/SOURCES.md` | Implemented the `custom-gmail-html` integration and reported successful manual email delivery. Automatic execution from a qualifying live Wazuh alert should be evidenced separately. |

---
The sources above are technical references. Final configurations, executed commands, IP addresses, enabled ports, and results must be documented in the relevant installation and evidence sections of the repository.
