# K3s Information Sources

Reference document for designing, deploying, and validating the K3s cluster within PROJECT SENTINEL.

**Usage guideline:** prioritise the official K3s documentation and check it against the installed K3s version. Pages under `/latest/` may change with new releases. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [K3s Documentation](https://docs.k3s.io/) | Main technical reference. |
| Requirements | [Installation requirements](https://docs.k3s.io/installation/requirements) | CPU, RAM, disk (SSD for etcd), supported OS, and required ports (6443, 8472/UDP, 10250). |
| High availability | [High Availability Embedded etcd](https://docs.k3s.io/datastore/ha-embedded) | HA needs 3 or more server nodes (odd number for quorum) and ports 2379–2380 between servers. |
| High availability (SUSE mirror) | [High Availability Embedded etcd — SUSE](https://documentation.suse.com/cloudnative/k3s/latest/en/datastore/ha-embedded.html) | Same content; used to cross-check the HA requirements. |

## 2. Project Design Decisions

| Decision | Source | Use in the project |
|---|---|---|
| Topology | [Installation requirements](https://docs.k3s.io/installation/requirements) | Production: 1 server (`k3s-master01`, 10.10.60.10) + 2 agents. HA with 3 servers is optional. |
| Network ranges | [Installation requirements](https://docs.k3s.io/installation/requirements) | Default K3s ranges: pods 10.42.0.0/16, services 10.43.0.0/16, cluster DNS 10.43.0.10. They must not overlap any lab VLAN. |
| Bundled components | [K3s Documentation](https://docs.k3s.io/) | Keep Traefik, ServiceLB, local-path storage, and the embedded NetworkPolicy controller; no MetalLB or Longhorn needed. |
| Audit log | [K3s Documentation](https://docs.k3s.io/) | Enable `audit-log-path` on the API server so Wazuh can collect Kubernetes API activity. |

## 3. Applying These Sources to the TFG

1. Confirm the VM specifications and SSD-backed storage before installing K3s.
2. Check that the pod and service ranges do not overlap the VLAN plan.
3. Open only the required ports between nodes in OPNsense.
4. Validate the cluster in the local staging environment (k3d) before the production nodes are available.
5. Record the installed version, node list, and evidence for every change.

## 4. Consultation and Version Log

Complete this log whenever a source is used for a specific installation, change, or test.

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Cluster topology and HA requirements | Pending deployment | K3s requirements and HA embedded etcd (docs.k3s.io and SUSE mirror) | Chosen topology: 1 server + 2 agents; HA documented as optional. |
| 15/12/2026 | Local staging tooling (Windows laptop) | k3d 5.9.0 (K3s v1.35.5-k3s1); kubectl 1.37.4; Helm 4.3.3; Docker Desktop 4.102.0 | — (installed with winget) | Tools installed. Docker Desktop needed WSL, which was installed after a pending Windows reboot. WSL limited to 5 GB RAM / 4 CPU because the laptop has 16 GB RAM. |
| 15/12/2026 | k3d staging cluster and API audit log | k3d 5.9.0; K3s v1.35.5-k3s1 | K3s requirements; `k3s/staging/k3d-staging.yaml` | Single-node staging created with `staging.ps1`; audit log verified at `/var/log/kubernetes/audit.log`. With every component enabled the 5 GB WSL VM swapped and the API server timed out, so monitoring became an optional profile in `dev`. |
| 15/12/2026 | Staging validation tests K8S-01 to K8S-03 | K3s v1.35.5-k3s1; Kyverno 1.20.0; Trivy Operator 0.37.0; Falco 0.45.2 | Chart default values (kube-prometheus-stack, Loki) to confirm the README statements | Privileged pod denied, vulnerable image reported, runtime file read detected. Reports in `TESTS/kubernetes/`, outputs in `EVIDENCE/kubernetes/`. |

---
The sources above are technical references. Final configurations, executed commands, IP addresses, enabled ports, and results must be documented in the relevant installation and evidence sections of the repository.
