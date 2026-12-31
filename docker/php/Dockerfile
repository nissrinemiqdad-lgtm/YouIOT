FROM php:8.5-fpm-alpine

# Match www-data to the host user so files in ./app stay writable on both sides
ARG UID=1000
ARG GID=1000

RUN apk upgrade --no-cache \
    && apk add --no-cache libpq shadow \
    && apk add --no-cache --virtual .build-deps postgresql-dev \
    && docker-php-ext-install pdo_pgsql pgsql \
    && apk del .build-deps \
    && groupmod -o -g "$GID" www-data \
    && usermod -o -u "$UID" -g "$GID" www-data

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
COPY php.ini /usr/local/etc/php/conf.d/app.ini

WORKDIR /var/www/html
