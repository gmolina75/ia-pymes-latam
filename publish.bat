@echo off
REM ============================================
REM Script de publicacion - IA para Pymes LATAM
REM Ejecuta como Administrador
REM ============================================

set REPO=ia-pymes-latam
set USER=gmolina75

echo.
echo ============================================
echo   Publicar IA para Pymes en GitHub
echo ============================================
echo.

cd /d "%~dp0"

echo 1. Reiniciando git...
if exist .git (
    echo    Eliminando .git anterior...
    rmdir /s /q .git 2>nul
)
git init

echo 2. Configurando git...
git config core.autocrlf false
git config user.name "Giancarlo Molina"
git config user.email "giancarlomolina@gmail.com"

echo 3. Agregando archivos...
git add README.md docs/index.html docs/*.md docs/kit/*.md .github/workflows/validate.yml .github/ISSUE_TEMPLATE/semestral-update.yml .gitattributes

echo 4. Commitando...
git commit -m "docs: v2.0 - Landing page y documento maestro 2027 + kit 6 piezas"

echo 5. Conectando con GitHub...
git remote add origin https://github.com/gmolina75/ia-pymes-latam.git

echo 6. Creando branch main y push...
git branch -M main
git push -u origin main

echo.
echo ============================================
echo   LISTO. Ahora habilita GitHub Pages:
echo   https://github.com/gmolina75/ia-pymes-latam/settings/pages
echo   Source: main / Folder: /docs
echo   URL: https://gmolina75.github.io/ia-pymes-latam/
echo ============================================
echo.
pause