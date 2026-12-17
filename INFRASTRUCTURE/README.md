# Enterprise Infrastructure

- [`VM-INVENTORY.md`](VM-INVENTORY.md): central inventory of project virtual machines, roles, resources, networks, and deployment status.

Build the fictional enterprise and its virtualised foundation.

- `proxmox/`: hypervisor, storage, bridges, and virtual networks.
- `opnsense/`: firewall, routing, NAT, and inter-segment policies.
- `active-directory-dns/`: Windows Server, domain, AD DS, and DNS.
- `windows-clients/`: Windows 11 workstations.
- `linux-servers/`: GNU/Linux servers and services.
- `network-sensor/`: dedicated Proxmox VM, management/capture interfaces, and packet-mirroring design for the network-monitoring tools.
- `haproxy/`: load balancer and reverse proxy.
- `ansible/`: infrastructure configuration automation.

VLAN, subnet, and DMZ details are documented in `../ARCHITECTURE/network/`. The tools running on the network sensor are documented separately under `../SERVICES/`.
