# Pre-entrega 3: pipeline endurecido y optimizado

Contiene el workflow (`.github/workflows/workflow-optimizado.yml`: escaneo con Trivy fijado en `v0.36.0`, secretos de BuildKit, caché `type=gha`, permisos mínimos) y el Dockerfile con el modelo de permisos de Node 24. `resultado_prueba_local.log` es la salida real de la prueba en Docker Desktop: el secreto no queda en el historial ni en los archivos, el proceso corre como `node` y `--permission` bloquea la lectura de `/etc/passwd`. El escaneo y la caché de GitHub Actions no se ejecutaron en esta pre-entrega.
