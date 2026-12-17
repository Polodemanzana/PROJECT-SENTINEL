# Network Sensor Infrastructure

This folder documents the **virtual machine and network delivery of mirrored traffic** for the PROJECT SENTINEL network-monitoring stack.

It does not duplicate the technical documentation of Suricata or Zeek. Their purpose, configuration, rules, logs, and tests remain in their individual service folders:

- [Suricata service](../../SERVICES/suricata/README.md)
- [Zeek service](../../SERVICES/zeek/README.md)
- [Event integration with Wazuh](../../INTEGRATION/network-sensor.md)
- [Deployment plan](DEPLOYMENT-PLAN.md)
- [Infrastructure sources](SOURCES.md)

## Planned VM

| Item | Proposed value | Status |
|---|---|---|
| Name | VM 03 – NET-SENSOR-01 | Planned |
| Hypervisor | Proxmox VE | Planned |
| OS | Ubuntu Server 24.04 LTS | Proposed |
| vCPU | 4 | Initial sizing |
| RAM | 8 GB | Initial sizing |
| Disk | 60 GB | Initial sizing |
| Network interfaces | Management + capture | Pending topology |
| Workload | Suricata and Zeek containers | Planned |

The sizing is an initial estimate, not a measured requirement. Revisit it after representative traffic tests and log-volume measurements.

## Network responsibilities

- **Management interface:** static address on the management/SOC network for administration, updates, and future Wazuh agent communication.
- **Capture interface:** receives mirrored frames from the selected lab segment. It normally needs no IP address and must not install a default route.
- **Mirror source:** OPNsense, Proxmox/Linux bridge, or an upstream switch, depending on the final topology.

A normal VM connection to a Proxmox bridge does not automatically expose all traffic crossing that bridge. The mirror path must be explicitly designed and verified. Promiscuous mode alone is not a traffic-mirroring solution.

## Initial scope

Begin with one VLAN or one well-defined traffic segment. Validate packet visibility, then expand to additional VLANs in controlled stages.

## Current status

Infrastructure design documented. VM creation, fixed addressing, bridge configuration, and packet mirroring are pending.
