# Tests, Scenarios, and Metrics

All tests must be carried out inside the isolated and authorised lab.

## Planned scenarios
- Port scanning with Nmap.
- Controlled brute-force attempts against SSH and RDP.
- Execution of suspicious PowerShell commands.
- Unauthorised file modifications.
- Interactions with Cowrie.
- Deployment of vulnerable images in Kubernetes.
- Execution of privileged containers.
- Attempts to communicate between unauthorised networks.

## Test template
1. Identifier and objective.
2. Environment and machines involved.
3. Reproducible procedure.
4. Expected result.
5. Alerts and tools that detected the activity.
6. Investigation and response performed.
7. Actual result and evidence.
8. Conclusion and possible improvements.

## Metrics
- MTTD: Mean Time to Detect.
- MTTR: Mean Time to Respond/Recover.
- Percentage of attacks detected.
- Number of false positives.
- Service recovery time.
