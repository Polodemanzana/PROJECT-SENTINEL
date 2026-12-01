# 04 — Integración

Esta es una parte central del TFG: documentar cómo se comunican los componentes, qué datos intercambian y cómo se desencadenan las respuestas.

## Integraciones previstas
- Wazuh / Suricata → TheHive: envío o creación de incidentes a partir de alertas.
- TheHive ↔ Cortex: análisis de observables y ejecución de responders.
- MISP → TheHive/Cortex: consulta y enriquecimiento de indicadores de compromiso.
- Shuffle + Python/APIs: orquestación de workflows.
- Shuffle → OPNsense: posible bloqueo de IP cuando se cumplan las condiciones definidas.
- Kubernetes/Falco → SOC: envío y análisis de eventos de seguridad cloud-native.
- APIs de los servicios → dashboard propio: consulta de alertas, incidentes, agentes y estado.

Cada integración debe incluir diagrama, prerequisitos, autenticación sin exponer secretos, configuración, prueba satisfactoria y limitaciones.
