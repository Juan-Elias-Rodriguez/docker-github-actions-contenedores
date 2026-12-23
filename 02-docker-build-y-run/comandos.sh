#!/usr/bin/env bash
# Ejercicio 2 - Docker CLI: construir la imagen y ejecutar el contenedor
# (se ejecuta en la carpeta que contiene el Dockerfile; no es para correr de una vez).

# 1) Construir la imagen y etiquetarla como "mi-app-node"
docker build -t mi-app-node .

# 2) Ejecutar el contenedor de desarrollo:
#    -d                  segundo plano (detached)
#    --name              nombre fijo para identificarlo
#    -p 8080:3000        puerto 8080 del host -> 3000 del contenedor
#    -v "$(pwd)":/app    bind mount: la carpeta actual se monta en /app
docker run -d --name servidor-desarrollo -p 8080:3000 -v "$(pwd)":/app mi-app-node

# Variantes del bind mount segun la terminal:
#   PowerShell:  -v "${PWD}:/app"
#   CMD:         -v "%cd%:/app"
#   Sintaxis larga: --mount type=bind,source="$(pwd)",target=/app
