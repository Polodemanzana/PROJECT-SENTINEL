# Python Integration Information Sources

Reference document for developing, maintaining, integrating, and validating Python scripts and API-based components within PROJECT SENTINEL.

**Usage guideline:** prioritise official Python and framework documentation. Record the Python interpreter and library versions used by each script or service. Initial consultation date: 15 December 2026.

## 1. Python Language and Runtime

| Topic | Source | Use in the project |
|---|---|---|
| Official documentation | [Python Documentation](https://docs.python.org/3/) | Main language and standard-library reference. |
| Tutorial | [Python Tutorial](https://docs.python.org/3/tutorial/) | Language fundamentals and examples. |
| Virtual environments | [venv](https://docs.python.org/3/library/venv.html) | Isolate dependencies for project scripts. |
| Package management | [Python Packaging User Guide](https://packaging.python.org/) | Manage dependencies and reproducible environments. |
| Logging | [Logging HOWTO](https://docs.python.org/3/howto/logging.html) | Implement consistent logs for scripts and integrations. |

## 2. Data Handling and API Communication

| Topic | Source | Use in the project |
|---|---|---|
| JSON | [json module](https://docs.python.org/3/library/json.html) | Parse and generate JSON events exchanged between services. |
| HTTP clients | [Requests documentation](https://requests.readthedocs.io/en/latest/) | Perform HTTP requests to service APIs where Requests is selected. |
| HTTP standard library | [urllib](https://docs.python.org/3/library/urllib.html) | Alternative standard-library URL and HTTP utilities. |
| Environment variables | [os module](https://docs.python.org/3/library/os.html) | Read configuration and secrets from the environment rather than hardcoding them. |
| Argument parsing | [argparse](https://docs.python.org/3/library/argparse.html) | Build maintainable command-line utilities. |

## 3. Backend and Dashboard API

| Topic | Source | Use in the project |
|---|---|---|
| FastAPI | [FastAPI Documentation](https://fastapi.tiangolo.com/) | Build the Python backend for the custom dashboard, if FastAPI is used. |
| API tutorial | [FastAPI Tutorial](https://fastapi.tiangolo.com/tutorial/) | Define endpoints, request models, and responses. |
| Pydantic | [Pydantic Documentation](https://docs.pydantic.dev/latest/) | Validate structured input and output data. |
| OpenAPI | [OpenAPI Specification](https://spec.openapis.org/oas/latest.html) | Describe and document REST API interfaces. |

## 4. Security and Development Practices

| Topic | Source | Use in the project |
|---|---|---|
| Python security guidance | [Python documentation](https://docs.python.org/3/) | Review safe use of standard-library features. |
| Dependency vulnerabilities | [pip audit](https://pip.pypa.io/en/stable/cli/pip_audit/) | Check installed Python dependencies for known vulnerabilities. |
| Secrets management | [OWASP Secrets Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html) | Avoid committing API keys, passwords, and tokens. |
| Logging guidance | [OWASP Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html) | Avoid logging secrets and sensitive data. |

## 5. Integration with PROJECT SENTINEL

| Topic | Source | Use in the project |
|---|---|---|
| Wazuh API | [Wazuh API documentation](https://documentation.wazuh.com/current/user-manual/api/index.html) | Retrieve agent, alert, and monitoring information. |
| TheHive API | [TheHive API documentation](https://docs.strangebee.com/thehive/api-docs/) | Create or retrieve incident-management objects. |
| Cortex API | [Cortex API documentation](https://docs.strangebee.com/cortex/api/) | Request observable analysis where configured. |
| MISP API | [MISP Automation](https://www.circl.lu/doc/misp/automation/) | Query threat-intelligence information. |
| OPNsense API | [OPNsense API](https://docs.opnsense.org/development/api.html) | Integrate permitted firewall operations through authenticated endpoints. |

## 6. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| JSON parsing | [json module](https://docs.python.org/3/library/json.html) | Parse a representative alert and validate required fields. |
| API connectivity | [Requests documentation](https://requests.readthedocs.io/en/latest/) | Query a read-only endpoint and handle success, timeout, and error responses. |
| Backend endpoint | [FastAPI Tutorial](https://fastapi.tiangolo.com/tutorial/) | Create and test a simple health or status endpoint. |
| Logging | [Logging HOWTO](https://docs.python.org/3/howto/logging.html) | Verify that execution results and errors are recorded without secrets. |
| Dependency audit | [pip audit](https://pip.pypa.io/en/stable/cli/pip_audit/) | Review dependencies for known vulnerabilities. |

## 7. Official Repositories and Community

- [Python on GitHub](https://github.com/python): language and ecosystem repositories.
- [Requests on GitHub](https://github.com/psf/requests): HTTP client library.
- [FastAPI on GitHub](https://github.com/fastapi/fastapi): API framework.
- [Pydantic on GitHub](https://github.com/pydantic/pydantic): data validation library.

## 8. Applying These Sources to the TFG

1. Keep each script focused on a clearly defined integration or automation task.
2. Use a virtual environment and record dependency versions.
3. Store credentials in environment variables or an appropriate secrets mechanism.
4. Validate API responses and handle timeouts, authentication failures, and unavailable services.
5. Use structured logging while avoiding passwords, tokens, and unnecessary personal data.
6. Document the input, output, required permissions, and failure behaviour of each integration.
7. Test scripts with synthetic data before connecting them to live services.

## 9. Consultation and Version Log

| Date | Component/topic | Python/library version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending implementation | Python, venv, JSON, Requests, FastAPI, and API documentation | References selected for the planned integration scripts and dashboard backend. |

---

Record the interpreter version, dependency lock or requirements file, API endpoints used, permissions, and test evidence in the relevant implementation and evidence documents.
