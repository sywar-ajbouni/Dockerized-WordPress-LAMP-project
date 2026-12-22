<?php
// Configuration WordPress lue depuis les variables d'environnement Docker
define('DB_NAME',     getenv('WORDPRESS_DB_NAME')     ?: 'wordpress');
define('DB_USER',     getenv('WORDPRESS_DB_USER')     ?: 'wp_user');
define('DB_PASSWORD', getenv('WORDPRESS_DB_PASSWORD') ?: '');
define('DB_HOST',     getenv('WORDPRESS_DB_HOST')     ?: 'db:3306');
define('DB_CHARSET',  'utf8mb4');
define('DB_COLLATE',  '');

// Clés de sécurité dérivées d'un seul secret (WORDPRESS_SALT)
$salt = getenv('WORDPRESS_SALT') ?: 'change-me';
foreach (['AUTH_KEY','SECURE_AUTH_KEY','LOGGED_IN_KEY','NONCE_KEY',
          'AUTH_SALT','SECURE_AUTH_SALT','LOGGED_IN_SALT','NONCE_SALT'] as $k) {
    define($k, hash('sha256', $k . $salt));
}

$table_prefix = 'wp_';
define('WP_DEBUG', false);

// Derrière un reverse proxy éventuel
if (!empty($_SERVER['HTTP_X_FORWARDED_PROTO']) && $_SERVER['HTTP_X_FORWARDED_PROTO'] === 'https') {
    $_SERVER['HTTPS'] = 'on';
}

if (!defined('ABSPATH')) {
    define('ABSPATH', __DIR__ . '/');
}
require_once ABSPATH . 'wp-settings.php';
