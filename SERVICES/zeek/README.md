# Zeek — Network Security Monitoring

Zeek is the network security monitoring and protocol-analysis component of PROJECT SENTINEL. It analyses observed traffic and creates structured records that provide context around network activity.

## Role in the project

Zeek complements Suricata rather than replacing it:

- Suricata focuses on signature- and rule-based detection.
- Zeek provides connection and protocol metadata, including DNS, HTTP, TLS, and other supported activity.
- Wazuh provides central collection, correlation, alerting, and investigation.

## Planned deployment

Zeek is planned as an independent container on VM 03 – NET-SENSOR-01, sharing the sensor's mirrored traffic source with Suricata. The final container networking and packet-capture permissions must be tested before deployment is considered complete.

The Zeek project publishes official Docker images. The final release will be pinned after compatibility and capture tests.

## Initial log selection

The initial validation will focus on connection records and selected protocol logs (for example, DNS, HTTP, TLS/SSL, and notice). JSON output is preferred for straightforward Wazuh collection. If TSV output is retained, the collection method must match that format.

## Validation criteria

1. Zeek starts and captures from the intended interface.
2. Connection logs record controlled test connections.
3. Selected protocol logs contain expected test activity.
4. Log format, timestamps, rotation, and persistent paths are verified.
5. Resource use and log volume are measured.
6. Selected logs are later collected by Wazuh.

## Related documentation

- [Central network sensor design](../network-monitoring/README.md)
- [Deployment plan](../network-monitoring/DEPLOYMENT-PLAN.md)
- [Wazuh integration plan](../network-monitoring/INTEGRATION.md)
- [Technical sources](SOURCES.md)

**Status:** design documented; installation and validation pending.
