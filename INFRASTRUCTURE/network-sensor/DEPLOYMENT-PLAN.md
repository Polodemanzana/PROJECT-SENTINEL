# Network Sensor VM — Deployment Plan

## 1. Objective

Create one dedicated Proxmox VM that provides a common packet source to the network-monitoring services Suricata and Zeek. This document covers only the VM, interfaces, and packet delivery. Service installation and configuration are documented in their respective service folders.

## 2. Initial VM sizing

| Resource | Initial allocation | Notes |
|---|---:|---|
| vCPU | 4 | Reassess if packet processing becomes CPU-bound. |
| RAM | 8 GB | Measure under representative traffic. |
| Disk | 60 GB | Reassess after measuring log volume and retention. |
| OS | Ubuntu Server 24.04 LTS | Minimal installation; restrict SSH to management. |
| Name | NET-SENSOR-01 | VM ID pending. |

Do not host another SIEM, Elasticsearch, or duplicate Grafana stack here. Wazuh remains the central SIEM.

## 3. Virtual NIC roles

| Role | Network | Addressing | Purpose |
|---|---|---|---|
| Management | Management / SOC network | Static IP, pending address plan | SSH, updates, administration, future Wazuh communication. |
| Capture | Dedicated mirror bridge/port | Normally no IP and no gateway | Receive mirrored packets for Suricata and Zeek. |

Discover actual Linux interface names after VM creation. Do not hardcode guessed names or IP addresses.

## 4. Packet-mirroring design

The sensor will only see traffic that is deliberately delivered to its capture NIC. Select and test one method after reviewing the actual Proxmox and OPNsense layout:

1. Mirror traffic from an OPNsense interface/VLAN where the virtual switching design supports it.
2. Configure mirroring on the relevant Proxmox/Linux bridge or Open vSwitch path.
3. Use a dedicated virtual tap/bridge or an upstream managed-switch mirror.

The final method depends on Proxmox version, bridge/switch configuration, OPNsense virtual NIC layout, and where VLAN tagging occurs. Do not assume that a normal bridge connection or promiscuous mode provides visibility into all VLANs.

### Initial monitored scope

Start with one VLAN or one clearly defined segment. Verify expected source/destination visibility and VLAN tags before adding further segments.

## 5. Container-host prerequisites

Suricata and Zeek will run as separate containers, each with its own configuration and persistent log directories. Their service-specific configuration belongs in:

- `SERVICES/suricata/`
- `SERVICES/zeek/`

The final container networking must expose the capture interface to both services. Host networking with narrowly scoped packet-capture capabilities may be suitable, but must be validated against the selected image/runtime. Avoid broad privileged access unless a tested requirement justifies it.

Before finalising Compose configuration, validate trusted upstream images, pinned versions, capture-interface visibility, required capabilities, simultaneous capture, persistent paths, restart behaviour, and log rotation.

## 6. Deployment phases

### Phase 0 — Topology (not started)

- Confirm Proxmox bridges and switching mode.
- Confirm OPNsense interfaces and VLANs.
- Select the first monitored segment.
- Choose the packet-mirroring method.
- Allocate the management IP and DNS.

**Exit:** documented management and capture paths.

### Phase 1 — VM foundation

- Create Ubuntu Server VM with two NICs.
- Configure static management addressing.
- Restrict SSH to the administration network.
- Apply updates and baseline hardening.
- Verify that the capture NIC has no unintended IP route or default gateway.
- Record actual interface names and MAC addresses.

**Exit:** stable VM and documented interface mapping.

### Phase 2 — Packet visibility

- Confirm capture NIC link state and counters.
- Verify mirrored frames arrive.
- Use a short packet capture for troubleshooting.
- Confirm expected VLAN tags and source/destination addresses.
- Check packet drops.

**Exit:** repeatable proof that the intended traffic reaches the VM.

### Phase 3 — Service deployment

Deploy and validate Suricata and Zeek following their individual documentation:

- [Suricata deployment and validation](../../SERVICES/suricata/README.md)
- [Zeek deployment and validation](../../SERVICES/zeek/README.md)

**Exit:** both services can observe the intended traffic and generate their expected local logs.

### Phase 4 — Central integration (deferred)

Integrate the sensor with Wazuh only after the central Wazuh VM has been migrated and addressing is stable. See [network sensor integration](../../INTEGRATION/network-sensor.md).

## 7. Operational measurements

Record CPU/RAM utilisation, capture-interface counters and drops, service log volume per hour/day, disk growth, retention, and Wazuh ingestion rate. Do not set a fixed retention period until actual volume is measured.

## 8. Acceptance checklist

- [ ] VM uses approved Ubuntu release and fixed management IP.
- [ ] Management and capture NIC roles are documented.
- [ ] Capture NIC receives only intended mirrored traffic.
- [ ] Capture NIC has no unintended default route.
- [ ] Mirrored VLAN/source visibility is verified.
- [ ] Packet drops and resource use are recorded.
- [ ] Suricata and Zeek are validated using their own service checklists.
- [ ] Wazuh integration is tested after the planned agent rollout.

## 9. Pending decisions

| Decision | Reason |
|---|---|
| First monitored VLAN/segment | Must match final lab topology. |
| Proxmox mirror method | Depends on bridge/switch configuration. |
| VM ID and fixed IP | Must fit final addressing plan. |
| Capture interface name | Known after VM creation. |
| Container networking and capabilities | Must be tested with chosen images/runtime. |
