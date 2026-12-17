# Integration

This is a central part of the TFG: document how components communicate, what data they exchange, and how responses are triggered.

## Planned integrations

- [Network sensor → Wazuh](network-sensor.md): Suricata EVE JSON and Zeek protocol logs collected by the sensor's Wazuh agent.
- Wazuh / Suricata → TheHive: send alerts or create incidents based on detections.
- TheHive ↔ Cortex: analyse observables and execute responders.
- MISP → TheHive/Cortex: query and enrich indicators of compromise.
- Shuffle + Python/APIs: orchestrate workflows.
- Shuffle → OPNsense: potential IP blocking when defined conditions are met.
- Kubernetes/Falco → SOC: forward and analyse cloud-native security events.
- Service APIs → custom dashboard: retrieve alerts, incidents, agents, and status.

The shared sensor VM and packet-mirroring design are documented in [INFRASTRUCTURE/network-sensor](../INFRASTRUCTURE/network-sensor/).

Each integration must include a diagram, prerequisites, authentication without exposing secrets, configuration, a successful test, and known limitations.
