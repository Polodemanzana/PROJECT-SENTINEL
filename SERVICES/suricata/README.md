# Suricata — Network IDS/IPS

Suricata is the signature-based network detection component of PROJECT SENTINEL. It inspects traffic delivered to the dedicated network sensor and produces structured security events.

## Role in the project

- Detect network activity matching configured signatures and protocol rules.
- Generate EVE JSON events for alerts and selected protocol metadata.
- Provide network detection evidence to the central Wazuh SIEM.
- Operate initially in passive IDS mode. Inline IPS/blocking is a later, separately approved phase.

## Planned deployment

Suricata is planned as an independent container on VM 03 – NET-SENSOR-01, alongside Zeek. The VM will have a management NIC and a separate capture NIC connected to a deliberately mirrored traffic source.

A standard Proxmox bridge connection does not by itself guarantee visibility of all VLAN traffic. The mirroring path must be designed and tested before Suricata configuration is finalised.

## Configuration decisions pending

- Capture interface name and mirrored VLAN/segment.
- HOME_NET values from the approved addressing plan.
- Trusted container image/build and pinned release.
- EVE event types and persistent log path.
- Ruleset source, update policy, and version.
- Wazuh agent rollout and log collection path.

## Validation criteria

1. Suricata starts successfully and loads its rules.
2. The capture interface receives expected mirrored traffic.
3. EVE JSON contains valid events.
4. An authorised test produces the expected alert.
5. Capture drops and resource usage are recorded.
6. Selected events are later visible in Wazuh.

## Related documentation

- [Central network sensor design](../network-monitoring/README.md)
- [Deployment plan](../network-monitoring/DEPLOYMENT-PLAN.md)
- [Wazuh integration plan](../network-monitoring/INTEGRATION.md)
- [Technical sources](SOURCES.md)

**Status:** design documented; installation and validation pending.
