# EA2 - SISE Equipos - código base del estudiante
Este archivo no contiene la solución de infraestructura. Lee EA2_Estudiante.pdf.

Contrato Lambda: Python 3.12, handler app.handler; ZIP con app.py en la raíz.
Variables: TABLE_NAME=ea2-prestamos, DDB_ENDPOINT=http://floci:4566.
DynamoDB: clave de partición id (String), pago por solicitud.
Rutas: GET /health (200), POST /prestamos (201/400/409), GET /prestamos/{id} (200/404).
POST JSON: {"id":"PRE-001","equipo":"Tablet","responsable":"Alumno demo","dias":2}.
Usa datos ficticios. dias: entero de 1 a 7. Un id duplicado no debe sobrescribir.
El frontend usa /api/* en el mismo origen; server.py reenvía a API_BASE_URL (URL base del stage).
PORT=8080 por defecto; GET /healthz comprueba el servidor; /api/health comprueba la integración.
No cambies el contrato ni reemplaces la Lambda con un servidor que salte API Gateway.

Pruebas suministradas: python -m unittest discover -s tests -v
Vista frontend (sin API configurada): python frontend/server.py
No se entregan Terraform, Dockerfile, Compose, manifiestos Kubernetes ni pipelines resueltos.
Crea esos archivos y conserva este código base. Paquete Lambda sin dependencias locales: boto3 ya está en el runtime Lambda.
El docente prepara herramientas, acceso y Jenkins antes de iniciar el tiempo del examen.
