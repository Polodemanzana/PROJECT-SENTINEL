# SOC Services, Detection, and Response

This section documents the SOC and SOAR tools. Each tool has its own folder for installation, configuration, ports, requirements, tests, issues, and integration.

## SIEM / XDR
- `wazuh/`: Manager, Indexer, Dashboard, and agents.

## Network Detection and Analysis
- `suricata/`: IDS/IPS and detection rules.
- `zeek/`: traffic and protocol analysis.
- `cowrie/`: SSH/Telnet honeypot.

## Incident Management and Intelligence
- `thehive/`: cases and incidents.
- `cortex/`: analyzers and responders.
- `misp/`: threat intelligence and indicators of compromise.

## Automation
- `shuffle/`: SOAR workflows.
- `python/`: custom scripts and API integrations.

The integration of these tools is documented in [INTEGRATION](../INTEGRATION/). Kubernetes security is documented separately in [KUBERNETES-CLOUD](../KUBERNETES-CLOUD/).
