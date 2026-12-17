# SOC Services, Detection, and Response

This section documents the SOC and SOAR tools. Each service has its own folder for purpose, architecture, installation, configuration, ports, requirements, tests, operational notes, and service-specific sources.

## SIEM / XDR

- [wazuh/](wazuh/): Manager, Indexer, Dashboard, endpoint agents, rules, and central analysis.

## Network Detection and Analysis

- [suricata/](suricata/): IDS/IPS detection engine, rules, and EVE JSON events.
- [zeek/](zeek/): network security monitoring, protocol analysis, and structured logs.
- [cowrie/](cowrie/): SSH/Telnet honeypot.

The shared VM and packet-mirroring design is documented under [INFRASTRUCTURE/network-sensor](../INFRASTRUCTURE/network-sensor/). Data flow into Wazuh is documented in [INTEGRATION/network-sensor.md](../INTEGRATION/network-sensor.md).

## Incident Management and Intelligence

- [thehive/](thehive/): cases and incident management.
- [cortex/](cortex/): analyzers and responders.
- [misp/](misp/): threat intelligence and indicators of compromise.

## Automation

- [shuffle/](shuffle/): SOAR workflows.
- [python/](python/): custom scripts and API integrations.

## Integration model

Network and endpoint telemetry is centralised in Wazuh. Selected alerts and indicators can then feed the incident-management and automation workflow. The integration overview is maintained in [INTEGRATION](../INTEGRATION/).

Kubernetes security is documented separately in [KUBERNETES-CLOUD](../KUBERNETES-CLOUD/).

**Important:** documentation distinguishes planned components from deployed and validated components. A configuration is not operational until its test evidence is recorded.
