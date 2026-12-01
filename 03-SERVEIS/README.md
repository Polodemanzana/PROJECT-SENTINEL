# 03 — Servicios SOC, detección y respuesta

Esta sección documenta las herramientas del SOC y SOAR. Cada herramienta tendrá su propia carpeta con instalación, configuración, puertos, requisitos, pruebas, incidencias e integración.

## SIEM / XDR
- `wazuh/`: Manager, Indexer, Dashboard y agentes.

## Detección y análisis de red
- `suricata/`: IDS/IPS y reglas de detección.
- `zeek/`: análisis de tráfico y protocolos.
- `cowrie/`: honeypot SSH/Telnet.

## Gestión de incidentes e inteligencia
- `thehive/`: casos e incidentes.
- `cortex/`: analizadores y responders.
- `misp/`: inteligencia de amenazas e indicadores de compromiso.

## Automatización
- `shuffle/`: workflows SOAR.
- `python/`: scripts propios e integraciones mediante APIs.

La integración de estas herramientas se documenta en [04-INTEGRACIO](../04-INTEGRACIO/). La seguridad Kubernetes se documenta separadamente en [07-KUBERNETES-CLOUD](../07-KUBERNETES-CLOUD/).
