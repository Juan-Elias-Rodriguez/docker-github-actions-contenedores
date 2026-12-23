FROM node:24-slim

WORKDIR /app

# Orden pensado para aprovechar la cache de capas de Docker:
# 1) Primero solo los manifiestos: cambian poco.
COPY package*.json ./

# 2) Instalacion reproducible de dependencias de produccion. Mientras
#    package*.json no cambie, esta capa se reutiliza (CACHED).
RUN npm ci --omit=dev

# 3) Al final el codigo fuente, que es lo que mas cambia.
COPY . .

EXPOSE 3000
CMD ["node", "src/index.js"]
