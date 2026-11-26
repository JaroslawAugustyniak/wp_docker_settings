ARG PHP_VERSION=8.2
FROM php:${PHP_VERSION}-fpm

# Podstawowe zależności
RUN apt-get update && apt-get install -y \
    libzip-dev \
    libgd-dev \
    libwebp-dev \
    libjpeg-dev \
    libpng-dev \
    libfreetype6-dev \
    zip \
    unzip \
    curl \
    gnupg \
    supervisor \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install \
    pdo_mysql \
    mysqli \
    zip \
    gd

# Rozszerzenie PHP do Redisa
RUN pecl install redis && docker-php-ext-enable redis

# (opcjonalnie, ale polecane)
RUN docker-php-ext-enable pdo_mysql mysqli

# Instalacja Node.js i npm
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# Kopiuj custom PHP configuration
COPY php.ini $PHP_INI_DIR/conf.d/custom.ini

# Ustawienie uprawnień dla www-data (bez zmiany właściciela)
# Uprawnienia 777/666 dla wp-content, aby zarówno jarek (host) i www-data (container) mogły pisać
RUN mkdir -p /var/www
