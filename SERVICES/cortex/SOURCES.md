# Cortex Information Sources

Reference document for designing, deploying, configuring, integrating, and validating Cortex within PROJECT SENTINEL.

**Usage guideline:** prioritise the official StrangeBee documentation and use the documentation matching the deployed Cortex version. Keep Cortex API credentials and secrets out of the repository. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Cortex Technical Documentation](https://docs.strangebee.com/cortex/) | Main reference for deployment, configuration, and operation. |
| Introduction | [Cortex documentation](https://docs.strangebee.com/cortex/) | Understand Cortex's observable analysis and response role. |
| Analyzers and responders | [Analyzers and Responders](https://docs.strangebee.com/cortex/installation-and-configuration/) | Review the execution model and available extensions. |

## 2. Installation and Configuration

| Topic | Source | Use in the project |
|---|---|---|
| Installation and configuration | [Cortex installation and configuration](https://docs.strangebee.com/cortex/installation-and-configuration/) | Deploy and configure Cortex and its dependencies. |
| Configuration reference | [Cortex documentation](https://docs.strangebee.com/cortex/) | Review service settings and operational requirements. |
| Analyzers | [Analyzers](https://docs.strangebee.com/cortex/installation-and-configuration/) | Configure analysis modules and their dependencies. |
| Responders | [Responders](https://docs.strangebee.com/cortex/installation-and-configuration/) | Review supported response actions and prerequisites. |

## 3. API and Integration

| Topic | Source | Use in the project |
|---|---|---|
| API reference | [Cortex API documentation](https://docs.strangebee.com/cortex/api/api-guide/) | Integrate Cortex with TheHive and automation workflows. |
| API authentication | [Cortex API documentation](https://docs.strangebee.com/cortex/api/api-guide/) | Configure secure API access and permissions. |
| TheHive integration | [TheHive documentation](https://docs.strangebee.com/thehive/) | Understand how Cortex analysis can support investigations in TheHive. |

## 4. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| Observable analysis | [Cortex documentation](https://docs.strangebee.com/cortex/) | Submit a harmless test observable to an available analyzer. |
| Analyzer execution | [Cortex installation and configuration](https://docs.strangebee.com/cortex/installation-and-configuration/) | Verify that an analyzer executes and returns a structured report. |
| API access | [Cortex API](https://docs.strangebee.com/cortex/api/api-guide/) | Perform an authenticated API request using a dedicated test account. |
| TheHive workflow | [TheHive documentation](https://docs.strangebee.com/thehive/) | Verify that an investigation can use Cortex analysis results where integration is configured. |

## 5. Official Repositories and Community

- [StrangeBee on GitHub](https://github.com/StrangeBee): official organisation and repositories.
- [Cortex documentation](https://docs.strangebee.com/cortex/): official technical documentation.
- [StrangeBee support](https://support.strangebee.com/): support resources, subject to applicable access conditions.

## 6. Applying These Sources to the TFG

1. Confirm the Cortex release and compatibility with the selected TheHive release.
2. Identify which analyzers are actually needed for the planned use cases.
3. Install only required analyzer dependencies and document them.
4. Store API keys outside the repository and restrict their permissions.
5. Treat external analysis services as data-sharing integrations; do not submit sensitive lab data without reviewing the service and its terms.
6. Test analyzers with non-sensitive sample observables.
7. Document the result format, execution time, errors, and limitations.

## 7. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | StrangeBee Cortex installation, configuration, and API documentation | References selected for the planned observable-analysis deployment. |

---

Record the actual Cortex release, enabled analyzers/responders, dependencies, API permissions, and test evidence in the relevant installation and evidence documents.
