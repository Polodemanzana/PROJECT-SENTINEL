# Suricata — Deployment Plan

This document covers the Suricata service itself. The Proxmox VM, virtual NICs, and packet-mirroring method are managed in [Network Sensor Infrastructure](../../INFRASTRUCTURE/network-sensor/DEPLOYMENT-PLAN.md).

## 1. Deployment target

- Host: `NET-SENSOR-01`
- OS: Ubuntu Server 24.04 LTS (proposed)
- Runtime: dedicated Suricata container (proposed)
- Mode: passive IDS
- Input: mirrored traffic on the dedicated capture interface
- Output: persistent EVE JSON log
- SIEM: Wazuh, integrated in a later phase

The final image/build and version must be chosen from trusted upstream sources and pinned before implementation. Do not use an unpinned `latest` tag for a reproducible TFG deployment.

## 2. Prerequisites

Before installing Suricata, confirm:

- [ ] The sensor VM exists and has stable management addressing.
- [ ] The capture NIC is connected to the approved mirror source.
- [ ] A packet capture on the host confirms that expected traffic reaches the capture NIC.
- [ ] The actual Linux interface name and MAC address are recorded.
- [ ] The first monitored VLAN/subnet is approved and documented.
- [ ] HOME_NET values are known from the final network plan.
- [ ] Disk space and log-retention approach are defined.
- [ ] The selected Suricata image/build and version are documented.

Do not troubleshoot Suricata rules while the VM is receiving no mirrored traffic. Validate the packet path first.

## 3. Deployment stages

### Stage A — Select installation method

Evaluate the official Suricata installation guidance and trusted container options. Record:

- Suricata release and build source.
- Image name and immutable digest, if using a container.
- Host kernel and container runtime versions.
- Required Linux capabilities and interface access.
- Configuration and log mount paths.

The container must be able to access the host capture interface. Host networking may be appropriate, but the exact network mode and capabilities depend on the selected image. Do not add `privileged: true` by default.

### Stage B — Prepare persistent directories

Proposed host-side layout (finalise after selecting the image and UID/GID):

    /opt/sentinel/suricata/
    ├── config/
    │   └── suricata.yaml
    ├── rules/
    │   └── local.rules
    └── logs/
        ├── eve.json
        └── suricata.log

The exact paths inside the container must match the selected image. Preserve configuration and logs outside the container's writable layer.

### Stage C — Initial configuration

Configure the minimum required items:

- Capture interface and packet acquisition method.
- HOME_NET and EXTERNAL_NET.
- EVE JSON output.
- Alert and relevant protocol event types.
- Rule paths and rule-update method.
- Logging and rotation.
- Run mode appropriate for the VM's vCPU and capture method.

See [CONFIGURATION.md](CONFIGURATION.md).

### Stage D — Validate service

- Validate configuration with the installed Suricata binary.
- Confirm the process is using the intended interface.
- Confirm rules load successfully.
- Confirm EVE JSON is being written.
- Generate authorised test traffic and verify expected events.

See [TESTING.md](TESTING.md).

### Stage E — Prepare central collection

After local logging is stable, configure the Wazuh agent and collection path according to [WAZUH-INTEGRATION.md](WAZUH-INTEGRATION.md). Agent deployment is deferred until the central Wazuh VM migration and addressing plan are complete.

## 4. Configuration and evidence versioning

For every deployment change, record:

| Field | Value to record |
|---|---|
| Date | YYYY-MM-DD |
| Suricata version | Exact version from binary/package |
| Image | Repository/name and tag |
| Image digest | Immutable digest, if containerised |
| Host OS/kernel | Exact versions |
| Capture interface | Actual interface name and MAC |
| Mirror source | Proxmox bridge/OPNsense/switch and monitored segment |
| HOME_NET | Approved subnet list |
| Ruleset | Source and last update |
| Configuration revision | Git commit |
| Test result | Pass/fail and evidence reference |

## 5. Rollback

If a configuration update prevents Suricata from starting or causes excessive resource use:

1. Stop/revert the last change.
2. Restore the last known-good configuration and rules snapshot.
3. Validate configuration before restarting.
4. Confirm the service is capturing and writing logs.
5. Record the failure, cause, and corrective action.

Do not switch to IPS mode as a troubleshooting shortcut.

## 6. Completion criteria

Deployment is complete only when Suricata starts reliably, captures the intended traffic, loads the documented ruleset, writes valid EVE JSON, detects an authorised test event, and has reproducible evidence. Wazuh integration is a separate acceptance stage.
