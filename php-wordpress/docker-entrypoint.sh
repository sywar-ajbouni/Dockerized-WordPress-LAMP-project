#!/bin/sh
set -e
# Premier démarrage : le volume est vide -> on copie WordPress dedans
if [ ! -f /var/www/html/index.php ]; then
    echo ">> Initialisation de WordPress dans /var/www/html"
    cp -a /usr/src/wordpress/. /var/www/html/
fi
# wp-config.php toujours à jour (il lit ses valeurs dans les variables d'environnement)
cp /usr/src/wordpress/wp-config.php /var/www/html/wp-config.php
chown -R www-data:www-data /var/www/html
exec "$@"
