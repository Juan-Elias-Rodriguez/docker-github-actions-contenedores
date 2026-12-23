# =====================================================================
# Dockerfile multi-etapa para una API Node.js + Express
# Etapa 1 (build): instala dependencias dentro de Docker.
# Etapa 2 (production): imagen liviana solo con lo necesario para ejecutar.
# =====================================================================

# ---------- Etapa 1: build ----------
FROM node:24-alpine AS build
WORKDIR /app

# Primero solo los manifiestos: mientras no cambien, Docker reutiliza la caché
COPY package*.json ./
# Instalación reproducible, solo dependencias de producción
RUN npm ci --omit=dev

# El código va después, para no invalidar la caché de dependencias
COPY . .

# ---------- Etapa 2: production ----------
FROM node:24-alpine AS production
WORKDIR /app
ENV NODE_ENV=production

# Solo se copia lo necesario desde la etapa de build (sin herramientas de build)
COPY --from=build --chown=node:node /app ./

# No se ejecuta como root
USER node

# Express escucha en el puerto 3000 dentro del contenedor
EXPOSE 3000
CMD ["node", "index.js"]
