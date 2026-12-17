# Suricata — Network IDS/IPS

Suricata is the signature-based network detection component of PROJECT SENTINEL. It inspects traffic delivered to the network sensor and produces structured security events.

## Role in the project

- Detect network activity matching configured signatures and protocol rules.
- Generate EVE JSON events for alerts and selected protocol metadata.
- Provide network detection evidence to the central Wazuh SIEM.
- Operate initially in passive IDS mode. Inline IPS/blocking is a later, separately approved phase.

## Deployment context

Suricata will run as an independent service/container on the shared VM **NET-SENSOR-01**, alongside Zeek. The VM, interfaces, and packet-mirroring path are documented in [Network Sensor Infrastructure](../../INFRASTRUCTURE/network-sensor/README.md).

## Configuration and implementation

The following details belong in this service folder as implementation progresses:

- Trusted image/build and pinned release.
- Capture interface and HOME_NET values from the approved addressing plan.
- EVE event types and persistent log path.
- Ruleset source, update policy, and version.
- Container capabilities/network mode and least-privilege requirements.
- Configuration validation, test alerts, and operational evidence.

## Validation criteria

1. Suricata starts successfully and loads its rules.
2. It receives the expected mirrored traffic.
3. EVE JSON contains valid events.
4. An authorised test produces the expected alert.
5. Capture drops and resource usage are recorded.
6. Selected events are later visible in Wazuh.

## Related documentation

- [Network sensor VM and capture network](../../INFRASTRUCTURE/network-sensor/README.md)
- [Suricata and Zeek event integration](../../INTEGRATION/network-sensor.md)
- [Suricata technical sources](SOURCES.md)

**Status:** design documented; installation and validation pending.
