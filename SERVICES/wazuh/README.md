# Wazuh — SIEM and XDR

Wazuh is an open-source security platform used to monitor IT systems, collect and analyse security events, detect threats, identify vulnerabilities, and respond to security incidents. In PROJECT SENTINEL, it is the main SIEM/XDR component of the SOC.

Wazuh works through a central server that receives data from agents installed on endpoints and, when configured, from external sources such as network devices and security tools. The server analyses the collected events using decoders and rules. Relevant events generate alerts, which are indexed and made available through the web dashboard and the REST API.

## Main components

| Component | What it is and what it does |
|---|---|
| **Wazuh Server / Manager** | The central analysis component. It receives events from agents and other configured sources, decodes and evaluates them using rules, generates alerts, manages agents, and can trigger configured Active Response actions. |
| **Wazuh Indexer** | The storage and search component. It indexes alerts and related security data so they can be searched, filtered, and queried efficiently. |
| **Wazuh Dashboard** | The web interface used by administrators and analysts to view alerts, monitor agents, explore security information, and manage the platform. |
| **Wazuh Agent** | Software installed on monitored endpoints, such as Windows Server, Windows 11, and Linux machines. It collects configured logs and system information and securely forwards them to the Wazuh Server. |

## How Wazuh works

1. **Data collection:** agents collect configured operating-system, application, and security events. External systems can also send data through supported integrations, such as Syslog.
2. **Event analysis:** the Wazuh Server receives the data and processes it using decoders and detection rules.
3. **Alert generation:** when an event matches a rule, Wazuh creates an alert containing information about the detected activity.
4. **Indexing and storage:** alerts are sent to the Wazuh Indexer, where they can be stored and searched.
5. **Monitoring and response:** analysts review the information in the Wazuh Dashboard or retrieve it through the REST API. Configured Active Response actions can perform predefined actions when their conditions are met.

## Main capabilities used in PROJECT SENTINEL

- **Log collection:** centralises events from Windows, Linux, applications, and supported external sources.
- **File Integrity Monitoring (FIM):** detects changes to monitored files and directories, such as creation, modification, or deletion.
- **Security Configuration Assessment (SCA):** checks endpoint configurations against security policies and identifies possible weaknesses.
- **Vulnerability detection:** identifies known vulnerabilities in software installed on monitored endpoints, based on collected inventory information.
- **System inventory / Syscollector:** collects operating-system details, installed packages, processes, network interfaces, and other endpoint inventory data.
- **Agent availability monitoring:** detects agents that become disconnected or stop reporting, helping identify loss of endpoint visibility.
- **Rules and decoders:** interpret incoming events and determine whether they match known or custom detection conditions.
- **Active Response:** executes configured actions in response to selected alerts. In this project, any automated response will be tested in a controlled environment before being connected to infrastructure such as OPNsense.
- **REST API:** allows other components and the custom PROJECT SENTINEL dashboard to retrieve Wazuh information and interact with the platform.
- **External integrations:** enables Wazuh to exchange information with other SOC tools and data sources, including the planned Suricata and Shuffle integrations.

## Role in PROJECT SENTINEL

Wazuh provides endpoint monitoring and centralised security-event analysis for the simulated enterprise. It will monitor the Windows Server domain controller, Windows clients, Linux servers, and selected persistent service containers. Its alerts and agent information will also contribute to the wider SOC workflow, incident management, automation, and the custom project dashboard.

Wazuh is one part of the SOC architecture: it focuses on endpoint security monitoring and event analysis, while other tools provide network detection, threat intelligence, incident management, orchestration, and visualisation.

## Documentation in this folder

- [SOURCES.md](SOURCES.md): official documentation and reference links for Wazuh architecture, installation, agents, capabilities, rules, APIs, integrations, and practical tests.
- [SCA evidence](evidence/sca/README.md): captured CIS policy assessment results for Windows Server 2022.
- [Agent inventory and deployment plan](AGENTS.md): current agent status and planned endpoint/container rollout.
- Keep the documentation references aligned with the Wazuh version installed in the lab.
- Record the actual commands, configuration, evidence, and issues in the relevant installation and implementation documents.

## Evidence and configuration checklist

Document at least the following:

1. Installed Wazuh version and virtual-machine specifications.
2. Status of the Wazuh Server/Manager, Indexer, and Dashboard services.
3. Registration, connection status, and last activity of Windows and Linux agents.
4. Agent-disconnection detection and notification test.
4. Reception of endpoint events and generation of alerts.
5. FIM, SCA, system inventory, and vulnerability-detection tests.
6. External-source integrations and REST API tests.
7. Backup and recovery procedures.

## Installation and Deployment

- [Wazuh Deployment Report (PDF)](PROJECT%20SENTINEL%20%E2%80%93%20Desplegament%20de%20Wazuh.pdf)
- [Official Documentation and Sources](SOURCES.md)

Installation and validation screenshots are available in
[EVIDENCE/wazuh](../../EVIDENCE/wazuh/).

**Security note:** do not commit passwords, API tokens, agent keys, private keys, or private certificates to this repository.

## Custom detection rules

PROJECT SENTINEL custom detections are organised into separate XML files by platform and detection category. Linux, Windows, and cross-event correlation rules are maintained independently under [rules/](rules/README.md). The numeric prefixes preserve the original source order. The rules README contains the file index, rule counts, deployment guidance, and validation status.
