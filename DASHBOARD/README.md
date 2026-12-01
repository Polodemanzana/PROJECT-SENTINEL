# PROJECT SENTINEL Custom Dashboard

A centralised interface for viewing alerts, incidents, blocked IP addresses, Wazuh agent status, Suricata activity, server and Kubernetes cluster status, Falco events, and MTTD/MTTR metrics.

Planned architecture:
- `frontend/`: React.
- `backend/`: Python + FastAPI.
- `integrations/`: API clients and adapters for the project tools.
- `design/`: wireframes, views, and interface design decisions.
