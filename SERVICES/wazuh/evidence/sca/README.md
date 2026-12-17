# SCA evidence — Windows Server 2022

## Purpose

This evidence records a Wazuh Security Configuration Assessment (SCA) evaluation against the **CIS Microsoft Windows Server 2022 Benchmark v2.0.0** policy. The purpose is to demonstrate that Wazuh evaluates endpoint security configuration and reports compliant and non-compliant checks. Findings are retained as audit evidence; this exercise does not include remediation.

## Captured results

| Metric | Result |
|---|---:|
| Passed | 99 |
| Failed | 260 |
| Not applicable | 0 |
| Total checks | 359 |
| Compliance score shown by Wazuh | 27% |
| Scan completion shown in dashboard | 25 November 2026, 04:12:29 |

## Example finding

Check **27003** reports that the minimum password length setting does not meet the benchmark recommendation of 14 or more characters. The expanded check details explain the security rationale and show the recommended Group Policy path. This is an observed failed control, not evidence of an exploited vulnerability.

## Scope and interpretation

- This screenshot documents the Windows Server 2022 CIS policy only.
- The separate Manager log excerpt confirms that the Ubuntu 24.04 CIS policy (cis_ubuntu24-04.yml) also completed successfully on 17 December 2026, with a reported duration of 28 seconds.
- The Ubuntu log excerpt does not provide Ubuntu pass/fail counters; those should be captured separately from the SCA dashboard if required.
- The Windows dashboard scan timestamp is 25 November 2026. It is the timestamp visible in the captured evidence, not a claim that this is the latest Windows assessment.
- Failed checks are intentionally left unchanged for this demonstration. SCA is being used to evidence assessment capability, not to certify that the endpoint meets every CIS recommendation.

## Evidence files

- [SCA policy overview](sca-windows-server-2022-overview.webp)
- [Expanded check details](sca-windows-server-2022-check-details.webp)

## Reproduction

1. Open Wazuh Dashboard → Endpoint security → Configuration Assessment.
2. Select the Windows Server 2022 agent and the CIS Microsoft Windows Server 2022 Benchmark v2.0.0 policy.
3. Review the summary counters and score.
4. Expand check 27003 to inspect the requirement, rationale, remediation guidance, and result.
