# K3s — Lightweight Kubernetes

K3s is a certified, lightweight Kubernetes distribution packaged as a single binary. It bundles the components a small cluster needs (container runtime, networking, DNS, ingress, and storage), which makes it suitable for a lab built on Proxmox virtual machines. In PROJECT SENTINEL it is the cloud-native platform where the company workloads run and where Kubernetes security is demonstrated.

## Main components

| Component | What it is and what it does |
|---|---|
| **Server node** | Runs the API server, scheduler, controller manager, and the datastore. It is the control plane of the cluster. |
| **Agent node** | Runs the workloads (pods). It registers with the server using a shared token. |
| **containerd** | Container runtime embedded in K3s. Its socket is `/run/k3s/containerd/containerd.sock`. |
| **Flannel** | Pod network (VXLAN, UDP 8472) and embedded NetworkPolicy controller. |
| **CoreDNS** | Cluster DNS (10.43.0.10). |
| **Traefik / ServiceLB** | Bundled ingress controller and load balancer for `LoadBalancer` services. |
| **local-path provisioner** | Creates persistent volumes on the node disk. |

## How K3s works in the project

1. The server node (`k3s-master01`, 10.10.60.10) exposes the Kubernetes API on port 6443.
2. Agent nodes join the server and run the workloads.
3. Argo CD, installed once, deploys every other component from this repository (see [argocd](../argocd/)).
4. The API server writes an **audit log** of every change (create, update, delete, exec) to `/var/log/kubernetes/audit.log`, so the SOC can see who did what in the cluster.

## Network values

| Parameter | Value |
|---|---|
| Node network | 10.10.60.0/24 |
| Pod CIDR | 10.42.0.0/16 (K3s default) |
| Service CIDR | 10.43.0.0/16 (K3s default) |
| Cluster DNS | 10.43.0.10 |
| Kubernetes API | 10.10.60.10:6443 |

## Files in this folder

| File | Purpose |
|---|---|
| [audit-policy.yaml](audit-policy.yaml) | API audit policy. Ignores read-only requests and never logs Secret contents. |
| [staging/k3d-staging.yaml](staging/k3d-staging.yaml) | Local single-node staging cluster (k3d) with the same audit flags as production. |
| [staging/staging.ps1](staging/staging.ps1) | Creates (`up`) or deletes (`down`) the staging cluster and bootstraps Argo CD. |
| [SOURCES.md](SOURCES.md) | Official documentation, references, and consultation log. |

## Production installation

On the server node, create `/etc/rancher/k3s/config.yaml`:

```yaml
node-ip: 10.10.60.10
kube-apiserver-arg:
  - audit-policy-file=/etc/rancher/k3s/audit.yaml
  - audit-log-path=/var/log/kubernetes/audit.log
  - audit-log-maxsize=50
  - audit-log-maxbackup=2
```

Copy `audit-policy.yaml` to `/etc/rancher/k3s/audit.yaml`, then run `curl -sfL https://get.k3s.io | sh -`. Agents join with `K3S_URL=https://10.10.60.10:6443` and the token in `/var/lib/rancher/k3s/server/node-token`.

Required ports: 6443/tcp (API), 10250/tcp (kubelet), and 8472/udp (Flannel) between nodes; 2379–2380/tcp only for a 3-server HA cluster.

## Evidence and configuration checklist

1. K3s version, node list, and VM specifications.
2. Network ranges do not overlap the lab VLANs.
3. Audit log written on the server node and collected by Wazuh.
4. Firewall rules opened in OPNsense for the cluster.

Staging evidence: [EVIDENCE/kubernetes](../../EVIDENCE/kubernetes/).

**Security note:** do not commit the node token, kubeconfig files, or client certificates.
