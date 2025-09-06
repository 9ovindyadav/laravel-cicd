# PHP libraries
FROM composer:latest AS composer_build
WORKDIR /var/www
COPY ./laravel-app .
RUN composer install --ignore-platform-reqs --no-scripts

# JS Build
FROM node:latest AS node_build
WORKDIR /var/www
COPY ./laravel-app .
RUN npm install 
RUN npm run build

# Base image
FROM php:8.2-fpm-bullseye AS base
WORKDIR /var/www

RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    cron \
    zip \
    unzip \
    git \
    libonig-dev \
    libxml2-dev \
    libbz2-dev \
    libcurl4-openssl-dev \
    libsqlite3-dev \
    libmcrypt-dev \
    libintl-perl \
    libxslt1-dev \
    libzip-dev \
    libc-client-dev \
    libkrb5-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install \
        gd \
        pdo \
        pdo_mysql \
        mysqli \
        pdo_sqlite \
        zip \
        curl \
        intl \
        bz2 \
        exif \
        gettext \
        mbstring \
        xml \
        xsl \
        soap \
        sockets \
        opcache \
        pcntl

RUN rm -rf /var/lib/apt/lists/*

# Enable PHP extensions
RUN pecl install redis mcrypt xdebug \
    && docker-php-ext-enable redis mcrypt xdebug

# Fix for IMAP Kerberos & SSL support
RUN docker-php-ext-configure imap --with-kerberos --with-imap-ssl \
    && docker-php-ext-install imap

# Prod stage
FROM base AS prod

COPY ./laravel-app .

COPY --from=node_build /var/www/public/build /var/www/public/build
COPY --from=composer_build /var/www/vendor /var/www/vendor

# Copy entrypoint script
COPY ./docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

CMD ["php-fpm"]