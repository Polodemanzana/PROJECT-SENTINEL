# 05 — Pruebas, escenarios y métricas

Todas las pruebas se realizarán dentro del laboratorio aislado y autorizado.

## Escenarios previstos
- Escaneo de puertos con Nmap.
- Fuerza bruta controlada contra SSH y RDP.
- Ejecución de comandos sospechosos en PowerShell.
- Modificaciones no autorizadas de archivos.
- Interacciones con Cowrie.
- Despliegue de imágenes vulnerables en Kubernetes.
- Ejecución de contenedores privilegiados.
- Intentos de comunicación entre redes no autorizadas.

## Plantilla de cada prueba
1. Identificador y objetivo.
2. Entorno y máquinas implicadas.
3. Procedimiento reproducible.
4. Resultado esperado.
5. Alertas y herramientas que detectaron la actividad.
6. Investigación y respuesta ejecutada.
7. Resultado obtenido y evidencias.
8. Conclusión y posibles mejoras.

## Métricas
- MTTD: tiempo medio de detección.
- MTTR: tiempo medio de respuesta/contención.
- Porcentaje de ataques detectados.
- Número de falsos positivos.
- Tiempo de recuperación de servicios.
