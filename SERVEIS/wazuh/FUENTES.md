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
| 01/12/2026 | Wazuh central y agentes | Anotar versión exacta del laboratorio | Documentación oficial Wazuh | Pendiente de completar por cada integrante |

---
Las fuentes anteriores son referencias técnicas. Las configuraciones definitivas, comandos ejecutados, direcciones IP, puertos habilitados y resultados deben documentarse en los apartados de instalación y evidencias del propio repositorio.


## 11. Fuentes utilizadas en el despliegue inicial de PROJECT SENTINEL

Este apartado recoge las referencias oficiales relacionadas con los procedimientos que se siguieron en las conversaciones de trabajo del 24/11/2026. Se incluyen enlaces oficiales equivalentes y verificables para que el procedimiento pueda reproducirse. El historial conserva los comandos y pasos principales, pero no todas las URL exactas que se abrieron originalmente.

### 11.1 Instalación All-in-One en Ubuntu Server

**Decisión de arquitectura aplicada:** desplegar Wazuh de forma nativa, sin Docker, en una única VM Ubuntu Server. En esa VM se instalaron los tres componentes centrales: Wazuh Manager/Server, Wazuh Indexer y Wazuh Dashboard.

- Sistema utilizado en el laboratorio: Ubuntu Server 24.04.5 LTS.
- Versión de Wazuh instalada en el laboratorio: rama 4.14 (registrar la versión exacta con `/var/ossec/bin/wazuh-control info` o el método de consulta correspondiente).
- Referencia principal: [Wazuh Quickstart — instalación All-in-One](https://documentation.wazuh.com/current/quickstart.html).
- Referencia complementaria: [Wazuh Installation Guide](https://documentation.wazuh.com/current/installation-guide/index.html).

Comandos empleados en la instalación inicial:

```bash
curl -sO https://packages.wazuh.com/4.14/wazuh-install.sh
sudo bash ./wazuh-install.sh -a
```

El parámetro `-a` ejecuta la instalación All-in-One de los componentes centrales en el mismo host. La guía Quickstart también documenta el comando combinado:

```bash
curl -sO https://packages.wazuh.com/4.14/wazuh-install.sh && sudo bash ./wazuh-install.sh -a
```

**Aplicación en el TFG:** esta VM constituye el núcleo SIEM/XDR del laboratorio. Los agentes de Windows Server, Windows 11 y Linux se conectarán posteriormente a este servidor.

### 11.2 Instalación del agente en Windows Server (Active Directory)

**Objetivo:** monitorizar el Windows Server que presta los servicios de Active Directory y DNS mediante el agente Wazuh.

Referencias oficiales:

- [Deploying Wazuh agents on Windows endpoints](https://documentation.wazuh.com/current/installation-guide/wazuh-agent/wazuh-agent-package-windows.html) — descarga e instalación del paquete MSI.
- [Windows agent enrollment](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/enrollment-methods/via-agent-configuration/windows-endpoint.html) — configuración y registro del agente desde Windows.
- [Windows deployment variables](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/deployment-variables/deployment-variables-windows.html) — parámetros MSI para indicar Manager, servidor de registro, nombre y grupo.
- [Wazuh agent enrollment](https://documentation.wazuh.com/current/user-manual/agent/agent-enrollment/index.html) — métodos de registro y gestión de claves.

Aspectos del procedimiento trabajado:

1. Descargar e instalar el agente MSI de Wazuh en Windows Server con permisos de administrador.
2. Configurar el Manager al que debe conectarse el agente. La dirección del Manager debe ser la IP real de la VM Wazuh; no debe confundirse con la IP del propio Windows Server.
3. En instalaciones de 64 bits, el archivo de configuración local se encuentra normalmente en:

   `C:\Program Files (x86)\ossec-agent\ossec.conf`

4. Comprobar que la dirección del Manager esté configurada en el bloque `<client><server><address>`.
5. Iniciar o reiniciar el servicio del agente:

```powershell
Start-Service WazuhSvc
# Para reiniciarlo si ya estaba instalado:
Restart-Service WazuhSvc
# Consultar su estado:
Get-Service WazuhSvc
```

6. Verificar la conectividad desde Windows hacia el Manager. En la configuración utilizada como referencia se comprobaron los puertos TCP 1514 (comunicación agente-Manager) y TCP 1515 (registro/enrolamiento):

```powershell
Test-NetConnection -ComputerName <IP_DEL_WAZUH_MANAGER> -Port 1514
Test-NetConnection -ComputerName <IP_DEL_WAZUH_MANAGER> -Port 1515
```

7. Verificar desde el servidor Wazuh el registro y estado del agente:

```bash
sudo /var/ossec/bin/agent_control -l
sudo /var/ossec/bin/manage_agents -l
```

**Datos observados durante las pruebas del laboratorio:** el endpoint Windows se identificó como `dc01` y tenía la dirección `192.168.40.25`. El Manager registró la solicitud de alta de `dc01` y generó una clave; posteriormente, el listado de agentes del Manager mostró el ID `001` como activo. La dirección `192.168.40.25` corresponde al endpoint Windows observado, no debe copiarse como dirección del Manager en los comandos de instalación.

### 11.3 Incidencias y comprobaciones que deben quedar documentadas

- Se observó que el agente `dc01` aparecía como activo mediante las herramientas de consola del Manager, aunque inicialmente no se visualizaba en la sección de gestión de agentes del Dashboard. Conviene documentar y diagnosticar por separado el estado del agente y la conexión del Dashboard con la API.
- En una prueba posterior de registro apareció el mensaje `Agent key already in use: agent ID '001'`. Antes de volver a registrar un agente, comprobar los agentes existentes y sus claves para evitar duplicidades.
- Para un segundo endpoint, utilizar su nombre real y una identidad de agente propia. No es necesario ni recomendable simular un segundo hostname sobre el mismo Windows Server.
- No publicar contraseñas, claves de registro, tokens API ni el contenido de archivos de credenciales en el repositorio. Si una credencial se expone, debe rotarse.

### 11.4 Evidencias recomendadas para el repositorio

- Captura de la VM Ubuntu con los servicios `wazuh-manager`, `wazuh-indexer` y `wazuh-dashboard` activos.
- Versión exacta instalada y sistema operativo del servidor.
- Captura del instalador o registro de instalación, ocultando credenciales.
- Captura de Windows Server mostrando el servicio `WazuhSvc` en ejecución.
- Pruebas `Test-NetConnection` a los puertos requeridos, con la IP del Manager correctamente identificada.
- Listado de agentes desde el Manager y captura del Dashboard cuando ambos reflejen el estado correcto.
- Evidencia de recepción de eventos del Windows Server, por ejemplo, eventos de autenticación o cambios supervisados.

