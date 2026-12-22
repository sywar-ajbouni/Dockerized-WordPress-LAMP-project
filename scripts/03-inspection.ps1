
# Inspection de l'architecture Docker WordPress

$ErrorActionPreference = "Stop"

# Revenir a la racine du projet
Set-Location (Join-Path $PSScriptRoot "..")

Write-Host "===== INSPECTION DU PROJET WORDPRESS =====" -ForegroundColor Cyan

# 1. Etat des conteneurs
Write-Host "`n1. ETAT DES CONTENEURS" -ForegroundColor Yellow
docker compose ps
if ($LASTEXITCODE -ne 0) {
    throw "Erreur lors de l'inspection des conteneurs."
}

# 2. Volumes Docker
Write-Host "`n2. VOLUMES DOCKER" -ForegroundColor Yellow
docker volume ls --filter "name=wp_"
if ($LASTEXITCODE -ne 0) {
    throw "Erreur lors de l'inspection des volumes."
}

# 3. Details des volumes
Write-Host "`n3. DETAILS DES VOLUMES" -ForegroundColor Yellow
docker volume inspect wp_db_data wp_files
if ($LASTEXITCODE -ne 0) {
    throw "Erreur lors de l'inspection des volumes."
}

# 4. Reseau Docker
Write-Host "`n4. RESEAU DOCKER" -ForegroundColor Yellow
docker network inspect wp_network
if ($LASTEXITCODE -ne 0) {
    throw "Erreur lors de l'inspection du reseau."
}

# 5. Images personnalisees
Write-Host "`n5. IMAGES PERSONNALISEES" -ForegroundColor Yellow
docker images isg/wp-*
if ($LASTEXITCODE -ne 0) {
    throw "Erreur lors de l'inspection des images."
}

# 6. Ports utilises
Write-Host "`n6. PORTS DES CONTENEURS" -ForegroundColor Yellow
docker compose port web 80
if ($LASTEXITCODE -ne 0) {
    throw "Erreur lors de la verification du port."
}

Write-Host "`n===== INSPECTION TERMINEE =====" -ForegroundColor Green
