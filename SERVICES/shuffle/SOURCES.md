# Shuffle Information Sources

Reference document for designing, deploying, configuring, integrating, and validating Shuffle within PROJECT SENTINEL.

**Usage guideline:** prioritise the official Shuffle documentation and verify whether a feature is available in the selected self-hosted/community or hosted edition. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Shuffle Documentation](https://shuffler.io/docs) | Main reference for workflows, apps, and platform operation. |
| Getting started | [Getting Started](https://shuffler.io/docs/getting_started) | Understand the workflow builder and basic concepts. |
| Workflows | [Workflow documentation](https://shuffle.security/docs/workflows) | Understand triggers, nodes, connections, inputs, and outputs. |
| Open-source project | [Shuffle on GitHub](https://github.com/Shuffle/Shuffle) | Review source code and self-hosted deployment information. |

## 2. Installation and Configuration

| Topic | Source | Use in the project |
|---|---|---|
| Deployment | [Shuffle on GitHub](https://github.com/Shuffle/Shuffle) | Review the official self-hosted deployment approach. |
| Documentation repository | [Shuffle documentation on GitHub](https://github.com/Shuffle/shuffle-docs) | Review detailed guides and examples. |
| Applications | [Shuffle apps](https://shuffler.io/docs) | Understand how integrations are enabled and configured. |
| Authentication | [Workflow documentation](https://shuffle.security/docs/workflows) | Configure credentials for connected applications. |

## 3. Workflow Design and Automation

| Topic | Source | Use in the project |
|---|---|---|
| Workflow principles | [Workflow documentation](https://shuffle.security/docs/workflows) | Design trigger → action → output workflows. |
| Webhooks | [Workflow documentation](https://shuffle.security/docs/workflows) | Receive alerts from Wazuh and other systems. |
| HTTP and REST APIs | [Workflow documentation](https://shuffle.security/docs/workflows) | Integrate services without a dedicated application. |
| App authentication | [Workflow documentation](https://shuffle.security/docs/workflows) | Store and use credentials for integrations. |
| Workflow exercises | [Shuffle documentation repository](https://github.com/Shuffle/shuffle-docs) | Practise variables, loops, filtering, and workflow execution. |

## 4. Integration with PROJECT SENTINEL

| Topic | Source | Use in the project |
|---|---|---|
| Wazuh integration | [Wazuh external API integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Forward selected Wazuh alerts to a Shuffle webhook. |
| TheHive and Cortex | [Shuffle documentation](https://shuffler.io/docs) | Build incident-management and analysis workflows using configured apps or HTTP requests. |
| MISP | [MISP Automation](https://www.circl.lu/doc/misp/automation/) | Query threat intelligence through API calls. |
| Firewall response | [OPNsense API documentation](https://docs.opnsense.org/development/api.html) | Explore controlled firewall actions through an authenticated API, subject to the installed OPNsense version and available endpoints. |

## 5. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| Webhook reception | [Workflow documentation](https://shuffle.security/docs/workflows) | Send a harmless JSON test payload to a dedicated webhook. |
| Wazuh alert workflow | [Wazuh external API integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Forward a test alert and verify workflow execution. |
| API action | [Workflow documentation](https://shuffle.security/docs/workflows) | Call a harmless read-only API endpoint and inspect the response. |
| Incident creation | [TheHive documentation](https://docs.strangebee.com/thehive/) | Create a test alert or case through the configured integration. |
| Response workflow | [OPNsense API documentation](https://docs.opnsense.org/development/api.html) | First test with a harmless or reversible action; require explicit safeguards before any IP blocking. |

## 6. Official Repositories and Community

- [Shuffle on GitHub](https://github.com/Shuffle/Shuffle): platform source code.
- [Shuffle documentation on GitHub](https://github.com/Shuffle/shuffle-docs): documentation source.
- [Shuffle official documentation](https://shuffler.io/docs): current product guides.

## 7. Applying These Sources to the TFG

1. Define the events that should trigger automation and the conditions required.
2. Start with a workflow that receives and logs a test webhook.
3. Add one integration at a time and validate its input and output.
4. Use dedicated credentials and minimum permissions for every connected service.
5. Add deduplication, error handling, logging, and approval conditions where appropriate.
6. Never perform automatic firewall blocking until the workflow has been tested with harmless data and includes safeguards against blocking management access.
7. Record workflow exports, execution results, and errors without committing credentials or webhook secrets.

## 8. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | Shuffle workflow, getting-started, self-hosting, and Wazuh integration documentation | References selected for the planned SOAR deployment. |

---

Record the actual deployment edition and version, enabled apps, webhook configuration (without secrets), workflow logic, permissions, and test evidence in the relevant installation and evidence documents.
