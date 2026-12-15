# PROJECT SENTINEL — Custom Wazuh Rules

The custom detection rules are divided by platform and detection area. Each XML file has one clear purpose and can be maintained independently.

## Repository structure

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

## Detection coverage

| Section | Rules |
|---|---:|
| Linux authentication and SSH | 5 |
| Linux user and group management | 5 |
| Linux correlation | 7 |
| Linux privilege escalation and sudo | 5 |
| Linux persistence | 10 |
| Linux file integrity and critical configuration | 10 |
| Linux system and service security | 9 |
| Windows Active Directory | 7 |
| Windows authentication | 5 |
| Windows correlation | 5 |
| Windows privilege escalation and services | 5 |
| Windows persistence | 5 |
| Windows Defender and security controls | 5 |
| Windows file and system integrity | 4 |
| Windows PowerShell | 12 |
| Windows suspicious command execution | 19 |
| **Total** | **118** |

The rule IDs and rule contents were preserved from the supplied XML. All files use the `custom_sentinel` group and category-specific groups.

### Severity policy — Linux privilege escalation

- Rule `100301` is set to **level 12**. It detects a shell or shell interpreter launched through `sudo` as root and is treated as a high-priority security event.
- Rule `100305` remains at **level 12** and detects a root shell launched after repeated failed sudo attempts.
- The Wazuh Gmail integration threshold configured on the lab manager is **level 8 or higher**; therefore, both rules meet the notification threshold. Runtime configuration and credentials are managed on the SIEM host and are not stored in this repository.

## Numeric prefixes and rule dependencies

The numeric prefixes preserve the order of the sections in the original file. This order matters because some rules may refer to parent rules in other files. Keep the prefixes when maintaining the ruleset.

The folders in GitHub are for source-code organisation. Wazuh should not be assumed to load nested directories recursively. For deployment, copy the 16 XML files into `/var/ossec/etc/rules/` as a flat set, preserving their numeric filenames. Confirm the effective loading order on the installed Wazuh 4.14.10 manager before relying on cross-file parent references.

Example deployment from a checkout of the repository:

```bash
sudo install -d -o wazuh -g wazuh /var/ossec/etc/rules
sudo find SERVICES/wazuh/rules -type f -name '*.xml' -exec cp -n {} /var/ossec/etc/rules/ \;
sudo chown wazuh:wazuh /var/ossec/etc/rules/*.xml
sudo chmod 660 /var/ossec/etc/rules/*.xml
sudo /var/ossec/bin/wazuh-analysisd -t
```

Review the output of the analysis-engine test. Then run representative Linux and Windows events through `wazuh-logtest`. Do not restart the Manager if validation reports errors or unresolved warnings.

## Validation status

- Split into 16 XML files by category.
- Total rule elements: 118.
- Duplicate IDs within the supplied source: none reported by the original structural validation; verify again after every edit.
- XML parsing: the source XML was split while preserving the original rule blocks.
- Live `wazuh-analysisd -t`: pending.
- Per-event matching with `wazuh-logtest`: pending.
- Correlation/time-window behaviour: pending.
- End-to-end alert generation and Gmail integration: pending.

## Maintenance

1. Edit the file corresponding to the relevant platform and detection category.
2. Keep existing rule IDs unless a deliberate ID migration is documented.
3. Before adding a rule, check for duplicate IDs across all XML files.
4. Review every `if_sid` and `if_matched_sid` dependency when moving or renaming rules.
5. Keep the numeric prefixes and verify the loading order on the live Manager.
6. Validate XML, rule loading, and representative events after every modification.
7. Never commit live credentials, environment files, or sensitive production logs.

## Related documentation

- [Wazuh service overview](../README.md)
- [Wazuh information sources and webgraphy](../SOURCES.md)
- [Python and Gmail SMTP references](../../python/SOURCES.md)
