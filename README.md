# Contenedores desde cero con Docker y GitHub Actions

Prácticos del workshop **Contenedores desde cero con Docker y GitHub Actions** (Coderhouse, 2026). Cada carpeta contiene un ejercicio resuelto con comentarios que explican cada decisión.

Los archivos de workflow están dentro de `.github/workflows/` de cada carpeta, como referencia. GitHub solo ejecuta los workflows de la raíz del repositorio, por lo que aquí no se disparan.

## Ejercicios

| # | Tema | Carpeta | Nota |
|---|------|---------|------|
| 1 | Dockerfile multi-etapa para una API Node.js + Express (`node:24-slim` → `node:24-alpine`, usuario no root, `.dockerignore`) | [`01-dockerfile-multi-etapa`](01-dockerfile-multi-etapa) | 96 % |
| 2 | Docker CLI: `docker build`, `docker run` con puertos y bind mount | [`02-docker-build-y-run`](02-docker-build-y-run) | 98 % |
| 3 | Workflow de GitHub Actions: permisos mínimos y login en GHCR | [`03-workflow-permisos-y-login`](03-workflow-permisos-y-login) | 100 % |
| 4 | Workflow Build and Push: Buildx, login y `build-push-action` hacia GHCR | [`04-workflow-build-and-push`](04-workflow-build-and-push) | 97 % |
| 5 | Secretos en el build con BuildKit (`--mount=type=secret`) | [`05-secretos-en-el-build`](05-secretos-en-el-build) | 96 % |
| 6 | Optimización de la caché de capas del Dockerfile | [`06-cache-de-capas`](06-cache-de-capas) | 97 % |
| 7 | Pipeline completo: job `validate` (lint y tests) y job `publish` con `needs` | [`07-pipeline-validate-publish`](07-pipeline-validate-publish) | 97 % |

## Conceptos practicados

- Builds multi-etapa, imágenes livianas y ejecución sin root.
- Orden de las instrucciones para aprovechar la caché y `.dockerignore`.
- `docker build` / `docker run`: mapeo de puertos, nombres y bind mounts.
- Secretos efímeros en el build (sin `ARG` ni `ENV`) para que no queden en las capas.
- GitHub Actions: disparadores, jobs, `needs`, permisos de mínimo privilegio, `GITHUB_TOKEN`.
- Publicación en GitHub Container Registry (GHCR) con etiquetas `latest` y SHA del commit.
- Fallo temprano: lint y tests antes de construir y publicar.

## Notas

- GHCR exige nombres de imagen en minúsculas. Si el usuario u organización tiene mayúsculas, hay que normalizar el nombre en el workflow (ver el comentario al final de los workflows).
- Los Dockerfiles y workflows se validaron como sintaxis (YAML y parser de Dockerfile). Las imágenes de estos ejercicios no se construyeron en este repositorio, porque no incluye una aplicación.

## Uso de IA

Estos ejercicios se resolvieron con ayuda de Claude (Anthropic) y se revisaron antes de entregar. Cada solución fue evaluada por el sistema de corrección del curso; las notas de la tabla son las que se obtuvieron.
