# PROJECT SENTINEL

**Integrated SOC + SOAR + Kubernetes Security platform**, deployed on Proxmox to simulate an enterprise environment, generate controlled attack scenarios, detect threats, investigate incidents, and automate responses.

The project is developed by a team of four members. The goal is not to install isolated tools, but to integrate them into a common detection, analysis, response, and visualisation workflow.

## Project areas

1. **Enterprise infrastructure and networking:** Proxmox VE, OPNsense, Active Directory, DNS, Windows 11 clients, Linux servers, VLANs, DMZ, attacker machine, and HAProxy.
2. **SOC and detection:** Wazuh, Suricata, Zeek, and Cowrie.
3. **Incident management and SOAR:** TheHive, Cortex, MISP, Shuffle, and Python scripts/APIs.
4. **Kubernetes and Cloud Security:** K3s, Argo CD, Falco, Trivy, Kyverno, Prometheus, Grafana, and Loki.
5. **Custom dashboard:** React frontend and Python/FastAPI backend to centralise security status.
6. **Integration and validation:** workflows between tools, attack scenarios, MTTD/MTTR metrics, and evidence.

## Repository structure

| Directory | Contents |
|---|---|
| [DOCUMENTATION](DOCUMENTATION/) | Project report, planning, team, and bibliography |
| [ARCHITECTURE](ARCHITECTURE/) | Topology, logical design, networks, VLANs, and inventory |
| [INFRASTRUCTURE](INFRASTRUCTURE/) | Proxmox, OPNsense, AD, DNS, servers, and HAProxy |
| [SERVICES](SERVICES/) | SOC, detection, incident-management, and SOAR tools |
| [INTEGRATION](INTEGRATION/) | Integrations, APIs, and response workflows |
| [TESTS](TESTS/) | Attack scenarios, validation, and metrics |
| [EVIDENCE](EVIDENCE/) | Screenshots, results, and evidence |
| [KUBERNETES-CLOUD](KUBERNETES-CLOUD/) | K3s, GitOps, and cloud-native security |
| [DASHBOARD](DASHBOARD/) | Custom React + FastAPI dashboard |
| [APPENDICES](APPENDICES/) | Scripts, sample configurations, and templates |

## Work allocation

- **Member 1 — Infrastructure and networking:** Proxmox, OPNsense, VLANs, AD/DNS, servers, HAProxy, and Ansible.
- **Member 2 — SOC and detection:** Wazuh, Suricata, Zeek, Cowrie, and detection rules.
- **Member 3 — Incidents and SOAR:** TheHive, Cortex, MISP, Shuffle, Python, and API integrations.
- **Member 4 — Kubernetes, Cloud Security, and dashboard:** K3s, Argo CD, Falco, Trivy, Kyverno, Prometheus, Grafana, Loki, and the custom dashboard.

Integration, testing, and documentation are shared responsibilities across all four members.

## Reference workflow

Controlled attack → detection (Suricata/Wazuh/Zeek) → investigation (TheHive/Cortex/MISP) → automation (Shuffle/Python) → containment (for example, OPNsense) → dashboard update → evidence and metrics recording.

## Objectives and metrics

- Detect attacks and suspicious behaviour.
- Investigate and manage incidents.
- Enrich indicators of compromise.
- Automate responses under controlled conditions.
- Monitor Kubernetes security.
- Measure MTTD, MTTR, detection rate, and false positives.

## Good practices

- Do not upload passwords, tokens, private keys, private certificates, or personal data.
- Use `.env.example` files with fictional values; never upload real `.env` files.
- Do not publish configurations that expose credentials or sensitive information.
- Keep reusable scripts and technical material in [APPENDICES](APPENDICES/).
- Run attack simulations only inside the isolated and authorised lab.

**Status:** in development. The repository will be completed as components are deployed, integrated, and validated.
