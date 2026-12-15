# MISP Information Sources

Reference document for designing, deploying, configuring, integrating, and validating MISP within PROJECT SENTINEL.

**Usage guideline:** prioritise official MISP Project documentation and repositories. Review the version-specific documentation and the licensing, trust, and sharing conditions of every feed before enabling it. Initial consultation date: 15 December 2026.

## 1. Main Documentation and Architecture

| Topic | Source | Use in the project |
|---|---|---|
| Official project | [MISP Project](https://www.misp-project.org/) | Overview of the platform and its purpose. |
| Official documentation | [MISP Documentation](https://www.misp-project.org/documentation/) | Main technical and operational reference. |
| User guide | [MISP Book](https://www.circl.lu/doc/misp/) | Understand events, attributes, objects, taxonomies, and sharing. |
| Project source code | [MISP on GitHub](https://github.com/MISP/MISP) | Review source code, releases, and deployment information. |

## 2. Installation and Administration

| Topic | Source | Use in the project |
|---|---|---|
| Installation | [MISP installation guide](https://www.misp-project.org/download/) | Review supported installation approaches and prerequisites. |
| Administration | [MISP Book](https://www.circl.lu/doc/misp/) | Configure users, organisations, permissions, and platform settings. |
| Configuration | [MISP configuration documentation](https://www.misp-project.org/documentation/) | Review platform settings and operational options. |
| Updates | [MISP GitHub releases](https://github.com/MISP/MISP/releases) | Track release notes and version changes. |

## 3. Threat Intelligence and Data Management

| Topic | Source | Use in the project |
|---|---|---|
| Events and attributes | [MISP Book](https://www.circl.lu/doc/misp/) | Structure threat intelligence information. |
| Feeds | [MISP feeds](https://www.circl.lu/doc/misp/managing-feeds/) | Import external threat intelligence sources. |
| Taxonomies | [MISP taxonomies](https://www.circl.lu/doc/misp/taxonomy/) | Classify events and indicators consistently. |
| Warning lists | [MISP warning lists](https://www.circl.lu/doc/misp/warninglists/) | Reduce false positives involving known benign indicators. |
| Galaxy clusters | [MISP galaxies](https://www.circl.lu/doc/misp/galaxy/) | Add context about threat actors, tools, and techniques. |

## 4. API and Integration

| Topic | Source | Use in the project |
|---|---|---|
| Automation API | [MISP Automation](https://www.circl.lu/doc/misp/automation/) | Query and create MISP data through the API. |
| PyMISP | [PyMISP on GitHub](https://github.com/MISP/PyMISP) | Use Python to interact with MISP where required. |
| TheHive integration | [TheHive documentation](https://docs.strangebee.com/thehive/) | Review options for sharing and enriching observables. |
| Wazuh integration context | [Wazuh threat hunting](https://documentation.wazuh.com/current/getting-started/use-cases/threat-hunting.html) | Reference for threat-intelligence-assisted investigation. |

## 5. Practical Validation Scenarios

| Scenario | Source | Proposed test |
|---|---|---|
| Create an event | [MISP Book](https://www.circl.lu/doc/misp/) | Create a clearly labelled internal test event. |
| Add an attribute | [MISP Book](https://www.circl.lu/doc/misp/) | Add a harmless test indicator and review its type and context. |
| Feed synchronisation | [MISP feeds](https://www.circl.lu/doc/misp/managing-feeds/) | Enable a suitable feed and verify import and update behaviour. |
| API query | [MISP Automation](https://www.circl.lu/doc/misp/automation/) | Query the test event through an API key with limited permissions. |
| Indicator enrichment | [PyMISP](https://github.com/MISP/PyMISP) | Query a test indicator and record the returned context. |

## 6. Official Repositories and Community

- [MISP on GitHub](https://github.com/MISP/MISP): core platform.
- [PyMISP on GitHub](https://github.com/MISP/PyMISP): Python API library.
- [MISP taxonomies](https://github.com/MISP/misp-taxonomies): taxonomy repository.
- [MISP warning lists](https://github.com/MISP/misp-warninglists): warning-list repository.
- [MISP galaxies](https://github.com/MISP/misp-galaxy): galaxy repository.

## 7. Applying These Sources to the TFG

1. Define MISP's role as the threat-intelligence source for enrichment, not as a replacement for the SIEM.
2. Select feeds based on relevance, reliability, update frequency, and permitted use.
3. Review sharing groups and distribution settings before publishing or synchronising data.
4. Use dedicated API keys with minimum required permissions.
5. Validate indicator searches using synthetic or non-sensitive test data.
6. Record the origin and timestamp of imported intelligence.
7. Document false-positive handling and the limitations of external intelligence.

## 8. Consultation and Version Log

| Date | Component/topic | Installed version | Source consulted | Result / notes |
|---|---|---|---|---|
| 15/12/2026 | Initial official documentation review | Pending deployment | MISP Project documentation, MISP Book, feeds, and automation API | References selected for the planned threat-intelligence deployment. |

---

Record the actual MISP release, enabled feeds, synchronisation settings, API permissions, and test evidence in the relevant installation and evidence documents.
