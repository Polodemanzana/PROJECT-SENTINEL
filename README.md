# PROJECT SENTINEL

**Plataforma integrada SOC + SOAR + Kubernetes Security**, desplegada sobre Proxmox para simular una empresa, generar escenarios de ataque controlados, detectar amenazas, investigar incidentes y automatizar respuestas.

El proyecto está desarrollado por un equipo de cuatro integrantes. El objetivo no es instalar herramientas aisladas, sino integrarlas en un flujo común de detección, análisis, respuesta y visualización.

## Bloques del proyecto

1. **Infraestructura empresarial y redes:** Proxmox VE, OPNsense, Active Directory, DNS, clientes Windows 11, servidores Linux, VLAN, DMZ, máquina atacante y HAProxy.
2. **SOC y detección:** Wazuh, Suricata, Zeek y Cowrie.
3. **Gestión de incidentes y SOAR:** TheHive, Cortex, MISP, Shuffle y scripts Python/API.
4. **Kubernetes y Cloud Security:** K3s, Argo CD, Falco, Trivy, Kyverno, Prometheus, Grafana y Loki.
5. **Dashboard propio:** frontend React y backend Python/FastAPI para centralizar el estado de seguridad.
6. **Integración y validación:** flujos entre herramientas, escenarios de ataque, métricas MTTD/MTTR y evidencias.

## Estructura del repositorio

| Directorio | Contenido |
|---|---|
| [00-DOCUMENTACIO](00-DOCUMENTACIO/) | Memoria, planificación, equipo y bibliografía |
| [01-ARQUITECTURA](01-ARQUITECTURA/) | Topología, diseño lógico, redes, VLAN e inventario |
| [02-INFRAESTRUCTURA](02-INFRAESTRUCTURA/) | Proxmox, OPNsense, AD, DNS, servidores y HAProxy |
| [03-SERVEIS](03-SERVEIS/) | Herramientas SOC, detección, incidentes y SOAR |
| [04-INTEGRACIO](04-INTEGRACIO/) | Integraciones, APIs y flujos de respuesta |
| [05-PROVES](05-PROVES/) | Escenarios de ataque, validación y métricas |
| [06-EVIDENCIES](06-EVIDENCIES/) | Capturas, resultados y evidencias |
| [07-KUBERNETES-CLOUD](07-KUBERNETES-CLOUD/) | K3s, GitOps y seguridad cloud-native |
| [08-DASHBOARD](08-DASHBOARD/) | Dashboard propio React + FastAPI |
| [ANEXOS](ANEXOS/) | Scripts, configuraciones de ejemplo y plantillas |

## Reparto de trabajo

- **Integrante 1 — Infraestructura y redes:** Proxmox, OPNsense, VLAN, AD/DNS, servidores, HAProxy y Ansible.
- **Integrante 2 — SOC y detección:** Wazuh, Suricata, Zeek, Cowrie y reglas de detección.
- **Integrante 3 — Incidentes y SOAR:** TheHive, Cortex, MISP, Shuffle, Python e integraciones API.
- **Integrante 4 — Kubernetes, Cloud Security y dashboard:** K3s, Argo CD, Falco, Trivy, Kyverno, Prometheus, Grafana, Loki y dashboard propio.

La integración, las pruebas y la documentación son responsabilidad compartida de los cuatro integrantes.

## Flujo de referencia

Ataque controlado → detección (Suricata/Wazuh/Zeek) → investigación (TheHive/Cortex/MISP) → automatización (Shuffle/Python) → contención (por ejemplo, OPNsense) → actualización del dashboard → registro de evidencias y métricas.

## Objetivos y métricas

- Detectar ataques y comportamientos sospechosos.
- Investigar y gestionar incidentes.
- Enriquecer indicadores de compromiso.
- Automatizar respuestas bajo condiciones controladas.
- Monitorizar la seguridad de Kubernetes.
- Medir MTTD, MTTR, porcentaje de detección y falsos positivos.

## Buenas prácticas

- No subir contraseñas, tokens, claves privadas, certificados privados ni datos personales.
- Utilizar archivos `.env.example` con valores ficticios; no subir los `.env` reales.
- No publicar configuraciones que expongan credenciales o información sensible.
- Mantener scripts y material técnico reutilizable en [ANEXOS](ANEXOS/).
- Realizar las simulaciones de ataque únicamente dentro del laboratorio aislado y autorizado.

**Estado:** en desarrollo. La estructura se irá completando conforme se desplieguen, integren y validen los componentes.
