# Mini-projet : WordPress dockerisé (architecture LAMP)

**ISG Tunis — Dr. BAATI**

Déploiement de WordPress avec Docker Compose : **Nginx** (serveur web), **PHP 8.2-FPM + WordPress** et **MariaDB 11.4**, chacun dans un conteneur construit à partir de sa propre image (`isg/wp-nginx`, `isg/wp-php-fpm`, `isg/wp-mariadb`).

Réseau dédié : `wp_network`. Volumes persistants : `wp_db_data` (base) et `wp_files` (fichiers WordPress).

> La documentation détaillée est dans le rapport Word.

## Lancer le projet (PowerShell, Windows)

```powershell
Copy-Item .env.example .env                    # puis modifier les mots de passe
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\01-deploy.ps1
```

Ouvrir **http://localhost:8000** et terminer l'installation de WordPress.

## Scripts

| Script | Rôle |
|---|---|
| `scripts/01-deploy.ps1` | Construit les images et démarre les services |
| `scripts/02-test-persistance.ps1` | Vérifie que les données de la base survivent à `down` / `up` |
| `scripts/03-inspection.ps1` | Affiche conteneurs, volumes, réseau, images et port |

## Commandes utiles

```powershell
docker compose ps          # état des conteneurs
docker compose logs -f     # journaux
docker compose down        # arrêt (données conservées)
docker compose down -v     # arrêt + SUPPRESSION des volumes (perte des données)
```

## Structure

```text
projet1-wordpress-lamp/
├── .env.example
├── docker-compose.yml
├── db/             Dockerfile, custom.cnf
├── php-wordpress/  Dockerfile, php-custom.ini, wp-config.php, docker-entrypoint.sh
├── web/            Dockerfile, nginx.conf
└── scripts/        01-deploy.ps1, 02-test-persistance.ps1, 03-inspection.ps1
```

## Dépannage rapide

- **Port 8000 occupé** : changer `WEB_PORT` dans `.env`, puis `docker compose up -d`.
- **Erreur 502** : `docker compose logs wordpress web`.
- **Mot de passe modifié sans effet** : MariaDB ne lit `.env` qu'à la première création du volume `wp_db_data`.

> Le fichier `.env` (secrets) n'est pas livré : seul `.env.example` l'est.
## Project report

See the PDF report in [`docs/`](docs/).

## Contributors

Academic group project developed by:
- Takwa Kbaier
- Eya Feki
- Fatma Ben Hamouda
- Sywar Ajbouni
