# Network Monitoring — Technical Sources

Reference register for the design and deployment of the PROJECT SENTINEL network sensor.

**Initial consultation:** 17 December 2026.  
**Version policy:** use documentation matching the exact installed release. Record installed version, image digest, and consultation date when deployment begins. Links to current/latest documentation or moving branches may change over time.

## 1. Suricata

| Topic | Official source | Use in PROJECT SENTINEL |
|---|---|---|
| Main documentation | [Suricata documentation](https://docs.suricata.io/en/latest/) | Primary technical reference. |
| Overview | [What is Suricata?](https://docs.suricata.io/en/latest/what-is-suricata.html) | IDS/IPS and network-monitoring role. |
| Installation | [Installation guide](https://docs.suricata.io/en/latest/install.html) | Select a supported installation method. |
| Configuration | [suricata.yaml reference](https://docs.suricata.io/en/latest/configuration/suricata-yaml.html) | HOME_NET, capture interfaces, and output configuration. |
| Packet capture | [AF_PACKET](https://docs.suricata.io/en/latest/capture-hardware/af-packet.html) | Linux packet-capture considerations. |
| EVE output | [EVE JSON output](https://docs.suricata.io/en/latest/output/eve/index.html) | Structured event generation and collection. |
| Rules | [Rule format](https://docs.suricata.io/en/latest/rules/intro.html) | Understand and validate detection signatures. |
| Rule updates | [Suricata-Update](https://docs.suricata.io/en/latest/rule-management/suricata-update.html) | Manage rule sources and updates. |
| Source repository | [OISF Suricata](https://github.com/OISF/suricata) | Upstream source and releases. |

## 2. Zeek

| Topic | Official source | Use in PROJECT SENTINEL |
|---|---|---|
| Main documentation | [Book of Zeek](https://docs.zeek.org/en/current/) | Primary technical reference. |
| Installation and containers | [Installing Zeek](https://docs.zeek.org/en/current/install.html) | Supported installation methods and official Docker images. |
| Quick start | [Quick Start](https://docs.zeek.org/en/current/quickstart.html) | First packet capture and log inspection. |
| Logging framework | [Logging framework](https://docs.zeek.org/en/current/frameworks/logging.html) | Structured logs and output formats. |
| Log reference | [Log reference](https://docs.zeek.org/en/current/reference/logs/index.html) | Interpret conn, dns, http, ssl, notice, and other logs. |
| Scripting | [Scripting reference](https://docs.zeek.org/en/current/scripting/index.html) | Extend event-driven analysis when required. |
| Source repository | [Zeek](https://github.com/zeek/zeek) | Upstream source and releases. |
| Official container images | [Zeek Docker Hub](https://hub.docker.com/u/zeek) | Upstream-published container images. |

## 3. Wazuh integration

| Topic | Official source | Use in PROJECT SENTINEL |
|---|---|---|
| Network IDS integration | [Wazuh Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/network-ids-integration.html) | Reference workflow for collecting Suricata EVE JSON. |
| Log collection | [Configuring log collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/configuring-log-collection/index.html) | Configure file-based event collection. |
| JSON log files | [Collecting logs from a file](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/configuring-log-collection/monitoring-log-files.html) | Collect structured application and sensor logs. |
| Localfile reference | [localfile configuration](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/localfile.html) | Validate supported paths and log formats. |

## 4. Virtualisation and packet visibility

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Proxmox networking | [Proxmox VE Administration Guide](https://pve.proxmox.com/pve-docs/) | Verify network model and supported bridge configuration for deployed release. |
| Linux bridge | [Linux bridge documentation](https://www.kernel.org/doc/html/latest/networking/bridge.html) | Understand bridge behaviour and limitations. |

The exact mirroring implementation is deliberately not prescribed. It must be validated against the real Proxmox bridge/switch design and OPNsense topology. A VM connected to a normal bridge does not automatically receive all traffic traversing that bridge.

## 5. Consultation and version register

| Date | Component | Installed version | Documentation reviewed | Notes |
|---|---|---|---|---|
| 17/12/2026 | Suricata | Not installed | Official installation, configuration, AF_PACKET, EVE JSON, rules | Design references selected; deployment pending. |
| 17/12/2026 | Zeek | Not installed | Book of Zeek, installation, official containers, logging | Official container image availability confirmed; deployment pending. |
| 17/12/2026 | Wazuh | Existing central manager; sensor agent deferred | Network IDS integration and log collection | Integration method identified; agent rollout deferred. |
| 17/12/2026 | Proxmox networking | Final topology pending | Proxmox VE and Linux bridge documentation | Mirroring method awaits topology review. |

## 6. Change log

When a component is installed or materially reconfigured, record date, exact software version and image digest, release-specific documentation, configuration changed, validation result, and evidence path.

Do not record a proposed version as installed. Do not mark a feature validated until a repeatable test has succeeded.
