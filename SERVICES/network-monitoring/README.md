# Network Monitoring Sensor

Central documentation for the PROJECT SENTINEL network-monitoring sensor. The planned VM will host Suricata and Zeek as separate services on Proxmox.

## Purpose

The sensor adds network visibility to endpoint telemetry collected by Wazuh.

- **Suricata:** signature-based Network IDS (and, later, a separately approved IPS phase). It inspects traffic and produces EVE JSON events.
- **Zeek:** Network Security Monitoring. It analyses traffic and produces connection and protocol metadata such as conn, dns, http, ssl, and notice logs.
- **Wazuh:** central SIEM/XDR. It will collect selected sensor logs after local capture and log generation have been validated.

These tools are complementary; neither Suricata nor Zeek replaces Wazuh.

## Planned deployment

| Item | Planned decision | Status |
|---|---|---|
| Proxmox guest | VM 03 – NET-SENSOR-01 | Planned |
| Operating system | Ubuntu Server 24.04 LTS | Proposed |
| Runtime | Docker Engine + Docker Compose | Proposed; validate capture first |
| Suricata | Independent container, passive IDS initially | Planned |
| Zeek | Independent container | Planned |
| Management NIC | Static management address | Pending topology |
| Capture NIC | Separate interface receiving mirrored traffic | Pending network design |
| Initial scope | One selected VLAN or traffic segment | Recommended |
| Wazuh collection | Agent on sensor after Wazuh migration/addressing | Deferred |

## Documentation map

- [Deployment plan](DEPLOYMENT-PLAN.md): VM sizing, interfaces, capture design, rollout, and acceptance criteria.
- [Integration plan](INTEGRATION.md): event flow and future Wazuh collection.
- [Sources](SOURCES.md): official technical references and consultation register.
- [Suricata](../suricata/README.md)
- [Zeek](../zeek/README.md)

## Implementation boundary

This repository documents the intended design. It does **not** claim that the VM, containers, packet capture, or Wazuh forwarding have already been deployed.

A production Compose file and interface-specific configuration will be committed after confirming the Proxmox bridge, capture interface, monitored VLAN, and container image/version strategy. Publishing a seemingly ready configuration before those decisions would be misleading and could result in a sensor that does not see the intended traffic.

## Operational principles

1. Begin in passive IDS/monitoring mode. Do not enable inline blocking during initial deployment.
2. Keep management and capture traffic separate.
3. Do not expose management services to untrusted networks.
4. Persist configuration and logs outside ephemeral containers.
5. Pin tested image versions or digests for reproducibility.
6. Restrict capture to authorised lab networks.
7. Record software versions, ruleset date, monitored interface, and test evidence.
8. Monitor packet drops, CPU, memory, disk usage, and log growth.

## Current status

**Design and documentation:** prepared.  
**Deployment:** pending Proxmox topology and fixed addressing.  
**Validation:** pending live traffic capture and controlled tests.
