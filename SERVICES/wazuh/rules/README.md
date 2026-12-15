# PROJECT SENTINEL Custom Wazuh Rules

This directory contains the project-maintained custom detection rules for the Wazuh 4.14 lab.

## Current ruleset

- `sentinel_rules.xml`: consolidated, single-file ruleset.
- Target version: Wazuh 4.14.x (generated for 4.14.10).
- Custom rule IDs: 100101–101509.
- Total custom rules: 118.
- Top-level group: `custom_sentinel`.
- Coverage: Linux authentication and SSH, users and groups, privilege escalation, persistence, file integrity, system security, Windows authentication, Active Directory, privilege escalation, PowerShell, persistence, Defender, integrity, execution, and cross-event correlation.

The XML file is the version supplied for this repository at the time of writing. It was parsed successfully as XML and contains 118 rule elements with 118 unique IDs. This structural check does **not** prove that every rule matches the intended events on the live Wazuh Manager.

## Important: install this file on its own

The supplied file is explicitly a consolidated ruleset generated from per-category rule files. Install only:

```text
sentinel_rules.xml
```

Do not install this consolidated file together with the individual category XML files from which it was generated. Doing so would load duplicate rule IDs.

The repository currently tracks the consolidated file; the individual source-category files, JSON test-case collections, and Python validation utilities were not included in the uploaded artifact.

## Installation on the Wazuh Manager

1. Back up the current custom rules directory.
2. Copy `sentinel_rules.xml` to `/var/ossec/etc/rules/`.
3. Ensure ownership and permissions are appropriate for the Wazuh installation.
4. Run the Wazuh analysis-engine configuration test.
5. Inspect the complete output for warnings and errors.
6. Run representative events through `wazuh-logtest` and confirm the expected custom rule IDs.
7. Only after successful validation, restart the Wazuh Manager and check its service status and logs.

Example commands (review the backup destination and existing configuration before running):

```bash
sudo cp -a /var/ossec/etc/rules /var/ossec/etc/rules.backup.$(date +%F-%H%M%S)
sudo install -o wazuh -g wazuh -m 660 sentinel_rules.xml /var/ossec/etc/rules/sentinel_rules.xml
sudo /var/ossec/bin/wazuh-analysisd -t
sudo /var/ossec/bin/wazuh-logtest
```

If the configuration test reports errors or unexpected warnings, do not restart the Manager until they have been investigated. Use `wazuh-logtest` with representative Linux and Windows events before enabling the rules in the operational lab.

## Validation status

| Check | Status |
|---|---|
| XML parsing | Passed on the uploaded file |
| Number of rule elements | 118 |
| Duplicate custom rule IDs within this file | None found |
| Wazuh 4.14.10 analysis-engine validation | Pending on the live Manager |
| Individual event matching with `wazuh-logtest` | Pending |
| Correlation/time-window behaviour | Pending |
| End-to-end alert generation and email notification | Pending |

## Rule ID and maintenance policy

- Keep custom rule IDs in the project's allocated custom range and check for collisions before adding rules.
- Preserve the `custom_sentinel` group and meaningful category groups.
- Prefer extending or overriding behaviour through custom files rather than editing Wazuh vendor rules.
- Document parent rule IDs, required decoders, expected event fields, severity, MITRE ATT&CK mapping, and test evidence for each new rule.
- After every modification, validate XML syntax, ID uniqueness, Wazuh analysis-engine loading, and representative event matching.
- Keep secrets, live credentials, and production event data out of this directory.

## References

See [Wazuh Information Sources](../SOURCES.md) for official documentation covering custom rules, XML syntax, decoders, `wazuh-logtest`, and the Wazuh Integrator.
