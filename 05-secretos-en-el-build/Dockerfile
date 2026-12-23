# syntax=docker/dockerfile:1
# La linea de arriba activa BuildKit (necesario para --mount=type=secret).
FROM node:24-slim AS builder

WORKDIR /app

COPY package*.json ./

# Secreto efimero: se monta en /run/secrets/API_KEY solo durante este RUN,
# no queda en ninguna capa ni en "docker history". Se usa, por ejemplo, como
# token para instalar paquetes de un registro npm privado.
RUN --mount=type=secret,id=API_KEY \
    API_KEY="$(cat /run/secrets/API_KEY)" npm ci --omit=dev

COPY . .

# Etapa de runtime
FROM node:24-slim
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY . .
CMD ["node", "index.js"]

# Construccion (el secreto se entrega al build, no al Dockerfile):
#   docker build --secret id=API_KEY,env=API_KEY -t mi-app-node .
#   docker build --secret id=API_KEY,src=./api_key.txt -t mi-app-node .
# En GitHub Actions (docker/build-push-action):
#   secrets: |
#     API_KEY=${{ secrets.API_KEY }}
