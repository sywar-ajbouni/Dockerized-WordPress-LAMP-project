
# Test de persistance des donnees MariaDB

$ErrorActionPreference = "Stop"

# Revenir a la racine du projet
Set-Location (Join-Path $PSScriptRoot "..")

Write-Host "===== TEST DE PERSISTANCE =====" -ForegroundColor Cyan

# Lire les informations de connexion depuis .env
$envContent = Get-Content ".env"

foreach ($line in $envContent) {
    if ($line -match '^\s*MYSQL_USER=(.*)$') {
        $dbUser = $Matches[1].Trim().Trim('"').Trim("'")
    }
    if ($line -match '^\s*MYSQL_DATABASE=(.*)$') {
        $dbName = $Matches[1].Trim().Trim('"').Trim("'")
    }
    if ($line -match '^\s*MYSQL_PASSWORD=(.*)$') {
        $dbPassword = $Matches[1].Trim().Trim('"').Trim("'")
    }
}

if (-not $dbUser -or -not $dbName -or -not $dbPassword) {
    throw "MYSQL_USER, MYSQL_DATABASE ou MYSQL_PASSWORD manque dans .env"
}

# Creer une table et inserer une donnee temoin
Write-Host "`n1. Insertion de la donnee temoin..." -ForegroundColor Yellow

$sql = @"
CREATE TABLE IF NOT EXISTS test_persist (
    id INT PRIMARY KEY,
    note VARCHAR(100) NOT NULL
);
INSERT INTO test_persist (id, note)
VALUES (1, 'Donnee conservee apres recreation')
ON DUPLICATE KEY UPDATE note = VALUES(note);
"@

$sql | docker exec -i -e "MYSQL_PWD=$dbPassword" wp_db mariadb --user="$dbUser" "$dbName"

if ($LASTEXITCODE -ne 0) {
    throw "Impossible d'inserer la donnee dans MariaDB."
}

Write-Host "Donnee temoin inseree." -ForegroundColor Green

# Arreter et supprimer les conteneurs sans supprimer les volumes
Write-Host "`n2. Suppression des conteneurs..." -ForegroundColor Yellow

docker compose down
if ($LASTEXITCODE -ne 0) { throw "Erreur pendant docker compose down." }

# Recreer les conteneurs
Write-Host "`n3. Recreation des conteneurs..." -ForegroundColor Yellow

docker compose up -d
if ($LASTEXITCODE -ne 0) { throw "Erreur pendant docker compose up." }

# Attendre que MariaDB soit prete
Write-Host "`n4. Attente de MariaDB..." -ForegroundColor Yellow

$deadline = (Get-Date).AddSeconds(120)
do {
    Start-Sleep -Seconds 2
    $status = docker inspect -f '{{.State.Health.Status}}' wp_db 2>$null
} while ($status -ne "healthy" -and (Get-Date) -lt $deadline)

if ($status -ne "healthy") {
    docker compose logs db
    throw "MariaDB n'est pas devenue healthy dans le delai prevu."
}

# Verifier la presence de la donnee apres recreation
Write-Host "`n5. Verification de la donnee..." -ForegroundColor Yellow

$result = "SELECT note FROM test_persist WHERE id = 1;" |
    docker exec -i -e "MYSQL_PWD=$dbPassword" wp_db mariadb --user="$dbUser" "$dbName" --batch --skip-column-names

if ($LASTEXITCODE -ne 0) {
    throw "Erreur pendant la verification."
}

if ($result -eq "Donnee conservee apres recreation") {
    Write-Host "SUCCES : la donnee existe toujours !" -ForegroundColor Green
} else {
    throw "ECHEC : la donnee temoin est introuvable."
}

Write-Host "`n===== TEST TERMINE =====" -ForegroundColor Cyan
Write-Host "Les donnees MariaDB ont ete conservees." -ForegroundColor Green
