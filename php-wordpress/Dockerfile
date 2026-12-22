FROM php:8.2-fpm-bookworm
LABEL maintainer="ISG Tunis" description="PHP 8.2-FPM + WordPress"

# Extensions PHP nécessaires à WordPress
RUN apt-get update && apt-get install -y --no-install-recommends \
        libfreetype6-dev libjpeg62-turbo-dev libpng-dev libzip-dev libicu-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" mysqli gd zip intl exif bcmath opcache \
    && rm -rf /var/lib/apt/lists/*

COPY php-custom.ini /usr/local/etc/php/conf.d/zz-custom.ini

# Téléchargement de WordPress dans /usr/src (copié vers le volume au 1er démarrage)
ARG WP_URL=https://wordpress.org/latest.tar.gz
RUN curl -fsSL "$WP_URL" -o /tmp/wp.tar.gz \
    && tar -xzf /tmp/wp.tar.gz -C /usr/src \
    && rm /tmp/wp.tar.gz

COPY wp-config.php /usr/src/wordpress/wp-config.php
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

WORKDIR /var/www/html
EXPOSE 9000
ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["php-fpm"]
