# Network Sensor Infrastructure — Sources

These references cover the virtual machine, operating system, container runtime, and packet-delivery layer. Suricata and Zeek technical references remain in their own service-level `SOURCES.md` files.

**Initial consultation:** 17 December 2026.  
**Version policy:** use the documentation matching the exact deployed release. Record versions and consultation dates when implementation begins.

## References

| Topic | Source | Use in PROJECT SENTINEL |
|---|---|---|
| Proxmox VE | [Proxmox VE Administration Guide](https://pve.proxmox.com/pve-docs/) | VM networking, Linux bridges, VLAN-aware configuration, and virtual NICs. |
| Linux bridge | [Linux kernel bridge documentation](https://www.kernel.org/doc/html/latest/networking/bridge.html) | Understand bridge forwarding and limitations. |
| Ubuntu Server | [Ubuntu Server documentation](https://documentation.ubuntu.com/server/) | OS installation and network configuration. |
| Docker Engine | [Docker Engine documentation](https://docs.docker.com/engine/) | Container runtime and operational setup. |
| Docker networking | [Docker networking](https://docs.docker.com/engine/network/) | Host/container network modes and connectivity considerations. |
| Docker Compose | [Docker Compose documentation](https://docs.docker.com/compose/) | Multi-service deployment and lifecycle. |

## Important design note

The precise mirroring implementation is not prescribed by generic documentation alone. It must be validated against the actual Proxmox bridge/switch setup and OPNsense virtual network topology. A normal VM bridge connection does not automatically provide a copy of all traffic.

## Consultation register

| Date | Component | Installed version | Documentation reviewed | Status |
|---|---|---|---|---|
| 17/12/2026 | Proxmox VE | Final lab version pending | Administration Guide | Design reference selected. |
| 17/12/2026 | Ubuntu Server | Not installed on sensor VM | Ubuntu Server documentation | OS proposed. |
| 17/12/2026 | Docker Engine / Compose | Not installed on sensor VM | Official Docker documentation | Runtime proposed; capture compatibility to validate. |
| 17/12/2026 | Packet mirroring | Topology pending | Proxmox and Linux bridge documentation | Implementation decision pending. |

## Change log

When the VM or network path is deployed, record the exact Proxmox/Ubuntu/Docker versions, bridge names, virtual NIC MACs, interface names, mirror source, configuration changes, validation result, and evidence path.
