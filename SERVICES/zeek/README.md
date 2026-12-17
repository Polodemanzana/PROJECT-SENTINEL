# Zeek — Network Security Monitoring

Zeek is the network security monitoring and protocol-analysis component of PROJECT SENTINEL. It analyses observed traffic and creates structured records that provide context around network activity.

## Role in the project

Zeek complements Suricata rather than replacing it:

- Suricata focuses on signature- and rule-based detection.
- Zeek provides connection and protocol metadata, including DNS, HTTP, TLS, and other supported activity.
- Wazuh provides central collection, correlation, alerting, and investigation.

## Deployment context

Zeek will run as an independent service/container on the shared VM **NET-SENSOR-01**, using the same mirrored traffic source as Suricata. The VM, interfaces, and packet-mirroring path are documented in [Network Sensor Infrastructure](../../INFRASTRUCTURE/network-sensor/README.md).

## Configuration and implementation

The following details belong in this service folder as implementation progresses:

- Official/trusted image and pinned release.
- Capture interface and required packet-capture capabilities.
- Initial log selection (connection, DNS, HTTP, TLS/SSL, notice).
- JSON output where appropriate for Wazuh collection.
- Persistent log paths, timestamps, rotation, and resource measurements.
- Configuration validation and test evidence.

If Zeek writes TSV, the collection method must match that format; do not label TSV as JSON.

## Validation criteria

1. Zeek starts and captures from the intended interface.
2. Connection logs record controlled test connections.
3. Selected protocol logs contain expected test activity.
4. Log format, timestamps, rotation, and persistent paths are verified.
5. Resource use and log volume are measured.
6. Selected logs are later collected by Wazuh.

## Related documentation

- [Network sensor VM and capture network](../../INFRASTRUCTURE/network-sensor/README.md)
- [Suricata and Zeek event integration](../../INTEGRATION/network-sensor.md)
- [Zeek technical sources](SOURCES.md)

**Status:** design documented; installation and validation pending.
