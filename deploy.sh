#!/bin/bash

# Script para desplegar gestaurante-front en Orkestr
# Uso: ./deploy.sh [dominio] [api-host]
# Ejemplo: ./deploy.sh gestaurante-front.orkestr.run https://gestaurante-back.orkestr.run

set -e

DOMAIN="${1:-gestaurante-front.orkestr.run}"
API_HOST="${2:-https://gestaurante-back.orkestr.run}"
PROJECT_NAME="gestaurante-front"

echo "================================"
echo "🚀 Desplegando gestaurante-front"
echo "================================"
echo "Dominio: $DOMAIN"
echo "API Host: $API_HOST"
echo ""

# Verificar que Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado. Por favor, instálalo primero."
    exit 1
fi

echo "1️⃣  Verificando dependencias..."
npm list > /dev/null 2>&1 || npm install

echo ""
echo "2️⃣  Construyendo imagen Docker..."
docker build -t "$PROJECT_NAME:latest" \
    --build-arg VITE_API_HOST="$API_HOST" \
    --build-arg VITE_CLOUDINARY_CLOUD_NAME="dfhtelvmc" \
    .

if [ $? -eq 0 ]; then
    echo "✅ Imagen construida exitosamente: $PROJECT_NAME:latest"
else
    echo "❌ Error al construir la imagen"
    exit 1
fi

echo ""
echo "3️⃣  Imagen lista para desplegar en Orkestr"
echo ""
echo "📋 Próximos pasos:"
echo "   1. Ve a https://app.orkestr.run"
echo "   2. Crea un nuevo deploy o actualiza uno existente"
echo "   3. Configura estas variables de entorno:"
echo "      - VITE_API_HOST=$API_HOST"
echo "      - VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc"
echo "   4. Apunta al dominio: $DOMAIN"
echo "   5. Puerto: 3000"
echo ""
echo "✨ ¡Despliegue listo!"
