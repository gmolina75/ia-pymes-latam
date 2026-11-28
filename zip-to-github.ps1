# ============================================
# Script: Subir contenido a GitHub sin git local
# Usa GitHub CLI o API para crear el repo con el contenido
# ============================================

param(
    [string]$Repo = "ia-pymes-latam",
    [string]$User = "gmolina75"
)

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Subir IA para Pymes a GitHub (sin git local)" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

Set-Location $PSScriptRoot

# Paso 1: Verificar que GitHub CLI está instalado
Write-Host "1. Verificando GitHub CLI..."
$gh = Get-Command gh -ErrorAction SilentlyContinue
if (-not $gh) {
    Write-Host "   [!] GitHub CLI no está instalado"
    Write-Host "   Descarga de: https://cli.github.com/"
    Write-Host ""
    Write-Host "   Alternativa: Usar la web de GitHub:"
    Write-Host "   https://github.com/gmolina75/ia-pymes-latam"
    Write-Host ""
    Write-Host "   1. Haz click en 'Add file' -> 'Upload files'"
    Write-Host "   2. Arrastra: README.md, docs/index.html, docs/*.md, docs/kit/*.md"
    Write-Host "   3. Commit directo"
    exit 1
}

Write-Host "   [OK] GitHub CLI encontrado" -ForegroundColor Green

# Paso 2: Crear zip del contenido (sin .git)
Write-Host "2. Creando archivo ZIP..."
$zipPath = "$PSScriptRoot\ia-pymes-content.zip"
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

$itemsToZip = @(
    "README.md",
    "docs/index.html",
    "docs/IA-para-Pymes-IA-Latam-2027-design.md",
    "docs/kit"
    "scripts/validate.sh",
    ".github/workflows/validate.yml"
    ".github/ISSUE_TEMPLATE/semestral-update.yml"
    ".gitattributes"
    "publish.bat",
    "publish.ps1"
)

Compress-Archive -Path $itemsToZip -DestinationPath $zipPath -ErrorAction Stop
Write-Host "   [OK] Creado: ia-pymes-content.zip" -ForegroundColor Green

# Paso 3: Abrir GitHub para upload manual si gh falla
Write-Host ""
Write-Host "3. Si GitHub CLI falla, sube manualmente:"
Write-Host "   - Ve a: https://github.com/gmolina75/ia-pymes-latam"
Write-Host "   - Haz click en 'Add file' -> 'Upload files'"
Write-Host "   - Arrastra el archivo ZIP creado"
Write-Host "   - O extre y sube archivos individuales"

Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  ZIP creado: $zipPath" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green