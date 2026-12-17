# PROJECT SENTINEL — Virtual Machine Inventory

Central register of the virtual machines that make up the PROJECT SENTINEL lab. This document distinguishes confirmed machine names and roles from proposed resources and machines that have not yet been deployed.

> **Status policy:** "Existing" means the VM has been created; "Planned" means agreed in the design but not yet deployed; "Proposed" means a design suggestion awaiting confirmation. Never record guessed IP addresses, VLAN IDs, bridge names, or hardware allocations as facts.

## 1. VM inventory

| VM ID | Name | Main role | Key services / software | Status |
|---|---|---|---|---|
| VM 01 | SOC / Incident Management | Central incident handling and security orchestration | TheHive, Cortex, MISP, Shuffle (deployment layout to be finalised) | Planned |
| VM 02 | SIEM | Central security monitoring and event analysis | Wazuh Manager, Indexer, Dashboard | Existing; migration to Proxmox planned |
| VM 03 | NET-SENSOR-01 | Network traffic inspection | Suricata and Zeek in separate containers | Planned |

VM 01 follows the previously proposed naming "VM 01 – SOC / Gestión de incidentes". Confirm its final services and sizing before deployment. VM 02 is the current Wazuh All-in-One system; its exact Proxmox VM allocation and final IP are not recorded here until confirmed. VM 03 is the dedicated sensor host; Suricata and Zeek are separate services on the same VM, not duplicate sensor VMs.

## 2. Detailed machine register

### VM 01 — SOC / Incident Management

| Property | Value |
|---|---|
| Identifier | VM 01 |
| Hostname / name | SOC / Incident Management |
| Purpose | Incident management, threat intelligence, and SOAR workflows |
| Planned services | TheHive, Cortex, MISP, Shuffle |
| OS | To be selected |
| vCPU / RAM / disk | To be sized |
| Management IP | Pending |
| VLAN / network | Pending |
| Proxmox node / storage | Pending |
| Deployment status | Planned |

### VM 02 — SIEM

| Property | Value |
|---|---|
| Identifier | VM 02 |
| Name | SIEM |
| Current hostname | `siem` |
| Purpose | Central collection, analysis, indexing, and visualisation of security events |
| Main services | Wazuh Manager, Wazuh Indexer, Wazuh Dashboard |
| Current OS | Ubuntu Server 24.04.5 LTS |
| Current Wazuh version | 4.14.10 |
| vCPU / RAM / disk | Record actual allocation from the current VM/host |
| Management IP | Record actual address after Proxmox migration |
| VLAN / network | Pending final network plan |
| Proxmox node / storage | Pending migration |
| Deployment status | Existing; Proxmox migration and final addressing pending |

The current Wazuh installation is All-in-One and runs directly on Ubuntu Server, not in Docker. Keep its actual configuration and backup procedure documented under `SERVICES/wazuh/`.

### VM 03 — NET-SENSOR-01

| Property | Value |
|---|---|
| Identifier | VM 03 |
| Name | NET-SENSOR-01 |
| Purpose | Passive network traffic monitoring and detection |
| Planned services | Suricata and Zeek, each in its own container |
| OS | Ubuntu Server 24.04 LTS (proposed) |
| vCPU | 4 (initial proposal) |
| RAM | 8 GB (initial proposal) |
| Disk | 60 GB (initial proposal) |
| Management NIC | Dedicated interface for administration, updates, and SIEM communication |
| Capture NIC | Dedicated interface receiving mirrored network traffic; normally no IP/default gateway |
| Management IP | Pending |
| Capture source | Pending Proxmox bridge / OPNsense / switch mirror design |
| VLANs monitored | Start with one authorised segment; expand after validation |
| Proxmox node / storage | Pending |
| Deployment status | Planned; VM and packet mirroring not yet validated |

The capture NIC must receive mirrored packets. Merely enabling promiscuous mode or attaching a NIC to an ordinary management bridge does not guarantee visibility into traffic crossing other networks.

## 3. Shared inventory fields

For every new VM, complete the following before considering it operational:

- VM ID and unique name.
- Purpose and responsible project area.
- Proxmox node, VMID, storage, and backup policy.
- OS and exact version.
- Allocated vCPU, RAM, disk size, and disk bus/controller.
- NIC names, MAC addresses, bridges, VLAN tags, and IP configuration.
- Default gateway and DNS servers, where applicable.
- Installed services, versions, and deployment method.
- Monitoring/backup status.
- Date created, last change, and evidence references.

## 4. Address and network register

Do not assign addresses in this inventory until the project network/VLAN plan is approved. Once known, record management and service addresses separately. For a network sensor, document the management interface and capture interface independently.

| VM | Interface | Network / VLAN | IP / prefix | Gateway | DNS | Notes |
|---|---|---|---|---|---|---|
| VM 01 | Management | Pending | Pending | Pending | Pending | |
| VM 02 | Management | Pending | Pending | Pending | Pending | Existing SIEM; final values after migration |
| VM 03 | Management | Pending | Pending | Pending | Pending | Administrative access |
| VM 03 | Capture | Mirrored segment | No IP planned | None | None | Receives mirrored packets |

## 5. Lifecycle status definitions

- **Proposed:** suggested architecture, awaiting agreement.
- **Planned:** agreed design, not yet created/deployed.
- **Building:** VM exists and is being configured.
- **Testing:** deployed but acceptance tests are incomplete.
- **Operational:** deployment and required acceptance tests have passed.
- **Retired:** intentionally removed from the active architecture.

## 6. Change history

| Date | Change | Notes |
|---|---|---|
| 2026-12-17 | Initial VM inventory created | Recorded VM 02 SIEM and VM 03 NET-SENSOR-01; VM 01 retained as the planned SOC/incident-management VM. |

Update this register whenever a VM is created, resized, renamed, moved, assigned a network, or has its service role changed. Keep secrets, private keys, and sensitive credentials out of Git.
