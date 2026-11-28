# ============================================
# Script de publicacion - IA para Pymes LATAM
# Ejecutar PowerShell como Administrador
# ============================================

param(
    [string]$Repo = "ia-pymes-latam",
    [string]$User = "gmolina75"
)

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Publicar IA para Pymes en GitHub" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

Set-Location $PSScriptRoot

# 1. Verificar si .git existe y está corrupto
$gitPath = Join-Path $PSScriptRoot ".git"
$hasGit = Test-Path $gitPath

if ($hasGit) {
    Write-Host "1. [!] Hay .git existente - se recreará"
    try {
        Remove-Item $gitPath -Recurse -Force -ErrorAction Stop
        Write-Host "   [OK] .git eliminado"
    } catch {
        Write-Host "   [ERROR] No se pudo eliminar .git: $($_.Exception.Message)"
        Write-Host "   Solución: Cierra el Explorer y vuelve a ejecutar"
        exit 1
    }
}

# 2. Inicializar git
Write-Host "2. Inicializando git..."
git init

# 3. Configurar
Write-Host "3. Configurando git..."
git config core.autocrlf false
git config user.name "Giancarlo Molina"
git config user.email "giancarlomolina@gmail.com"

# 4. Aggregar archivos
Write-Host "4. Agregando archivos..."
git add README.md docs/index.html docs/*.md docs/kit/*.md .github/workflows/validate.yml .github/ISSUE_TEMPLATE/semestral-update.yml .gitattributes

# 5. Commit
Write-Host "5. Commitando..."
git commit -m "docs: v2.0 - Landing page y documento maestro 2027 + kit 6 piezas"

# 6. Conectar remoto
Write-Host "6. Conectando con GitHub..."
git remote add origin "https://github.com/$User/$Repo.git"

# 7. Branch y push
Write-Host "7. Creando branch main y push..."
git branch -M main
git push -u origin main

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  LISTO. Ahora habilita GitHub Pages:" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
Write-Host "  URL del repo: https://github.com/$User/$Repo"
Write-Host "  GitHub Pages: Settings > Pages > Branch: main / Folder: /docs"
Write-Host "  URL final:   https://$User.github.io/$Repo/"
Write-Host ""
Write-Host "  PRESS ANY KEY to continue..."
$host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")