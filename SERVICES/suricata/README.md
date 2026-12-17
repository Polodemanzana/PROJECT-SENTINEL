# Suricata — Network IDS/IPS

Suricata is the signature-based network detection engine in PROJECT SENTINEL. It inspects packets delivered to the network sensor, identifies traffic matching configured rules, and produces structured events.

## Purpose in the SOC

Suricata provides network-level detection that complements Wazuh endpoint monitoring and Zeek network metadata.

- **Detection:** inspect network traffic against signatures and protocol-aware rules.
- **Visibility:** generate EVE JSON events for alerts and selected protocol activity.
- **Investigation:** provide source/destination, protocol, signature, and flow context to analysts.
- **Integration:** forward selected events to the central Wazuh SIEM after local validation.

Suricata will initially run in **passive IDS mode**. Inline IPS, packet dropping, and automated firewall blocking are explicitly out of the first deployment phase.

## Planned deployment

| Item | Planned value | Status |
|---|---|---|
| Host VM | NET-SENSOR-01 | Planned |
| OS | Ubuntu Server 24.04 LTS | Proposed |
| Runtime | Separate Docker container | Proposed; capture access must be validated |
| Capture source | Dedicated mirrored interface | Pending Proxmox/OPNsense topology |
| Detection mode | Passive IDS | Initial target |
| Event output | EVE JSON | Planned |
| Central SIEM | Wazuh | Existing central manager; sensor integration deferred |

The VM and mirrored traffic delivery are documented in [Network Sensor Infrastructure](../../INFRASTRUCTURE/network-sensor/README.md). Zeek will share the sensor VM but remain a separately configured service.

## Documentation in this folder

| Document | Purpose |
|---|---|
| [DEPLOYMENT.md](DEPLOYMENT.md) | Deployment stages, prerequisites, and installation workflow. |
| [CONFIGURATION.md](CONFIGURATION.md) | Configuration decisions, capture settings, HOME_NET, and EVE output. |
| [RULES.md](RULES.md) | Rule sources, updates, local rules, and rule validation. |
| [TESTING.md](TESTING.md) | Functional tests and acceptance criteria. |
| [OPERATIONS.md](OPERATIONS.md) | Service operation, maintenance, troubleshooting, and backup. |
| [WAZUH-INTEGRATION.md](WAZUH-INTEGRATION.md) | Suricata event collection by Wazuh. |
| [SOURCES.md](SOURCES.md) | Official references and consultation/version register. |
| [evidence/](evidence/README.md) | Screenshots, command output, and test evidence. |

## Planned event flow

    Mirrored lab traffic
             |
       NET-SENSOR-01
             |
         Suricata
             |
        EVE JSON log
             |
      Wazuh agent (later)
             |
        Wazuh Manager
             |
      SOC investigation

The event flow is a design target. It is not evidence that the sensor or integration has been deployed.

## Implementation principles

1. Confirm packet mirroring before tuning Suricata.
2. Begin with one VLAN or one well-defined segment.
3. Keep the capture interface separate from management.
4. Use passive IDS mode and avoid inline blocking initially.
5. Pin the selected image/package version and record its digest/version.
6. Keep configuration, rules, and logs persistent.
7. Do not grant a container broad privileged access unless a tested requirement justifies it.
8. Keep HOME_NET aligned with the approved lab addressing plan.
9. Measure packet drops, CPU, RAM, disk growth, and event volume.
10. Never commit secrets, private traffic captures, or sensitive IP information without review.

## Current status

**Documentation:** prepared.  
**Installation:** not started.  
**Packet capture:** pending sensor VM and mirror configuration.  
**Ruleset validation:** pending installation.  
**Wazuh integration:** planned, deferred until Wazuh migration and sensor addressing are complete.

Only inspect and test networks authorised for PROJECT SENTINEL.
