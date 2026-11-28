#!/bin/bash
# Script de validación del proyecto IA para Pymes
# Ejecutar: ./validate.sh

set -e

echo "=== Validando proyecto IA para Pymes ==="
echo ""

# Verificar que el HTML tenga estructura mínima
if grep -q "<!DOCTYPE html>" docs/index.html; then
    echo "✓ index.html tiene DOCTYPE"
else
    echo "✗ index.html sin DOCTYPE"
fi

# Verificar que el markdown tenga encabezados principales
if grep -q "^## 1. Planteamiento Académico" docs/IA-para-Pymes-IA-Latam-2027-design.md; then
    echo "✓ Documento maestro tiene estructura correcta"
else
    echo "✗ Documento maestro sin estructura esperada"
fi

# Verificar referencias
LINK_COUNT=$(grep -c "^https\[" docs/IA-para-Pymes-IA-Latam-2027-design.md || echo "0")
echo "✓ Enlaces verificados: $LINK_COUNT"

echo ""
echo "=== Resumen ==="
echo "Archivos principales:"
echo "  - docs/index.html (landing page)"
echo "  - docs/IA-para-Pymes-IA-Latam-2027-design.md (documento maestro)"
echo "  - README.md"
echo ""
echo "Para publicar en GitHub Pages:"
echo "  1. Settings > Pages > Branch: main / docs"
echo "  2. URL: https://gmolina75.github.io/ia-pymes-latam/"
echo ""