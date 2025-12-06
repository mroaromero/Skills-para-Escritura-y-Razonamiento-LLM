#!/bin/bash

# =====================================================
# Script de Configuración: Co-Creador Científico
# =====================================================

set -e

echo "================================================"
echo "   CO-CREADOR CIENTÍFICO HUMANO-IA"
echo "   Configuración Automática"
echo "================================================"
echo ""

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Directorio base
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$BASE_DIR/co-creador-data"

echo -e "${YELLOW}[1/5]${NC} Creando estructura de directorios..."
mkdir -p "$PROJECT_DIR"/{knowledge-base,memory,exports,uploads}
echo -e "${GREEN}✓${NC} Directorios creados en: $PROJECT_DIR"

echo ""
echo -e "${YELLOW}[2/5]${NC} Copiando base de conocimiento..."

# Buscar archivos de conocimiento
KNOWLEDGE_SOURCE="$(dirname "$BASE_DIR")"

if [ -d "$KNOWLEDGE_SOURCE/1. Selección de Tema" ]; then
    cp "$KNOWLEDGE_SOURCE/1. Selección de Tema/"*.txt "$PROJECT_DIR/knowledge-base/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Archivos de 'Selección de Tema' copiados"
fi

if [ -d "$KNOWLEDGE_SOURCE/2. Hipótesis" ]; then
    cp "$KNOWLEDGE_SOURCE/2. Hipótesis/"*.txt "$PROJECT_DIR/knowledge-base/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Archivos de 'Hipótesis' copiados"
fi

if [ -d "$KNOWLEDGE_SOURCE/3. Escritura" ]; then
    cp "$KNOWLEDGE_SOURCE/3. Escritura/"*.txt "$PROJECT_DIR/knowledge-base/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC} Archivos de 'Escritura' copiados"
fi

# Contar archivos
FILE_COUNT=$(ls -1 "$PROJECT_DIR/knowledge-base/"*.txt 2>/dev/null | wc -l)
echo -e "${GREEN}✓${NC} Total: $FILE_COUNT archivos de conocimiento"

echo ""
echo -e "${YELLOW}[3/5]${NC} Copiando docker-compose.yml..."
cp "$BASE_DIR/docker-compose.yml" "$PROJECT_DIR/"
echo -e "${GREEN}✓${NC} Docker compose copiado"

echo ""
echo -e "${YELLOW}[4/5]${NC} Configurando permisos..."
chmod -R 755 "$PROJECT_DIR/memory"
chmod -R 755 "$PROJECT_DIR/exports"
chmod -R 755 "$PROJECT_DIR/uploads"
echo -e "${GREEN}✓${NC} Permisos configurados"

echo ""
echo -e "${YELLOW}[5/5]${NC} Verificando Docker..."
if command -v docker &> /dev/null; then
    echo -e "${GREEN}✓${NC} Docker encontrado: $(docker --version)"
else
    echo -e "${RED}✗${NC} Docker no encontrado. Por favor instala Docker Desktop."
    exit 1
fi

echo ""
echo "================================================"
echo -e "${GREEN}CONFIGURACIÓN COMPLETADA${NC}"
echo "================================================"
echo ""
echo "Próximos pasos:"
echo ""
echo "1. Configura tu API Key de OpenRouter:"
echo "   - Ve a https://openrouter.ai"
echo "   - Copia tu API Key"
echo ""
echo "2. Inicia n8n:"
echo "   cd $PROJECT_DIR"
echo "   docker compose up -d"
echo ""
echo "3. Abre n8n en: http://localhost:5678"
echo ""
echo "4. Crea la credencial 'OpenRouter API':"
echo "   - Settings → Credentials → Add"
echo "   - Type: Header Auth"
echo "   - Name: Authorization"
echo "   - Value: Bearer TU_API_KEY"
echo ""
echo "5. Importa los workflows:"
echo "   - $BASE_DIR/co-creador-cientifico.json"
echo "   - $BASE_DIR/selector-modelos-openrouter.json"
echo ""
echo "6. Activa los workflows y accede al chat:"
echo "   http://localhost:5678/webhook/co-creador-cientifico/chat"
echo ""
echo "================================================"
echo ""
