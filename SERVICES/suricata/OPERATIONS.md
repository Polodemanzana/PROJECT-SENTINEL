# Suricata — Operations and Maintenance

This document will be completed with exact commands after the service is deployed and the final container image/runtime is selected. Commands must match the actual deployment.

## 1. Routine checks

| Area | What to check | Why |
|---|---|---|
| Service state | Container/process is running and healthy | Detect stopped or repeatedly restarting service. |
| Capture | Interface counters and packet drops | Confirm visibility and identify overload. |
| Detection | Alerts and rule-load errors | Detect ruleset/configuration problems. |
| EVE output | File growth, JSON validity, permissions | Ensure events are available to downstream collection. |
| Resources | CPU, RAM, disk and I/O | Prevent sensor overload and log exhaustion. |
| Updates | Suricata version and ruleset freshness | Keep detection content controlled and reproducible. |
| Time | Host clock and event timestamps | Support correlation with Wazuh and Zeek. |

## 2. Service lifecycle

For a container deployment, use Docker Compose from the actual deployment directory. The exact service name and project directory will be recorded after the Compose file is created.

Do not paste guessed service names or paths into operational runbooks. Once deployed, record the verified commands for status, logs, restart, and configuration validation here.

## 3. Ruleset maintenance

- Record the current ruleset source and update date.
- Review changes before applying them.
- Validate configuration and rules before restarting/reloading.
- Keep a known-good previous version for rollback.
- Investigate sudden changes in alert volume.
- Do not automatically enable all new rule categories without review.

## 4. Log management

EVE JSON can grow quickly, especially when flow and protocol event types are enabled. Configure persistent storage and a tested rotation/retention policy.

Before enabling log rotation, confirm whether Suricata reopens log files on signal/restart and use the method documented for the installed version. Avoid deleting or truncating active logs without a tested procedure.

## 5. Backup

Back up:

- Sanitised Suricata configuration.
- Project-local rules.
- Ruleset source/version metadata.
- Deployment manifest and image digest.
- Operational notes and test evidence.

EVE logs may be retained according to the project's evidence policy, but should not be committed wholesale to GitHub. They can contain internal addresses and potentially sensitive metadata.

## 6. Troubleshooting sequence

1. Check container/process state and recent logs.
2. Validate the active configuration.
3. Confirm capture interface name and link state.
4. Confirm mirrored packets reach the host NIC.
5. Check packet drops and resource pressure.
6. Validate rule loading and ruleset compatibility.
7. Confirm EVE path, permissions, and JSON validity.
8. Only then investigate Wazuh collection/parsing.

This order separates packet-delivery problems from Suricata configuration and SIEM integration problems.

## 7. Change management

For every update, record date, old/new version, image digest, configuration/rules changed, validation output, impact, and rollback point. Never store credentials or sensitive traffic captures in the repository.
