# Network Sensor Deployment Plan

## 1. Objective

Deploy Suricata and Zeek on one dedicated Linux VM in Proxmox. The VM will receive mirrored traffic from a selected lab network segment and provide security events and protocol metadata to the central SOC.

The first milestone is visibility, not prevention. Suricata will run as a passive IDS and Zeek as a passive network monitor.

## 2. VM specification

Initial sizing proposal; adjust after observing traffic volume.

| Resource | Initial allocation | Notes |
|---|---:|---|
| vCPU | 4 | Increase if packet processing becomes CPU-bound. |
| RAM | 8 GB | Measure under representative traffic. |
| Disk | 60 GB | Configure retention and rotation; logs can grow quickly. |
| OS | Ubuntu Server 24.04 LTS | Minimal installation; restrict SSH to management. |
| VM name | NET-SENSOR-01 | Project naming convention; VM ID pending. |

Do not place Elasticsearch, another SIEM, or a duplicate Grafana stack on this VM. Wazuh remains the central SIEM.

## 3. Network interfaces

The intended design uses two virtual NICs.

| Role | Connection | Addressing | Purpose |
|---|---|---|---|
| Management | Management / SOC network | Static IP, to be assigned | SSH, updates, administration, Wazuh communication. |
| Capture | Dedicated mirrored-traffic bridge or port | No default gateway; normally no IP required | Receive mirrored packets for Suricata and Zeek. |

Discover actual Linux interface names after VM creation. Do not assume names or addresses in scripts.

### Capture source

A sensor cannot see every VLAN merely because it is connected to a Proxmox bridge. Traffic must be deliberately delivered to its capture NIC.

Possible designs to evaluate against the real topology:

1. OPNsense mirror/monitor source, where supported by the final virtual switching design.
2. Proxmox/Linux bridge mirroring or an upstream switch mirror.
3. A dedicated virtual tap/bridge receiving mirrored frames.

The correct method depends on Proxmox version, Linux bridge or Open vSwitch configuration, OPNsense virtual NIC layout, and where VLAN tagging occurs. Promiscuous mode alone does not create a mirror feed.

Start with **one VLAN or one well-defined traffic segment**. Confirm expected source/destination visibility, then expand in controlled stages.

## 4. Container design

Run Suricata and Zeek as separate services with independent configuration and persistent log directories.

Container networking must preserve access to the host capture interface. Host networking with narrowly scoped packet-capture capabilities may be suitable, but settings must be validated against the selected image and runtime. Do not grant broad privileged access by default.

Before writing the production Compose file, validate:

- Upstream-maintained or otherwise trusted images and pinned versions.
- Capture NIC visibility inside each service.
- Required Linux capabilities.
- Simultaneous capture by both tools without interface conflicts.
- Persistent configuration and log paths.
- Restart behaviour and log rotation.

Zeek publishes official Docker images. For Suricata, choose and document a trusted build/image route after checking upstream guidance and release requirements.

## 5. Rollout phases

### Phase 0 — Network design (not started)

- Confirm Proxmox networking and bridge names.
- Confirm OPNsense interfaces and VLAN layout.
- Select the first monitored segment.
- Decide how mirrored packets will reach the capture NIC.
- Allocate fixed management addressing and DNS.

**Exit criteria:** approved topology showing management and capture paths.

### Phase 1 — VM foundation

- Create Ubuntu Server VM.
- Configure static management address.
- Add the second capture NIC.
- Apply updates and baseline hardening.
- Restrict SSH to the administration network.
- Confirm the capture NIC has no unintended default route.

**Exit criteria:** stable VM, documented NIC names, and verified routing.

### Phase 2 — Capture validation

- Confirm link state and interface counters.
- Verify mirrored traffic reaches the capture NIC.
- Use a short packet capture for troubleshooting.
- Confirm expected VLAN tags and source/destination visibility.
- Check for dropped packets.

**Exit criteria:** reproducible evidence that intended traffic reaches the sensor. Do not install the full stack before this is proven.

### Phase 3 — Suricata IDS

- Deploy selected Suricata build/container.
- Configure HOME_NET and capture interface.
- Enable EVE JSON output.
- Load a documented ruleset and record update date.
- Validate configuration and rule loading.
- Run authorised test traffic and verify local alerts.

**Exit criteria:** local EVE JSON events and repeatable detection evidence.

### Phase 4 — Zeek monitoring

- Deploy selected Zeek container.
- Configure capture on the same mirrored source.
- Validate connection and protocol logs.
- Start with useful standard logs; avoid unnecessary high-volume logging.
- Confirm timestamps and log rotation.

**Exit criteria:** connection and selected protocol logs contain expected test traffic.

### Phase 5 — Central SOC integration (deferred)

- Deploy/confirm Wazuh agent after the central Wazuh VM migration and addressing are stable.
- Collect Suricata EVE JSON using Wazuh JSON log collection.
- Collect selected Zeek logs in JSON format where practical.
- Verify parsing, indexing, alert generation, and dashboard visibility.
- Tune rules and filters to protect manager capacity.

**Exit criteria:** sensor events are searchable in Wazuh and traceable to controlled test traffic.

### Phase 6 — Expansion and optimisation

- Add further mirrored VLANs one at a time.
- Measure packet loss, CPU, RAM, disk growth, and event volume.
- Tune capture and logging.
- Review retention and access controls.
- Consider IPS or automated blocking only as a separate approved phase with rollback procedures.

## 6. Resource and retention considerations

Suricata and Zeek both process the same traffic and can produce substantial logs. Revisit disk sizing after representative testing.

Record CPU/RAM utilisation, interface counters and packet drops, Suricata statistics and alert volume, Zeek log volume per hour/day, disk growth, retention, and Wazuh ingestion rate.

Do not define a fixed retention period until actual event volume is measured.

## 7. Validation checklist

- [ ] VM uses approved Ubuntu release and fixed management IP.
- [ ] Management and capture NIC roles are documented.
- [ ] Capture NIC receives only intended mirrored traffic.
- [ ] No unintended default route exists on capture NIC.
- [ ] Suricata starts and loads the intended ruleset.
- [ ] Suricata EVE JSON is valid and contains test events.
- [ ] Zeek starts and writes valid connection/protocol logs.
- [ ] Both tools observe the mirrored source concurrently.
- [ ] Packet drops and resource usage are recorded.
- [ ] Wazuh integration is tested after agent rollout.
- [ ] Evidence contains no credentials or sensitive production data.

## 8. Decisions pending

| Decision | Reason |
|---|---|
| First monitored VLAN/segment | Must match final lab topology. |
| Proxmox mirror method | Depends on bridge/switch configuration. |
| VM ID and fixed IP | Must fit final addressing plan. |
| Capture interface name | Known only after VM creation. |
| Container image and pinned version | Must be validated against upstream support and capture requirements. |
| Wazuh agent rollout | Deferred until Wazuh migration and node addressing are complete. |
