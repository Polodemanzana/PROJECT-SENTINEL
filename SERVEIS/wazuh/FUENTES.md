# Fuentes de información — Wazuh

Documento de referencia para diseñar, desplegar, administrar, integrar y validar Wazuh dentro de PROJECT SENTINEL.

**Criterio de uso:** priorizar la documentación oficial de Wazuh y consultar siempre la documentación correspondiente a la misma versión instalada. Las páginas bajo `/current/` pueden cambiar con las nuevas versiones. Fecha de consulta inicial: 1 de diciembre de 2026.

## 1. Documentación principal y arquitectura

| Tema | Fuente | Uso en el proyecto |
|---|---|---|
| Portal oficial de documentación | [Wazuh Documentation](https://documentation.wazuh.com/current/) | Índice general y referencia técnica. |
| Introducción | [Getting started](https://documentation.wazuh.com/current/getting-started/index.html) | Conceptos, capacidades y primeros pasos. |
| Arquitectura | [Wazuh architecture](https://documentation.wazuh.com/current/getting-started/architecture.html) | Flujo Agent → Server → Indexer → Dashboard y puertos de comunicación. |
| Componentes | [Wazuh components](https://documentation.wazuh.com/current/getting-started/components/index.html) | Funciones del agente, servidor, indexador y dashboard. |
| Wazuh Server | [Wazuh server component](https://documentation.wazuh.com/current/getting-started/components/wazuh-server.html) | Análisis de eventos, reglas y alertas. |
| Wazuh Indexer | [Wazuh indexer component](https://documentation.wazuh.com/current/getting-started/components/wazuh-indexer.html) | Indexación y almacenamiento de alertas. |
| Wazuh Dashboard | [Wazuh dashboard component](https://documentation.wazuh.com/current/getting-started/components/wazuh-dashboard.html) | Visualización, gestión de agentes y administración. |

## 2. Instalación, requisitos y mantenimiento

| Tema | Fuente | Uso en el proyecto |
|---|---|---|
| Guía rápida All-in-One | [Quickstart](https://documentation.wazuh.com/current/quickstart.html) | Instalación de laboratorio con los componentes centrales en un único servidor. |
| Guía completa | [Installation guide](https://documentation.wazuh.com/current/installation-guide/index.html) | Instalación paso a paso, despliegues distribuidos y agentes. |
| Requisitos | [Quickstart — requirements](https://documentation.wazuh.com/current/quickstart.html) | Comprobar CPU, RAM, almacenamiento y sistemas compatibles antes de ampliar el laboratorio. |
| Actualizaciones | [Upgrade guide](https://documentation.wazuh.com/current/upgrade-guide/index.html) | Actualizar componentes centrales y agentes de forma controlada. |
| Copias de seguridad | [Backup guide](https://documentation.wazuh.com/current/user-manual/backup/index.html) | Respaldar y restaurar componentes centrales y agentes. |
| Solución de problemas | [Troubleshooting](https://documentation.wazuh.com/current/user-manual/troubleshooting/index.html) | Diagnosticar fallos de instalación, comunicación y servicios. |

## 3. Agentes y endpoints Windows/Linux

| Tema | Fuente | Uso en el proyecto |
|---|---|---|
| Instalación de agentes | [Wazuh agent installation](https://documentation.wazuh.com/current/installation-guide/wazuh-agent/index.html) | Instalar el agente en Windows Server, Windows 11 y servidores Linux. |
| Administración de agentes | [Wazuh agent — user manual](https://documentation.wazuh.com/current/user-manual/agent/index.html) | Alta, registro, conexión, estado y administración de agentes. |
| Registro/enrolamiento | [Agent enrollment](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/index.html) | Registrar endpoints en el Manager y resolver problemas de enrolamiento. |
| Configuración centralizada | [Centralized configuration (agent.conf)](https://documentation.wazuh.com/current/user-manual/reference/centralized-configuration.html) | Aplicar configuraciones comunes a grupos de agentes desde el servidor. |
| Configuración local | [Local configuration (ossec.conf)](https://documentation.wazuh.com/current/user-manual/reference/ossec-conf/index.html) | Configurar módulos y fuentes de logs en cada endpoint. |

## 4. Capacidades de detección y monitorización

| Capacidad | Fuente | Aplicación en PROJECT SENTINEL |
|---|---|---|
| Visión general de capacidades | [Capabilities](https://documentation.wazuh.com/current/user-manual/capabilities/index.html) | Referencia central para activar y configurar los módulos. |
| Recogida de logs | [Log data collection](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/index.html) | Recoger eventos de Windows, Linux y aplicaciones. |
| Recepción Syslog | [Configuring syslog](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/syslog.html) | Recibir registros de OPNsense, Suricata u otros dispositivos compatibles. |
| File Integrity Monitoring | [FIM](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/index.html) | Detectar creación, modificación y eliminación de archivos críticos. |
| Security Configuration Assessment | [SCA](https://documentation.wazuh.com/current/user-manual/capabilities/sec-config-assessment/index.html) | Comprobar configuraciones inseguras y medidas de hardening. |
| Detección de vulnerabilidades | [Vulnerability detection](https://documentation.wazuh.com/current/user-manual/capabilities/vulnerability-detection/index.html) | Identificar software vulnerable en endpoints inventariados. |
| Inventario de sistemas | [System inventory](https://documentation.wazuh.com/current/user-manual/capabilities/system-inventory/index.html) | Recopilar sistema operativo, paquetes, procesos y otros datos del endpoint. |
| Monitorización de contenedores | [Container security](https://documentation.wazuh.com/current/user-manual/capabilities/container-security/index.html) | Investigar la monitorización de Docker como apoyo al bloque de contenedores. |
| Respuesta activa | [Active Response](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/index.html) | Ejecutar acciones automáticas ante alertas seleccionadas, con controles de seguridad. |

## 5. Reglas, decoders y análisis de eventos

| Tema | Fuente | Uso en el proyecto |
|---|---|---|
| Motor de análisis | [Data analysis](https://documentation.wazuh.com/current/user-manual/ruleset/index.html) | Entender el flujo de recogida, decodificación, reglas y generación de alertas. |
| Reglas | [Rules](https://documentation.wazuh.com/current/user-manual/ruleset/rules/index.html) | Consultar reglas existentes y crear reglas propias para los escenarios de ataque. |
| Decoders | [Decoders](https://documentation.wazuh.com/current/user-manual/ruleset/decoders/index.html) | Interpretar logs de servicios y herramientas externas. |
| Prueba de reglas | [Wazuh-logtest](https://documentation.wazuh.com/current/user-manual/ruleset/testing.html) | Validar decoders y reglas antes de incorporarlos al entorno. |
| MITRE ATT&CK | [MITRE ATT&CK mapping](https://documentation.wazuh.com/current/user-manual/ruleset/mitre.html) | Relacionar alertas y técnicas detectadas con MITRE ATT&CK. |

## 6. API e integración con el resto del SOC

| Tema | Fuente | Uso en el proyecto |
|---|---|---|
| API REST | [Wazuh server API](https://documentation.wazuh.com/current/user-manual/api/index.html) | Consultar alertas, agentes, estado, inventario y gestionar acciones desde el dashboard propio. |
| Referencia de endpoints | [API reference](https://documentation.wazuh.com/current/user-manual/api/reference.html) | Consultar parámetros y operaciones disponibles. |
| Integración con APIs externas | [External API integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html) | Enviar alertas desde Wazuh a Shuffle u otros sistemas compatibles. |
| Integración Shuffle | [Wazuh — Shuffle integration](https://documentation.wazuh.com/current/user-manual/manager/integration-with-external-apis.html#shuffle) | Enviar alertas a workflows SOAR mediante webhook. |
| Integración MISP | [Threat hunting](https://documentation.wazuh.com/current/getting-started/use-cases/threat-hunting.html) | Referencia de enriquecimiento de alertas con indicadores de compromiso. |
| Integración IDS de red | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/integrate-network-ids.html) | Incorporar eventos de herramientas IDS al análisis de Wazuh. |

## 7. Casos prácticos para validar el laboratorio

| Caso | Fuente | Prueba propuesta |
|---|---|---|
| Fuerza bruta | [Detecting a brute-force attack](https://documentation.wazuh.com/current/proof-of-concept-guide/detecting-brute-force-attack.html) | Generar intentos de autenticación fallidos controlados y comprobar la alerta. |
| Modificación de archivos | [FIM use cases](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/use-cases.html) | Modificar un archivo supervisado y verificar el evento. |
| Detección de vulnerabilidades | [Vulnerability detection](https://documentation.wazuh.com/current/user-manual/capabilities/vulnerability-detection/index.html) | Comprobar el inventario y las vulnerabilidades reportadas. |
| Integración IDS | [Network IDS integration](https://documentation.wazuh.com/current/proof-of-concept-guide/integrate-network-ids.html) | Enviar eventos IDS y verificar su análisis en Wazuh. |
| Ejecución de comandos sospechosos | [Monitoring execution of malicious commands](https://documentation.wazuh.com/current/proof-of-concept-guide/monitoring-malicious-commands.html) | Ejecutar comandos de prueba no destructivos y comprobar la detección. |
| Respuesta automática | [Active Response use cases](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/active-response.html) | Validar una respuesta en un entorno aislado antes de conectarla con el firewall. |

## 8. Repositorios oficiales y comunidad

- [Wazuh en GitHub](https://github.com/wazuh/wazuh): código fuente del proyecto.
- [Wazuh documentation en GitHub](https://github.com/wazuh/wazuh-documentation): documentación oficial.
- [Wazuh packages](https://packages.wazuh.com/): repositorio de paquetes.
- [Wazuh blog](https://wazuh.com/blog/): artículos técnicos y novedades.
- [Wazuh community](https://groups.google.com/g/wazuh): consultas y experiencias de la comunidad.

## 9. Cómo aplicar estas fuentes al TFG

1. Consultar arquitectura y requisitos antes de modificar la VM del Manager.
2. Mantener la versión de la documentación alineada con la versión instalada en el laboratorio.
3. Documentar la instalación de agentes Windows y Linux, incluyendo el registro y la comprobación de estado.
4. Activar y validar progresivamente recogida de logs, FIM, SCA, inventario y detección de vulnerabilidades.
5. Crear reglas y decoders propios solo después de comprender y probar los existentes.
6. Integrar Syslog/Suricata y, posteriormente, Shuffle, MISP y el dashboard mediante APIs.
7. Probar Active Response primero en un entorno aislado y con reglas de autorización, evitando bloqueos automáticos que puedan interrumpir la administración del laboratorio.
8. Registrar para cada cambio: fecha, versión, fuente consultada, configuración aplicada, evidencia, resultado e incidencias.

## 10. Registro de consulta y versiones

Completar este registro cuando se utilice una fuente para una instalación, cambio o prueba concreta.

| Fecha | Componente/tema | Versión instalada | Fuente consultada | Resultado / observaciones |
|---|---|---|---|---|
| 24/11/2026 | Instalación Wazuh All-in-One en Ubuntu Server | Wazuh 4.14 | Documentación oficial de instalación All-in-One y Quickstart | Consulta realizada durante el montaje del servidor central. |\n| 24/11/2026 | Instalación y registro del agente en Windows Server AD | Wazuh 4.14 | Documentación oficial del agente Windows y de enrolamiento | Consulta realizada durante la instalación del agente del controlador de dominio. |

---
Las fuentes anteriores son referencias técnicas. Las configuraciones definitivas, comandos ejecutados, direcciones IP, puertos habilitados y resultados deben documentarse en los apartados de instalación y evidencias del propio repositorio.
