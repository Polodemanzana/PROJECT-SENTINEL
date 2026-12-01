# Wazuh — SIEM/XDR

Wazuh es el componente principal de monitorización y detección de endpoints del SOC de PROJECT SENTINEL.

## Alcance

- **Componentes centrales:** Wazuh Server/Manager, Wazuh Indexer y Wazuh Dashboard.
- **Agentes:** Windows Server, Windows 11 y servidores Linux.
- **Recogida de eventos:** logs del sistema, aplicaciones y dispositivos mediante Syslog cuando corresponda.
- **Detección:** reglas, decoders, FIM, SCA, inventario y detección de vulnerabilidades.
- **Respuesta:** Active Response bajo condiciones controladas.
- **Integración:** API REST, Suricata/IDS, Shuffle y enriquecimiento con inteligencia de amenazas.
- **Dashboard del TFG:** consulta de agentes, alertas, inventario y estado de Wazuh desde el backend propio.

## Documentación de esta carpeta

- [FUENTES.md](FUENTES.md): recopilación de documentación oficial, guías de instalación, administración, agentes, capacidades, API, integraciones y casos de prueba.
- Mantener la versión de las guías alineada con la versión instalada en el laboratorio.
- Registrar en los documentos de instalación los comandos ejecutados, configuración real, evidencias e incidencias.

## Evidencias y configuración

Documentar como mínimo:
1. Versión instalada y características de la VM.
2. Estado de Manager, Indexer y Dashboard.
3. Registro y estado de agentes Windows/Linux.
4. Recepción de eventos y generación de alertas.
5. Pruebas FIM, SCA, inventario y vulnerabilidades.
6. Integración con fuentes externas y pruebas de API.
7. Copias de seguridad y procedimiento de recuperación.

No subir contraseñas, tokens, claves privadas ni certificados privados al repositorio.
