# Suricata Information Sources

Reference register for designing, deploying, configuring, maintaining, and integrating Suricata in PROJECT SENTINEL.

**Initial consultation:** 17 December 2026.  
**Version policy:** consult documentation matching the exact installed Suricata release. The `latest` documentation pages may change as new releases are published. Record the actual binary/package version or container tag and digest when deployed.

## 1. Official Documentation and Architecture

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Official documentation | [Suricata documentation](https://docs.suricata.io/en/latest/) | Main technical reference. |
| Overview | [What is Suricata?](https://docs.suricata.io/en/latest/what-is-suricata.html) | Understand IDS, IPS, and network monitoring capabilities. |
| User guide | [Suricata User Guide](https://docs.suricata.io/en/latest/) | Architecture, configuration, operation, and troubleshooting. |
| OISF project | [Open Information Security Foundation](https://oisf.net/) | Project governance and upstream information. |
| Source repository | [OISF Suricata on GitHub](https://github.com/OISF/suricata) | Source code, releases, and issue tracking. |

## 2. Installation and Runtime

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Installation | [Installation guide](https://docs.suricata.io/en/latest/install.html) | Select a supported package/build method for Ubuntu Server. |
| Ubuntu packages | [Ubuntu installation notes](https://docs.suricata.io/en/latest/install.html#ubuntu) | Check package installation guidance and release compatibility. |
| Build information | [Suricata command-line options](https://docs.suricata.io/en/latest/command-line-options.html) | Verify installed version, build options, and runtime arguments. |
| Capture methods | [Capture support](https://docs.suricata.io/en/latest/capture-hardware/index.html) | Choose and validate the capture backend. |
| AF_PACKET | [AF_PACKET capture](https://docs.suricata.io/en/latest/capture-hardware/af-packet.html) | Linux packet acquisition and interface configuration. |
| Run modes | [Run modes](https://docs.suricata.io/en/latest/performance/runmodes.html) | Understand packet-processing modes and performance implications. |

## 3. Configuration and Event Logging

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Configuration file | [suricata.yaml reference](https://docs.suricata.io/en/latest/configuration/suricata-yaml.html) | Configure HOME_NET, capture, outputs, and rule paths. |
| EVE output | [EVE JSON output](https://docs.suricata.io/en/latest/output/eve/index.html) | Generate structured alert and protocol events. |
| EVE types | [EVE event types](https://docs.suricata.io/en/latest/output/eve/eve-json-output.html) | Select event categories and understand their fields. |
| Logging | [Logging](https://docs.suricata.io/en/latest/output/index.html) | Configure logs and output behaviour. |
| Statistics | [Statistics](https://docs.suricata.io/en/latest/performance/statistics.html) | Monitor packet processing, counters, and performance. |
| Command line | [Command-line options](https://docs.suricata.io/en/latest/command-line-options.html) | Validate configuration and inspect runtime options. |

## 4. Detection Rules and Updates

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Rule syntax | [Rules introduction](https://docs.suricata.io/en/latest/rules/intro.html) | Understand signature structure and matching. |
| Rule management | [Suricata-Update](https://docs.suricata.io/en/latest/rule-management/suricata-update.html) | Download, enable, disable, and update rule sources. |
| Rule tuning | [Rule management](https://docs.suricata.io/en/latest/rule-management/index.html) | Manage rule sets and local overrides. |
| Emerging Threats Open | [Emerging Threats Open rules](https://rules.emergingthreats.net/open/) | Candidate community ruleset; review current terms and compatibility before use. |
| ET Open documentation | [Proofpoint ET Open](https://www.proofpoint.com/us/threat-insight/et-open) | Background on the ET Open ruleset. |

## 5. Container Deployment

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Docker Engine | [Docker Engine documentation](https://docs.docker.com/engine/) | Runtime and container management. |
| Host networking | [Docker host network driver](https://docs.docker.com/engine/network/drivers/host/) | Understand host network namespace behaviour for packet capture. |
| Linux capabilities | [Docker runtime privileges and capabilities](https://docs.docker.com/engine/containers/run/#runtime-privilege-and-linux-capabilities) | Grant only the capabilities required by the selected capture method. |
| OISF container images | [OISF Suricata container repository](https://github.com/OISF/suricata) | Verify upstream-supported image/build options before pinning an image. |

Container image choice is not yet final. Confirm publisher, maintenance status, version tags, digest, entrypoint, configuration path, and capture requirements before deployment.

## 6. Wazuh Integration

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Wazuh network IDS integration | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/network-ids-integration.html) | Reference workflow for collecting Suricata EVE JSON. |
| Wazuh log collection | [Log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/configuring-log-collection/index.html) | Configure file-based event collection. |
| Wazuh monitoring log files | [Monitoring log files](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/configuring-log-collection/monitoring-log-files.html) | Configure the agent to read the persistent EVE file. |
| Wazuh localfile reference | [localfile configuration](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/localfile.html) | Validate JSON log collection settings. |

## 7. Consultation and Version Register

Complete this table when a source is used for an actual installation, configuration change, or test.

| Date | Component/topic | Installed version | Sources reviewed | Result / notes |
|---|---|---|---|---|
| 17/12/2026 | Suricata architecture and deployment design | Not installed | Official documentation, installation, capture, configuration | Design references selected; no installation claimed. |
| 17/12/2026 | EVE JSON and Wazuh integration design | Suricata not installed; Wazuh 4.14.10 central manager | Suricata EVE and Wazuh Network IDS/log collection documentation | Collection design recorded; agent integration deferred. |
| 17/12/2026 | Ruleset management | Not installed | Suricata rules and Suricata-Update documentation; ET Open source | ET Open identified as candidate; final ruleset/version not selected. |
| 17/12/2026 | Container capture design | Docker not installed on sensor VM | Docker host networking and Linux capabilities documentation | Requires validation with selected image and actual capture interface. |

## 8. Applying These Sources

1. Confirm Proxmox packet mirroring and the sensor capture NIC before tuning Suricata.
2. Select a supported installation method and pin the version.
3. Configure HOME_NET from the approved lab network plan.
4. Enable EVE JSON and persist its output.
5. Select and document a manageable ruleset.
6. Validate configuration and rule loading.
7. Run authorised tests and save sanitised evidence.
8. Integrate with Wazuh only after local capture and event generation are stable.
9. Update the version register after every meaningful deployment or upgrade.

Do not treat a reference link as proof that a feature has been installed or tested.
