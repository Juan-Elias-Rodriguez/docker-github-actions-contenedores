# =====================================================================
# Dockerfile multi-etapa para una API Node.js + Express
# Etapa 1 (builder): instala las dependencias.
# Etapa 2 (producción): imagen liviana que solo recibe lo necesario.
# =====================================================================

# ---------------------------------------------------------------------
# Etapa de construcción (builder) con node:24-slim
# ---------------------------------------------------------------------
FROM node:24-slim AS builder

WORKDIR /usr/src/app

# Copio primero solo los manifiestos de dependencias: mientras no cambien,
# Docker reutiliza la capa de "npm ci" y las reconstrucciones son rápidas.
COPY package.json package-lock.json ./

# npm ci instala exactamente lo que dice package-lock.json (reproducible).
# --omit=dev deja afuera las dependencias de desarrollo: la imagen final
# solo necesita las de producción.
RUN npm ci --omit=dev

# Copio el resto del código. Va después de instalar las dependencias para
# no invalidar la capa de npm ci cada vez que cambia un archivo fuente.
COPY . .

# --- Etapa de Produccion ---
# Imagen más ligera: node:24-alpine (alrededor de 100 MB en lugar de ~1 GB)
FROM node:24-alpine

WORKDIR /usr/src/app

# Copio solo los artefactos necesarios de la etapa 'builder':
# el código y node_modules ya instalado. Quedan afuera las herramientas
# y cachés de la etapa de construcción. --chown deja los archivos
# a nombre del usuario "node" (no root).
COPY --from=builder --chown=node:node /usr/src/app ./

# Es buena práctica no ejecutar como root
USER node

EXPOSE 3000

# Comando para ejecutar index.js. Forma "exec" (arreglo JSON): node corre
# como proceso principal (PID 1) y recibe bien las señales de Docker.
CMD ["node", "index.js"]

# =====================================================================
# NOTAS (comentarios; no afectan la construcción)
# ---------------------------------------------------------------------
# 1) .dockerignore recomendado, en la misma carpeta que este Dockerfile.
#    Evita copiar al contexto de build las dependencias del host (la
#    teoría advierte que node_modules de Windows no sirve en Linux) y
#    archivos sensibles:
#
#        node_modules
#        npm-debug.log
#        .git
#        .env
#        Dockerfile
#        .dockerignore
#
# 2) Construir y ejecutar (mapeo de puertos: 8080 del host -> 3000 del contenedor):
#
#        docker build -t mi-api:v1 .
#        docker run --rm -p 8080:3000 mi-api:v1
#
# 3) Por qué dos etapas: la primera instala dependencias con la imagen
#    completa; la final es chica (alpine) y corre como usuario no root.
#    Como las dependencias de una API Express típica son JavaScript puro,
#    pueden copiarse de slim (Debian) a alpine sin problema. Si alguna
#    dependencia tuviera módulos nativos compilados para Debian, habría
#    que instalar las dependencias dentro de la imagen alpine.
# =====================================================================
