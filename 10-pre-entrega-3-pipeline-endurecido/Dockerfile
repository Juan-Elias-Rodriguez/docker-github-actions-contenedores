# syntax=docker/dockerfile:1
# La línea de arriba activa BuildKit (necesario para --mount=type=secret).

# ---------- Etapa de construcción ----------
# Imagen base ligera (alpine).
FROM node:24-alpine AS builder
WORKDIR /app

# 1) Solo los manifiestos: esta capa cambia únicamente si cambian las dependencias.
COPY package*.json ./

# 2) Instalación con el secreto montado solo durante este RUN (p. ej. token de
#    un registro npm privado). No queda en las capas ni en "docker history".
RUN --mount=type=secret,id=APP_LICENSE_KEY \
    APP_LICENSE_KEY="$(cat /run/secrets/APP_LICENSE_KEY)" npm ci --omit=dev

# 3) El código va al final: un cambio en el código no invalida la caché de npm.
COPY . .

# ---------- Etapa de ejecución ----------
FROM node:24-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder --chown=node:node /app ./

# Usuario sin privilegios (no root).
USER node
EXPOSE 3000

# Modelo de permisos de Node.js 24: --permission deniega por defecto el acceso al
# sistema de archivos, procesos hijo, workers y addons; solo se permite leer /app.
CMD ["node", "--permission", "--allow-fs-read=/app", "index.js"]
