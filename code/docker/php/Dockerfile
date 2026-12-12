FROM php:8.4-fpm
RUN --mount=from=composer:2,source=/usr/bin/composer,target=/tmp/composer \
    cp /tmp/composer /usr/bin/composer \
    && apt-get update && apt-get install -y --no-install-recommends unzip \
    && docker-php-ext-install pdo_mysql \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /var/www/html
