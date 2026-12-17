# Network Sensor Integration Plan

## 1. Target event flow

Mirrored lab traffic is analysed locally by Suricata and Zeek. Selected logs are collected by the Wazuh agent and forwarded to the central Wazuh manager.

    Lab VLAN / OPNsense
             |
       Traffic mirror
             |
      NET-SENSOR-01
        /         \
   Suricata       Zeek
   EVE JSON       Protocol logs
        \         /
         Wazuh agent
              |
        Wazuh Manager
              |
       SOC investigation
      / alerts / dashboard

This is the target design, not a statement that integration is deployed.

## 2. Event responsibilities

| Component | Primary output | SOC value |
|---|---|---|
| Suricata | EVE JSON: alerts, flows, DNS, HTTP, TLS and other enabled event types | Rule-based detection and actionable signatures. |
| Zeek | Structured connection and protocol logs | Context about communicating hosts, protocols, and observable session metadata. |
| Wazuh | Centralised events and alerts | Correlation, search, alerting, and endpoint/network context. |

Avoid collecting every possible log by default. Select sources based on use cases, storage, and manager ingestion capacity.

## 3. Wazuh collection approach

The preferred initial approach is a Wazuh agent on the sensor VM collecting local files.

- Suricata: collect EVE JSON using Wazuh log format json.
- Zeek: configure JSON output where appropriate and collect selected logs (initially connection, DNS, HTTP, TLS/SSL, and notice, subject to final use cases).
- Keep log paths persistent and accessible to the agent.
- Verify each JSON line is a valid JSON object.
- Validate events in Wazuh before writing custom decoders or rules.

The agent rollout is deferred until the Wazuh VM migration and fixed IP plan are complete.

## 4. Example collection blocks (reference only)

Illustrative Wazuh agent configuration. Do not copy until actual log paths, output formats, and agent rollout are confirmed.

    <localfile>
      <location>/var/log/suricata/eve.json</location>
      <log_format>json</log_format>
    </localfile>

    <localfile>
      <location>/var/log/zeek/current/conn.log</location>
      <log_format>json</log_format>
    </localfile>

The Zeek path is a placeholder. Actual container volume and host path must be documented after deployment. If Zeek writes TSV rather than JSON, either configure JSON output or use a collection/decoding strategy matching that format; do not label TSV as JSON.

## 5. Integration validation

1. Confirm Suricata and Zeek write local logs.
2. Generate one authorised test flow from a lab client.
3. Identify the flow in Zeek connection metadata.
4. Generate a controlled signature match and verify the Suricata EVE alert.
5. Confirm the Wazuh agent reads the files without errors.
6. Confirm events arrive at the manager and are indexed.
7. Confirm relevant Suricata integration/decoders are enabled where required.
8. Tune rules only after inspecting actual event structure.
9. Record timestamps, source/destination addresses, event identifiers, and screenshots.

## 6. Planned demonstration

A suitable demonstration is a controlled network scan or test signature from an isolated attacker VM against a lab target:

- Suricata produces a signature-based alert when a matching rule is enabled.
- Zeek records relevant connections and protocol context.
- Wazuh centralises the logs and presents the resulting event/alert.
- The team correlates evidence and records detection time.

Only perform tests against systems in the authorised PROJECT SENTINEL lab.

## 7. Later automation

After detection and central collection are stable, selected high-confidence alerts may feed the incident-response workflow (TheHive, Cortex, MISP, and Shuffle). Any OPNsense containment action must include safeguards, allow-listing, approval, logging, and rollback. Automated blocking is not part of the initial sensor deployment.
