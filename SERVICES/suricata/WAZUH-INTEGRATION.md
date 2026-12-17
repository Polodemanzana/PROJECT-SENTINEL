# Suricata → Wazuh Integration

This document covers the Suricata side of central event collection. The overall event flow and architecture are described in [INTEGRATION/network-sensor.md](../../INTEGRATION/network-sensor.md).

## 1. Objective

Collect Suricata EVE JSON from the network sensor and make selected network detections searchable in the central Wazuh platform.

Integration is **planned, not yet deployed**. The Wazuh agent rollout is deferred until the central Wazuh VM migration and fixed addressing are complete.

## 2. Event path

    Mirrored traffic
          |
       Suricata
          |
       eve.json
          |
      Wazuh agent
          |
     Wazuh Manager
          |
    Indexer / Dashboard

## 3. Local log requirements

Before enabling collection:

- EVE JSON is enabled and written to a persistent host-visible path.
- Each line is a valid standalone JSON object.
- The Wazuh agent user can read the file.
- The log path is stable across container restarts.
- Timestamps and event fields are present.
- The file is not rotated in a way that causes missed or duplicated collection.

The final path must be taken from the deployed volume mapping. Do not assume the illustrative path below is correct.

## 4. Illustrative Wazuh agent configuration

Reference example only; apply after confirming the real path and permissions:

    <localfile>
      <location>/var/log/suricata/eve.json</location>
      <log_format>json</log_format>
    </localfile>

Restart/reload the agent using the procedure appropriate for the installed agent version and confirm it reads the file without errors.

## 5. Wazuh-side validation

1. Verify the sensor agent is Active.
2. Confirm Wazuh reports no file-collection errors.
3. Generate an authorised test signature event.
4. Search for the corresponding Suricata event in Wazuh.
5. Confirm useful fields are parsed and searchable.
6. Check whether the installed Wazuh version's built-in Suricata decoders/rules apply to the event.
7. Only create custom decoders or rules if required by the actual event structure.
8. Record event volume and manager resource impact.

Do not assume that receiving a JSON event automatically means a Wazuh alert is generated. Collection, decoding, and rule matching are separate stages.

## 6. Acceptance criteria

- Suricata writes valid EVE JSON locally.
- Wazuh agent reads the persistent file.
- Events arrive at the central manager.
- Relevant fields are searchable.
- A controlled test event can be traced from packet to Suricata log to Wazuh.
- No excessive duplicate ingestion or manager overload is observed.

## 7. Security

Do not expose Wazuh credentials or agent keys in Git. Do not commit raw EVE logs unless reviewed and sanitised. Keep the management channel restricted to the SOC network.
