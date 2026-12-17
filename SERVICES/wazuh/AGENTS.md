# Wazuh Agent Inventory and Deployment Plan

This document distinguishes agents already deployed from endpoints that are planned. Planned entries are not represented as installed or tested.

## Current known deployment

| Endpoint | Agent name / ID | Status | Notes |
|---|---|---|---|
| Ubuntu Server hosting Wazuh All-in-One | `siem` / `000` | Local agent | Monitors the SOC server itself. |
| Windows Server 2022 domain controller (AD/DNS) | `dc01` / `001` | Registered; previously confirmed Active | Windows events and vulnerability findings observed. |

Recheck live status with the Wazuh CLI/API before treating this as a current operational snapshot.

## Planned endpoint inventory

| Endpoint / workload | Agent naming | Status | Expected data |
|---|---|---|---|
| Additional Windows Server role | Actual hostname | Planned | Windows Security/System events, inventory and SCA. |
| Each Windows 11 client | Actual hostname per client | Planned | Authentication, endpoint events, inventory and later Sysmon telemetry. |
| Linux web/application server | Actual hostname | Planned | Authentication/system logs, FIM, SCA, package inventory and vulnerabilities. |
| Linux database/infrastructure server | Actual hostname | Planned | OS/service logs, inventory, FIM and configuration assessment. |
| DNS service container | Container hostname | Planned | DNS logs, OS inventory and selected configuration changes. |
| DHCP service container | Container hostname | Planned | DHCP logs, OS inventory and selected configuration changes. |
| VPN service container | Container hostname | Planned | VPN authentication/service logs and host inventory. |
| Every other persistent service container selected for monitoring | Unique container hostname | Planned | Service-specific logs, inventory and carefully scoped FIM. |

Fill in actual container names, addresses, OS versions, and agent IDs once the service deployment is finalised.

## One agent per persistent container: design

The target is one Wazuh agent inside each persistent service container where the operating system and runtime support it. This gives the SOC separate endpoint identity and service-level telemetry.

Before installation, verify:
- Supported Linux distribution and required libraries/process environment.
- Persistent configuration and stable hostname/identity.
- Network reachability to the Wazuh Manager and required ports.
- Acceptable CPU, memory, and storage overhead.
- Service-specific log paths and carefully scoped FIM; exclude pseudo-filesystems, ephemeral data, and high-churn paths.

For minimal, immutable, short-lived, or unsupported containers, do not force an agent installation. Use host-level container/runtime monitoring and centralised log collection instead. Avoid duplicate agents across host/container boundaries.

## Deployment checklist

- [ ] Finalise VM/container inventory (name, role, OS, IP, network/VLAN).
- [ ] Confirm agent package compatibility for each endpoint/container.
- [ ] Install and enrol one uniquely named agent per supported endpoint.
- [ ] Verify each agent appears as Active.
- [ ] Verify last keepalive and receipt of expected events.
- [ ] Verify Syscollector inventory for OS, packages, processes and network interfaces.
- [ ] Apply role-based centralised configuration and selective FIM.
- [ ] Test an agent disconnection and confirm the SOC detects loss of visibility.
- [ ] Add Windows Sysmon only after Windows nodes are deployed and named consistently.

## Availability monitoring acceptance test

1. Record the agent's normal Active state and last keepalive.
2. In a controlled lab test, stop the agent service on a test endpoint (never stop the Manager).
3. Wait for the Manager to classify the endpoint as disconnected according to configured keepalive/reconnection thresholds.
4. Confirm disconnected status/event and any configured notification.
5. Restart the agent and verify it returns to Active.
6. Record timestamps, agent ID, alert/status evidence, and recovery time.

A dashboard status change does not by itself prove that an email notification is generated. Validate the notification path separately.
