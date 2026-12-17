# Suricata Evidence

Store evidence that demonstrates actual deployment, configuration, operation, and testing. This folder must not contain credentials, private keys, live tokens, or unreviewed traffic captures.

## Suggested structure

    evidence/
    ├── README.md
    ├── 01-installation/
    ├── 02-configuration/
    ├── 03-capture/
    ├── 04-rules/
    ├── 05-detection-tests/
    ├── 06-performance/
    └── 07-wazuh-integration/

Create each subfolder when its first evidence item is ready. Do not add empty placeholder screenshots.

## Naming convention

Use:

    YYYY-MM-DD_SUR-Txx_short-description.ext

Examples:

- `2026-12-17_SUR-T01_config-validation.txt`
- `2026-12-17_SUR-T03_capture-interface.png`
- `2026-12-17_SUR-T05_test-alert-redacted.json`

## Evidence record

For each test, record:

- Test ID and objective.
- Date/time and timezone.
- Suricata version and image digest.
- Host and capture interface.
- Monitored lab segment.
- Command or test scenario.
- Expected and actual result.
- Pass/fail and explanation.
- Related configuration/rules commit.

## Privacy and safety

Review screenshots and logs before committing. Redact public IPs, credentials, personal data, sensitive hostnames, payloads, and any information not required to demonstrate the result. Prefer small, representative, sanitised samples over entire log files or packet captures.
