# Wazuh Information Sources

Reference document for designing, deploying, administering, integrating, and validating Wazuh within PROJECT SENTINEL.

**Usage guideline:** prioritise official Wazuh documentation and always consult the documentation matching the installed version. Pages under `/current/` may change with new releases. Initial access date: 1 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation portal | [Wazuh Documentation](https://documentation.wazuh.com/current/) | Índice general y referencia técnica. |
| Introduction | [Getting started](https://documentation.wazuh.com/current/getting-started/index.html) | Conceptos, capacidades y primeros pasos. |
| Architecture | [Wazuh architecture](https://documentation.wazuh.com/current/getting-started/architecture.html) | Flujo Agent → Server → Indexer → Dashboard y puertos de comunicación. |
| Components | [Wazuh components](https://documentation.wazuh.com/current/getting-started/components/index.html) | Funciones del agente, servidor, indexador y dashboard. |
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
| Instalación de agentes | [Wazuh agent installation](https://documentation.wazuh.com/current/installation-guide/wazuh-agent/index.html) | Install the agent on Windows Server, Windows 11, and Linux servers. |
| Administración de agentes | [Wazuh agent — user manual](https://documentation.wazuh.com/current/user-manual/agent/index.html) | Agent deployment, enrolment, connectivity, status, and management. |
| Registro/enrolamiento | [Agent enrollment](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/index.html) | Enrol endpoints with the Manager and troubleshoot enrolment issues. |
| Configuración centralizada | [Centralized configuration (agent.conf)](https://documentation.wazuh.com/current/user-manual/reference/centralized-configuration.html) | Apply common configurations to agent groups from the server. |
| Configuración local | [Local configuration (ossec.conf)](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/index.html) | Configure modules and log sources on each endpoint. |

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
| Respuesta activa | [Active Response](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/index.html) | Execute automated actions for selected alerts, with safety controls. |

## 5. Rules, Decoders, and Event Analysis

| Topic | Source | Use in the project |
|---|---|---|
| Analysis engine | [Data analysis](https://documentation.wazuh.com/current/user-manual/ruleset/index.html) | Understand the collection, decoding, rule evaluation, and alert-generation workflow. |
| Reglas | [Rules](https://documentation.wazuh.com/current/user-manual/ruleset/rules/index.html) | Review existing rules and create custom rules for the attack scenarios. |
| Decoders | [Decoders](https://documentation.wazuh.com/current/user-manual/ruleset/decoders/index.html) | Interpret logs from services and external tools. |
| Rule testing | [Wazuh-logtest](https://documentation.wazuh.com/current/user-manual/ruleset/testing.html) | Validate decoders and rules before adding them to the environment. |
| MITRE ATT&CK | [MITRE ATT&CK mapping](https://documentation.wazuh.com/current/user-manual/ruleset/mitre.html) | Map alerts and detected techniques to MITRE ATT&CK. |

## 6. API and Integration with the SOC

| Topic | Source | Use in the project |
|---|---|---|
| API REST | [Wazuh server API](https://documentation.wazuh.com/current/user-manual/api/index.html) | Query alerts, agents, status, and inventory, and manage actions from the custom dashboard. |
| Referencia de endpoints | [API reference](https://documentation.wazuh.com/current/user-manual/api/reference.html) | Review available parameters and operations. |
| Integración con APIs externas | [External API integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Send alerts from Wazuh to Shuffle or other compatible systems. |
| Integración Shuffle | [Wazuh — Shuffle integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html#shuffle) | Send alerts to SOAR workflows through a webhook. |
| Integración MISP | [Threat hunting](https://documentation.wazuh.com/current/getting-started/use-cases/threat-hunting.html) | Reference for enriching alerts with indicators of compromise. |
| Integración IDS de red | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/integrate-network-ids.html) | Incorporate events from IDS tools into Wazuh analysis. |

## 7. Practical Use Cases for Lab Validation

| Use case | Source | Proposed test |
|---|---|---|
| Brute force | [Detecting a brute-force attack](https://documentation.wazuh.com/current/proof-of-concept-guide/detecting-brute-force-attack.html) | Generate controlled failed authentication attempts and verify the alert. |
| File modification | [FIM use cases](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/use-cases.html) | Modify a monitored file and verify the event. |
| Vulnerability detection | [Vulnerability detection](https://documentation.wazuh.com/current/user-manual/capabilities/vulnerability-detection/index.html) | Check the inventory and reported vulnerabilities. |
| IDS integration | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/integrate-network-ids.html) | Send IDS events and verify their analysis in Wazuh. |
| Suspicious command execution | [Monitoring execution of malicious commands](https://documentation.wazuh.com/current/proof-of-concept-guide/monitoring-malicious-commands.html) | Run non-destructive test commands and verify detection. |
| Automated response | [Active Response use cases](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/active-response.html) | Validate a response in an isolated environment before connecting it to the firewall. |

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

## 10. Consultation and Version Log

Complete this log whenever a source is used for a specific installation, change, or test.

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 24/11/2026 | Wazuh All-in-One installation on Ubuntu Server | Wazuh 4.14 | Official All-in-One installation documentation and Quickstart | Consulted during the Wazuh service installation. |
| 24/11/2026 | Agent installation and enrolment on Windows Server AD | Wazuh 4.14 | Official Windows agent documentation | Consulted during installation of the AD agent. |

---
The sources above are technical references. Final configurations, executed commands, IP addresses, enabled ports, and results must be documented in the relevant installation and evidence sections of the repository.
