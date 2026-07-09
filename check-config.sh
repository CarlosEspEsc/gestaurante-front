#!/bin/bash

# Script de verificación técnica de la configuración

echo "================================"
echo "🔧 Verificación Técnica"
echo "================================"
echo ""

ERRORS=0
WARNINGS=0

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Función para reportar
check() {
    local file=$1
    local name=$2
    
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $name"
        return 0
    else
        echo -e "${RED}✗${NC} $name (NO ENCONTRADO)"
        ((ERRORS++))
        return 1
    fi
}

warn() {
    local file=$1
    local name=$2
    
    if [ ! -f "$file" ]; then
        echo -e "${YELLOW}⚠${NC} $name (RECOMENDADO)"
        ((WARNINGS++))
    fi
}

echo "📦 Archivos de Configuración:"
check "package.json" "package.json"
check ".env" ".env"
check ".env.example" ".env.example"
check ".env.production" ".env.production"

echo ""
echo "🐳 Docker:"
check "Dockerfile" "Dockerfile"
check ".dockerignore" ".dockerignore"
check "docker-compose.yml" "docker-compose.yml"

echo ""
echo "⚙️ Configuración Vite:"
check "vite.config.js" "vite.config.js"
check "index.html" "index.html"

echo ""
echo "📚 Documentación:"
check "README.md" "README.md"
check "DEPLOYMENT.md" "DEPLOYMENT.md"
check "DEPLOYMENT_CHECKLIST.md" "DEPLOYMENT_CHECKLIST.md"
check "QUICK_START.md" "QUICK_START.md"
check "AGENTS.md" "AGENTS.md"

echo ""
echo "🔧 Scripts:"
check "deploy.sh" "deploy.sh"
check "verify-deployment.sh" "verify-deployment.sh"
check "run-local.sh" "run-local.sh"

echo ""
echo "📂 Directorios Principales:"
[ -d "src" ] && echo -e "${GREEN}✓${NC} src/" || ((ERRORS++)) && echo -e "${RED}✗${NC} src/ (NO ENCONTRADO)"
[ -d "public" ] && echo -e "${GREEN}✓${NC} public/" || echo -e "${YELLOW}ℹ${NC} public/ (OPCIONAL)"
[ -d "node_modules" ] && echo -e "${GREEN}✓${NC} node_modules/" || echo -e "${YELLOW}ℹ${NC} node_modules/ (ejecuta npm install)"

echo ""
echo "🔍 Verificación de Contenido:"
echo -n "Verificando variables en .env... "
if grep -q "VITE_API_HOST=https://gestaurante-back.orkestr.run" .env; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗ (NO ESTÁ ORKESTR)${NC}"
    ((WARNINGS++))
fi

echo -n "Verificando Cloudinary en .env... "
if grep -q "VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc" .env; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${YELLOW}⚠${NC} (VERIFICAR VALOR)${NC}"
    ((WARNINGS++))
fi

echo -n "Verificando puerto en Dockerfile... "
if grep -q "EXPOSE 3000" Dockerfile; then
    echo -e "${GREEN}✓${NC}"
else
    echo -e "${RED}✗ (PUERTO NO ESPECIFICADO)${NC}"
    ((ERRORS++))
fi

echo ""
echo "================================"

if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✅ Verificación completada - Listo para desplegar${NC}"
    if [ $WARNINGS -eq 0 ]; then
        echo "   No hay advertencias"
    else
        echo "   $WARNINGS advertencia(s) - Revisa si es necesario"
    fi
    exit 0
else
    echo -e "${RED}❌ Se encontraron $ERRORS error(es)${NC}"
    echo "   Soluciona los errores antes de desplegar"
    exit 1
fi
