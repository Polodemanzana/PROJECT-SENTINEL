# Suricata — Testing and Validation Plan

Tests must be repeatable, performed only against authorised PROJECT SENTINEL lab systems, and supported by evidence.

## 1. Test stages

| ID | Test | Expected result | Status |
|---|---|---|---|
| SUR-T01 | Configuration syntax test | Suricata validates the active configuration | Not started |
| SUR-T02 | Ruleset load | No fatal rule/configuration errors | Not started |
| SUR-T03 | Capture interface visibility | Expected mirrored packets are visible | Not started |
| SUR-T04 | EVE output | Valid JSON events are written to persistent storage | Not started |
| SUR-T05 | Controlled signature test | Expected signature alert appears in EVE JSON | Not started |
| SUR-T06 | Protocol metadata | Enabled DNS/HTTP/TLS events appear where applicable | Not started |
| SUR-T07 | Restart persistence | Service restarts and resumes capture with persistent config/logs | Not started |
| SUR-T08 | Resource and packet drops | CPU/RAM and capture statistics are recorded | Not started |
| SUR-T09 | Wazuh collection | Selected events arrive and can be searched in Wazuh | Deferred |
| SUR-T10 | False-positive review | Benign lab traffic does not create unacceptable alert noise | Not started |

## 2. Baseline checks

After installation, record:

- Suricata version.
- Host kernel and container runtime version.
- Active configuration path.
- Capture interface name and counters.
- Ruleset source, version/date, and enabled categories.
- EVE output path and file permissions.

Common commands (adapt paths and execution context to the final installation):

    suricata --build-info
    suricata --list-runmodes
    sudo suricata -T -c /path/to/suricata.yaml

For container deployment, run the equivalent commands inside the selected container and record the exact invocation.

## 3. Capture validation

First validate the mirror path independently of Suricata. On the host, use a short packet capture on the actual capture interface and confirm the expected lab source/destination addresses and VLAN tags. Do not capture unrelated networks.

A capture interface that is up but receives no mirrored frames is not a successful test.

## 4. EVE JSON validation

Confirm the file exists, grows during test traffic, and contains valid JSON lines. Example validation:

    jq -c . /path/to/eve.json | head

Inspect event type, timestamp, source/destination, protocol, and alert signature fields where applicable. Redact sensitive addresses or payload data before committing evidence.

## 5. Controlled detection test

Use an official Suricata test signature or a project-local test rule designed for a harmless, known lab request. Generate traffic only between authorised lab machines. Verify:

1. The test packet reaches the capture interface.
2. Suricata observes the flow.
3. The expected signature matches.
4. An alert event is written to EVE JSON.
5. The alert fields are understood and recorded.

Document the exact test signature and expected event once the Suricata version and ruleset have been selected.

## 6. Performance test

During a representative lab workload, record:

- CPU and RAM consumption.
- Capture packet counters and drops.
- EVE JSON growth over a defined period.
- Disk utilisation.
- Alert rate and false-positive observations.

Do not claim production throughput from a small virtual lab test.

## 7. Evidence record

For each test, record date/time, tester, Suricata version, test ID, source/destination lab nodes, command or traffic scenario, expected result, actual result, pass/fail, and evidence filename.

See [evidence/README.md](evidence/README.md) for naming and handling rules.
