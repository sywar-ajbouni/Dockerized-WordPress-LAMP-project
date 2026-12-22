
# Déploiement WordPress avec Docker Compose

$ErrorActionPreference = "Stop"

# Retourner à la racine du projet
Set-Location (Join-Path $PSScriptRoot "..")

Write-Host "===== DEPLOIEMENT WORDPRESS LAMP =====" -ForegroundColor Cyan

# Vérifier Docker
docker --version
if ($LASTEXITCODE -ne 0) { throw "Docker n'est pas disponible." }

docker compose version
if ($LASTEXITCODE -ne 0) { throw "Docker Compose n'est pas disponible." }

# Construire les images personnalisees
Write-Host "`n===== CONSTRUCTION DES IMAGES =====" -ForegroundColor Yellow
docker compose build
if ($LASTEXITCODE -ne 0) { throw "Erreur pendant la construction." }

# Démarrer les services
Write-Host "`n===== DEMARRAGE DES SERVICES =====" -ForegroundColor Yellow
docker compose up -d
if ($LASTEXITCODE -ne 0) { throw "Erreur pendant le démarrage." }

# Afficher l'état des conteneurs
Write-Host "`n===== ETAT DES CONTENEURS =====" -ForegroundColor Green
docker compose ps

Write-Host "`nWordPress : http://localhost:8000" -ForegroundColor Cyan
Write-Host "===== DEPLOIEMENT TERMINE =====" -ForegroundColor Green
