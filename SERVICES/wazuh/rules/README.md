# PROJECT SENTINEL — Custom Wazuh Rules

This directory stores the custom detection rules developed for PROJECT SENTINEL. Rules are separated by operating system and detection area so that each file has a clear responsibility and can be maintained independently.

## Directory structure

```text
rules/
├── README.md
├── linux/
│   ├── 01_linux_authentication.xml
│   ├── 02_linux_users_groups.xml
│   ├── 04_linux_privilege_escalation.xml
│   ├── 05_linux_persistence.xml
│   ├── 06_linux_integrity.xml
│   └── 07_linux_system_security.xml
├── correlation/
│   ├── 03_linux_correlation.xml
│   └── 10_windows_correlation.xml
└── windows/
    ├── 08_windows_active_directory.xml
    ├── 09_windows_authentication.xml
    ├── 11_windows_privilege_escalation.xml
    ├── 12_windows_persistence.xml
    ├── 13_windows_defender.xml
    ├── 14_windows_integrity.xml
    ├── 15_windows_powershell.xml
    └── 16_windows_execution.xml
```

## Coverage and rule counts

| Area | File | Rules |
|---|---|---:|
| Linux authentication and SSH | `linux_authentication.xml` | 5 |
| Linux user and group management | `linux_users_groups.xml` | 5 |
| Linux correlation rules | `linux_correlation.xml` | 7 |
| Linux privilege escalation and sudo | `linux_privilege_escalation.xml` | 5 |
| Linux persistence | `linux_persistence.xml` | 10 |
| Linux file integrity and critical configuration | `linux_integrity.xml` | 10 |
| Linux system and service security | `linux_system_security.xml` | 9 |
| Windows Active Directory | `windows_active_directory.xml` | 7 |
| Windows authentication | `windows_authentication.xml` | 5 |
| Windows correlation rules | `windows_correlation.xml` | 5 |
| Windows privilege escalation and services | `windows_privilege_escalation.xml` | 5 |
| Windows persistence | `windows_persistence.xml` | 5 |
| Windows Defender and security controls | `windows_defender.xml` | 5 |
| Windows file and system integrity | `windows_integrity.xml` | 4 |
| Windows PowerShell | `windows_powershell.xml` | 12 |
| Windows suspicious command execution | `windows_execution.xml` | 19 |
| **Total** | **16 XML files** | **118** |

Rule IDs are retained from the supplied source. The project rules use the `custom_sentinel` group and category-specific groups.

## File and load order

The numeric prefixes preserve the order of the sections in the supplied XML. This is intentional: some rules can depend on parent rules defined in another file. Keep this ordering when deploying the files.

The GitHub folders (`linux/`, `windows/`, and `correlation/`) are for source-code organisation. Do not assume that Wazuh recursively loads these subdirectories. For the lab deployment, copy the 16 XML files into the Wazuh custom rules directory as a flat set, preserving their numeric prefixes:

```bash
sudo install -d -o wazuh -g wazuh /var/ossec/etc/rules
sudo install -o wazuh -g wazuh -m 660 SERVICES/wazuh/rules/linux/*.xml /var/ossec/etc/rules/
sudo install -o wazuh -g wazuh -m 660 SERVICES/wazuh/rules/windows/*.xml /var/ossec/etc/rules/
sudo install -o wazuh -g wazuh -m 660 SERVICES/wazuh/rules/correlation/*.xml /var/ossec/etc/rules/
```

Run the configuration test and inspect all output before restarting the manager:

```bash
sudo /var/ossec/bin/wazuh-analysisd -t
sudo /var/ossec/bin/wazuh-logtest
```

Check the exact loading behaviour and rule ordering on the installed Wazuh 4.14.10 system before production use. If Wazuh loads files in a different order than expected, adjust the deployment filenames/order based on the observed behaviour and test again.

## Validation status

- Source XML split into 16 category files.
- Total rule elements: 118.
- Rule IDs: preserved from the supplied file; no duplicate IDs were found across the source file during the split.
- Live `wazuh-analysisd -t`: pending.
- Per-event matching with `wazuh-logtest`: pending.
- Correlation/time-window behaviour: pending.
- End-to-end alert and Gmail integration: pending.

## Maintenance

1. Edit the file corresponding to the relevant detection category.
2. Keep the existing IDs unless a deliberate ID migration is documented.
3. Before adding a rule, check for duplicate IDs across all files and check any `if_sid` or `if_matched_sid` dependencies.
4. Keep rules in the intended order and document cross-file dependencies.
5. Validate XML syntax, ID uniqueness, analysis-engine loading, and representative events after every change.
6. Never commit live credentials, environment files, or sensitive production logs.

## Related documentation

- [Wazuh service overview](../README.md)
- [Wazuh information sources and webgraphy](../SOURCES.md)
- Python Gmail SMTP implementation references: [Python sources](../../python/SOURCES.md)
