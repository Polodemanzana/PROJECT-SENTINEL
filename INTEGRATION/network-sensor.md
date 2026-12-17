# Network Sensor Integration — Suricata, Zeek, and Wazuh

This document describes how the independently documented network-monitoring services feed the central SOC. It covers data flow and collection, not the VM build or the internal configuration of each service.

## Target event flow

    Lab VLAN / OPNsense
             |
       Traffic mirror
             |
       NET-SENSOR-01
          /      \
     Suricata    Zeek
     EVE JSON    Protocol logs
          \      /
          Wazuh agent
               |
         Wazuh Manager
               |
       SOC investigation

This is the target architecture. It is not evidence that the services or integration are already deployed.

## Component responsibilities

| Component | Output | SOC value |
|---|---|---|
| Suricata | EVE JSON: alerts and selected protocol metadata | Signature/rule-based network detection. |
| Zeek | Connection and protocol logs | Context about hosts, protocols, and observed sessions. |
| Wazuh | Centralised events and alerts | Search, correlation, alerting, and investigation. |

Service-specific documentation:
- [Suricata](../SERVICES/suricata/README.md)
- [Zeek](../SERVICES/zeek/README.md)
- [Wazuh](../SERVICES/wazuh/README.md)
- [Sensor VM and packet delivery](../INFRASTRUCTURE/network-sensor/README.md)

## Wazuh collection approach

The intended initial method is a Wazuh agent on the sensor VM collecting persistent local log files.

- Collect Suricata EVE JSON using Wazuh's JSON log format.
- Configure Zeek JSON output where appropriate and collect selected logs (initially connection, DNS, HTTP, TLS/SSL, and notice, subject to the use cases).
- Ensure paths are persistent and readable by the agent.
- Validate each JSON line before enabling collection.
- Inspect actual events in Wazuh before creating custom decoders or detection rules.

Agent rollout is deferred until the central Wazuh VM migration and fixed addressing plan are complete.

## Illustrative Wazuh collection blocks

These examples are references only. Do not copy until actual paths and formats have been confirmed.

    <localfile>
      <location>/var/log/suricata/eve.json</location>
      <log_format>json</log_format>
    </localfile>

    <localfile>
      <location>/var/log/zeek/current/conn.log</location>
      <log_format>json</log_format>
    </localfile>

The Zeek path is a placeholder. If Zeek writes TSV, either configure JSON output or use a collection/decoding strategy appropriate to TSV. Do not declare TSV data as JSON.

## Validation sequence

1. Confirm both services write local logs.
2. Generate an authorised test flow from a lab client.
3. Identify the flow in Zeek connection metadata.
4. Trigger a controlled Suricata test signature and verify the EVE alert.
5. Confirm the Wazuh agent reads the files without errors.
6. Confirm events arrive at the manager and are indexed.
7. Verify parsing/decoders where required.
8. Tune rules after inspecting real event structures.
9. Record timestamps, source/destination addresses, event IDs, and evidence.

## Demonstration scenario

Use an isolated attacker VM to generate a controlled scan or test signature against a lab target:

- Suricata identifies traffic matching an enabled rule.
- Zeek records the relevant connections and protocol context.
- Wazuh centralises the logs.
- The team correlates evidence and records detection time.

Only test systems inside the authorised PROJECT SENTINEL lab.

## Later response automation

After detection and collection are stable, selected high-confidence alerts may feed TheHive, Cortex, MISP, and Shuffle. Any OPNsense containment action requires safeguards, allow-listing, approval, logging, and rollback. Automated blocking is outside the initial deployment phase.
