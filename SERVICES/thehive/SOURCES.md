# TheHive Information Sources

Reference document for designing, deploying, configuring, integrating, and validating TheHive within PROJECT SENTINEL.

**Usage guideline:** prioritise the official StrangeBee documentation and use the documentation matching the deployed TheHive major version. TheHive and Cortex have separate source files in this repository. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [TheHive Technical Documentation](https://docs.strangebee.com/) | Main reference for installation, administration, and analyst workflows. |
| Getting started | [TheHive documentation](https://docs.strangebee.com/thehive/) | Understand the platform and its main concepts. |
| Alerts and triage | [Alerts](https://docs.strangebee.com/thehive/user-guides/analyst-corner/alerts/about-alerts/) | Manage and triage security alerts. |
| Cases and investigations | [Cases](https://docs.strangebee.com/thehive/user-guides/analyst-corner/cases/about-cases/) | Organise investigations, observables, tasks, and evidence. |

## 2. Installation and Administration

| Topic | Source | Use in the project |
|---|---|---|
| Installation | [Install TheHive](https://docs.strangebee.com/thehive/installation/installation-methods/) | Review supported deployment and installation procedures. |
| Configuration | [TheHive configuration](https://docs.strangebee.com/thehive/configuration/update-service-configuration/) | Configure the service and its dependencies. |
| Administration | [Administrator documentation](https://docs.strangebee.com/thehive/administration/perform-initial-setup-as-admin/) | Manage users, organisations, permissions, and platform settings. |
| Maintenance | [TheHive documentation](https://docs.strangebee.com/thehive/) | Review backup, upgrade, and operational guidance for the selected release. |

## 3. Incident Management

| Topic | Source | Use in the project |
|---|---|---|
| Alert management | [Alert management](https://docs.strangebee.com/thehive/user-guides/analyst-corner/alerts/about-alerts/) | Triage alerts received from detection systems. |
| Case management | [Case management](https://docs.strangebee.com/thehive/user-guides/analyst-corner/cases/about-cases/) | Track incident investigation and response. |
| Observables | [Observables](https://docs.strangebee.com/thehive/user-guides/analyst-corner/cases/observables/about-observables/) | Record IP addresses, domains, hashes, and other indicators. |
| Tasks and reports | [Case management](https://docs.strangebee.com/thehive/user-guides/analyst-corner/cases/about-cases/) | Document analysis tasks and final incident reports. |

## 4. API and Integrations

| Topic | Source | Use in the project |
|---|---|---|
| API documentation | [TheHive API documentation](https://docs.strangebee.com/thehive/api-docs/) | Integrate TheHive with Wazuh, Shuffle, and the custom dashboard. |
| API authentication | [TheHive API documentation](https://docs.strangebee.com/thehive/api-docs/) | Configure secure API access for integrations. |
| Cortex integration | [Cortex documentation](https://docs.strangebee.com/cortex/) | Connect observable analysis and response capabilities. |
| External integrations | [TheHive documentation](https://docs.strangebee.com/thehive/) | Review supported integration mechanisms. |

## 5. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| Alert creation | [Alerts](https://docs.strangebee.com/thehive/user-guides/analyst-corner/alerts/about-alerts/) | Submit a controlled test alert and verify that it appears in TheHive. |
| Alert triage | [Alert management](https://docs.strangebee.com/thehive/user-guides/analyst-corner/alerts/about-alerts/) | Review, classify, and update the test alert. |
| Case creation | [Cases](https://docs.strangebee.com/thehive/user-guides/analyst-corner/cases/about-cases/) | Convert a test alert into a case and document investigation tasks. |
| API integration | [API documentation](https://docs.strangebee.com/thehive/api-docs/) | Create or retrieve a test object through an authenticated API request. |

## 6. Official Repositories and Community

- [StrangeBee on GitHub](https://github.com/StrangeBee): official organisation and repositories.
- [TheHive documentation](https://docs.strangebee.com/thehive/): official product documentation.
- [StrangeBee support](https://support.strangebee.com/): support resources, subject to the applicable access conditions.

## 7. Applying These Sources to the TFG

1. Confirm the TheHive version and its supported deployment requirements.
2. Define the role of TheHive as the incident and investigation management component, not as the primary detection engine.
3. Define which alerts should be forwarded from Wazuh or other detection sources.
4. Establish a consistent mapping between alert fields and TheHive observables.
5. Configure dedicated API credentials with the minimum permissions required.
6. Validate alert creation, triage, case creation, and evidence recording with controlled test data.
7. Document which steps are automated and which require analyst intervention.

## 8. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | StrangeBee TheHive technical, installation, analyst, and API documentation | References selected for the planned incident-management deployment. |

---

Record the actual TheHive release, deployment method, dependencies, API configuration, integration mappings, and test evidence in the relevant installation and evidence documents.
