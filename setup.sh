#!/bin/bash
# Script de configuración GitHub - IA para Pymes Latinoaméricas
# Ejecutar después de crear el repo en GitHub

set -e

REPO="gmolina75/ia-pymes-latam"
REMOTE="https://github.com/${REPO}.git"

echo "=== Configurando repo GitHub para IA para Pymes ==="
echo ""

# Verificar si ya existe remote remoto
if git remote get-url origin &>/dev/null; then
    echo "✓ Remote ya configurado: $(git remote get-url origin)"
else
    echo "🔗 Agregando remote..."
    git remote add origin "${REMOTE}"
fi

echo "🚀 Haciendo push inicial..."
git push -u origin main

echo ""
echo "=== Configuración completada ==="
echo "URL del repo: https://github.com/${REPO}"
echo "URL GitHub Pages: https://\${REPO}.github.io/ia-pymes-latam/"
echo ""
echo "Para activar GitHub Pages:"
echo "1. Ve a Settings > Pages en GitHub"
echo "2. Source: Branch 'main' / Folder '/docs'"