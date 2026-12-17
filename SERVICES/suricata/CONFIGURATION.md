# Suricata — Configuration Design

This document records the intended configuration and the decisions required before producing the final `suricata.yaml`. Do not copy placeholder interface names or network ranges into the live configuration.

## 1. Configuration objectives

- Passive inspection of traffic received from the sensor's capture interface.
- Accurate definition of internal lab networks.
- Structured EVE JSON events.
- Persistent rules and log directories.
- Predictable resource use and log volume.
- No packet dropping or inline IPS behaviour in the initial deployment.

## 2. Network variables

| Setting | Meaning | PROJECT SENTINEL value |
|---|---|---|
| Capture interface | NIC receiving mirrored packets | Pending VM deployment |
| HOME_NET | Internal networks considered trusted/local | Pending approved VLAN/subnet plan |
| EXTERNAL_NET | Networks outside HOME_NET | Normally defined relative to HOME_NET; verify syntax for selected version |
| Acquisition method | Packet capture backend | Select after testing host/kernel/image |
| Run mode | Packet-processing mode | To be selected based on measured traffic and vCPU allocation |

Do not set HOME_NET to an invented broad range. It must reflect the actual project VLANs that the sensor is intended to monitor.

## 3. EVE JSON

EVE is the primary structured event output planned for Wazuh integration.

Initial event categories to evaluate:

| Event type | Initial use | Consideration |
|---|---|---|
| alert | Detection signatures | Required for IDS alerting. |
| flow | Flow metadata | Useful context; can increase event volume. |
| dns | DNS transactions | Useful for suspicious-domain investigations. |
| http | HTTP metadata | Enable only where applicable and appropriate. |
| tls | TLS metadata | Metadata only; do not assume encrypted payload visibility. |
| stats | Engine and capture statistics | Useful for packet-drop and performance monitoring. |

Enable only the event types required for the initial use cases. Measure output volume before expanding collection.

## 4. Rules and rule paths

Keep vendor-managed rules separate from project-specific rules.

Proposed repository organisation:

    SERVICES/suricata/
    ├── README.md
    ├── DEPLOYMENT.md
    ├── CONFIGURATION.md
    ├── RULES.md
    ├── TESTING.md
    ├── OPERATIONS.md
    ├── WAZUH-INTEGRATION.md
    ├── SOURCES.md
    ├── config/
    │   └── (sanitised, version-controlled configuration when validated)
    └── rules/
        └── local.rules

Do not commit a live configuration until the actual interface, HOME_NET, paths, and version are known. Any published config must be sanitised and clearly labelled with the Suricata version it targets.

## 5. Container capture considerations

Suricata must receive packets from the capture NIC, not merely have network connectivity to the management network.

The final container configuration must be tested for:

- Visibility of the host capture interface.
- Required packet-capture capabilities.
- Access to the correct interface without granting unnecessary host privileges.
- Persistent EVE and engine log paths.
- Correct file ownership and permissions.
- Stable restart and update behaviour.

Host networking and capabilities such as `NET_RAW` or `NET_ADMIN` may be required depending on the selected capture method and image. Confirm from the selected image's documentation and runtime tests rather than copying a generic Compose example.

## 6. Configuration validation

Use the installed binary and its matching version's options. Common validation command:

    sudo suricata -T -c /path/to/suricata.yaml

Check the installed command's help and documentation if the selected image uses a different config path or wrapper.

A successful syntax/configuration test does not prove that the correct interface receives packets. Packet visibility and detection must be tested separately.

## 7. Change record

For each configuration change, record date, author, Suricata version, file changed, reason, test command, result, and evidence. Keep secrets and sensitive traffic data out of Git.
