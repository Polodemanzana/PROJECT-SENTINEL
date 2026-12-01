# 08 — Dashboard propio PROJECT SENTINEL

Interfaz centralizada para consultar alertas, incidentes, IP bloqueadas, estado de agentes Wazuh, actividad Suricata, estado de servidores y clúster Kubernetes, eventos Falco y métricas MTTD/MTTR.

Arquitectura prevista:
- `frontend/`: React.
- `backend/`: Python + FastAPI.
- `integraciones/`: clientes y adaptadores para APIs de las herramientas.
- `diseno/`: wireframes, vistas y decisiones de interfaz.
