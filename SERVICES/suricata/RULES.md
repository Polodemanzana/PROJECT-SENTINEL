# Suricata — Detection Rules and Rule Management

## 1. Purpose

Suricata rules describe network activity that should generate an event or alert. Rule quality directly affects detection coverage, false positives, and event volume.

PROJECT SENTINEL will initially use a maintained public ruleset plus a small, documented set of local rules for controlled demonstrations.

## 2. Rule sources

| Source | Role | Notes |
|---|---|---|
| Emerging Threats Open rules | Initial community ruleset candidate | Review licensing, supported Suricata version, categories, and update process before enabling. |
| Suricata documentation | Rule syntax and engine behaviour | Primary reference for rule writing and validation. |
| PROJECT SENTINEL local rules | Project-specific lab detections | Stored separately from vendor-managed rules. |

Do not assume every upstream rule is appropriate for the lab. Start with a manageable set and document enabled categories.

## 3. Local rule policy

- Keep local rules in a separate file such as `local.rules`.
- Use a project-controlled SID range that does not collide with vendor rules; confirm the selected range against current Suricata guidance before adding rules.
- Include a clear message, SID, revision, and comment describing the purpose.
- Keep rules narrow and test them against representative traffic.
- Record false positives and tuning decisions.
- Never edit downloaded vendor rules directly.

## 4. Rule lifecycle

1. Record the source and date of the ruleset.
2. Review release notes and compatibility.
3. Download/update using the documented supported mechanism.
4. Validate the ruleset before reload/restart.
5. Run controlled tests for critical local rules.
6. Monitor alert volume and false positives.
7. Keep the previous known-good ruleset available for rollback.

## 5. Rule validation

Use the tools supported by the installed version. Typical checks include:

    sudo suricata -T -c /path/to/suricata.yaml

Then run controlled traffic tests and inspect the resulting EVE JSON. A successful configuration test does not guarantee that a rule matches the intended network traffic.

## 6. Rule documentation template

For every project-specific rule, document:

| Field | Description |
|---|---|
| Rule name | Short descriptive name |
| SID / revision | Unique signature ID and revision |
| Purpose | Behaviour to detect |
| Protocol/direction | Protocol and traffic direction |
| Match condition | Relevant header and payload/metadata conditions |
| Expected event | Expected alert/message |
| Test method | Authorised traffic used to validate |
| False positives | Known benign matches and tuning |
| Date/version | Date and Suricata version tested |

## 7. Operational caution

An alert is an indicator requiring analysis, not proof by itself that a host is compromised. Correlate with Zeek, Wazuh, endpoint telemetry, and the lab context before escalating an incident.

Do not enable inline IPS or automated blocking during the initial IDS phase.
