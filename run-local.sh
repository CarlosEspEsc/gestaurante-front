#!/bin/bash

# Script para ejecutar gestaurante-front localmente con Docker
# Uso: ./run-local.sh [api-host] [port]
# Ejemplo: ./run-local.sh http://localhost:3000 3000

set -e

API_HOST="${1:-http://localhost:3000}"
PORT="${2:-3000}"
CONTAINER_NAME="gestaurante-front-local"
IMAGE_NAME="gestaurante-front:local"

echo "================================"
echo "🐳 Ejecutando gestaurante-front"
echo "================================"
echo "API Host: $API_HOST"
echo "Puerto local: $PORT"
echo "Container: $CONTAINER_NAME"
echo ""

# Verificar Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado"
    exit 1
fi

# Detener container anterior si existe
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Deteniendo container anterior..."
    docker stop "$CONTAINER_NAME" 2>/dev/null || true
    docker rm "$CONTAINER_NAME" 2>/dev/null || true
fi

echo "Construyendo imagen..."
docker build \
    -t "$IMAGE_NAME" \
    --build-arg VITE_API_HOST="$API_HOST" \
    --build-arg VITE_CLOUDINARY_CLOUD_NAME="dfhtelvmc" \
    .

echo ""
echo "Iniciando container..."
docker run -d \
    --name "$CONTAINER_NAME" \
    -p "$PORT:3000" \
    -e VITE_API_HOST="$API_HOST" \
    -e VITE_CLOUDINARY_CLOUD_NAME="dfhtelvmc" \
    "$IMAGE_NAME"

echo ""
echo "✅ Container iniciado correctamente"
echo ""
echo "📱 Accede a la aplicación en:"
echo "   http://localhost:$PORT"
echo ""
echo "📋 Comandos útiles:"
echo "   Ver logs:      docker logs -f $CONTAINER_NAME"
echo "   Detener:       docker stop $CONTAINER_NAME"
echo "   Eliminar:      docker rm $CONTAINER_NAME"
echo ""
echo "Abriendo navegador en 3 segundos..."
sleep 3

# Intentar abrir en navegador (funciona en macOS y Linux)
if command -v xdg-open &> /dev/null; then
    xdg-open "http://localhost:$PORT"
elif command -v open &> /dev/null; then
    open "http://localhost:$PORT"
else
    echo "Por favor, abre http://localhost:$PORT en tu navegador"
fi
