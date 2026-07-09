#!/bin/bash

# Script para verificar que el despliegue está funcionando correctamente

echo "================================"
echo "🔍 Verificando Gestaurante Front"
echo "================================"
echo ""

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

FRONTEND_URL="${1:-https://gestaurante-front.orkestr.run}"
BACKEND_URL="${2:-https://gestaurante-back.orkestr.run}"

echo "Frontend URL: $FRONTEND_URL"
echo "Backend URL: $BACKEND_URL"
echo ""

# Función para chequear URL
check_url() {
    local url=$1
    local name=$2
    
    echo -n "Comprobando $name... "
    
    status=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null || echo "000")
    
    if [ "$status" -eq 200 ] || [ "$status" -eq 301 ] || [ "$status" -eq 302 ]; then
        echo -e "${GREEN}✓ OK ($status)${NC}"
        return 0
    else
        echo -e "${RED}✗ Error ($status)${NC}"
        return 1
    fi
}

# Función para chequear ruta
check_path() {
    local url=$1
    local path=$2
    local name=$3
    
    echo -n "Comprobando $name... "
    
    status=$(curl -s -o /dev/null -w "%{http_code}" "$url$path" 2>/dev/null || echo "000")
    
    if [ "$status" -eq 200 ] || [ "$status" -eq 301 ] || [ "$status" -eq 302 ]; then
        echo -e "${GREEN}✓ OK ($status)${NC}"
        return 0
    else
        echo -e "${RED}✗ Error ($status)${NC}"
        return 1
    fi
}

# Verificaciones
ERRORS=0

echo "📡 Conectividad:"
check_url "$FRONTEND_URL" "Frontend" || ((ERRORS++))
check_url "$BACKEND_URL" "Backend API" || ((ERRORS++))

echo ""
echo "🔐 Autenticación:"
check_path "$BACKEND_URL" "/api/Auth/login" "Endpoint de login" || ((ERRORS++))
check_path "$BACKEND_URL" "/api/Customer/register" "Endpoint de registro" || ((ERRORS++))

echo ""
echo "📦 Catálogo:"
check_path "$BACKEND_URL" "/api/PublicCatalog/platos" "Endpoint de platos" || ((ERRORS++))
check_path "$BACKEND_URL" "/api/PublicCatalog/categorias" "Endpoint de categorías" || ((ERRORS++))

echo ""
echo "🏪 Mesas:"
check_path "$BACKEND_URL" "/api/PublicCatalog/mesas" "Endpoint de mesas" || ((ERRORS++))

echo ""
echo "================================"

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✅ Todos los chequeos pasaron${NC}"
    echo ""
    echo "La aplicación está lista para usar:"
    echo "  - Frontend: $FRONTEND_URL"
    echo "  - Backend: $BACKEND_URL"
    exit 0
else
    echo -e "${RED}❌ Se encontraron $ERRORS errores${NC}"
    echo ""
    echo "Soluciones posibles:"
    echo "  1. Verifica que ambos servicios están desplegados"
    echo "  2. Revisa los logs en Orkestr"
    echo "  3. Asegúrate de que las URLs son correctas"
    echo "  4. Comprueba la configuración de CORS en el backend"
    exit 1
fi
