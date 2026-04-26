FROM php:8.2-fpm

# Podstawowe zależności
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    unzip \
    curl \
    gnupg \
    supervisor \
    && docker-php-ext-install \
    pdo_mysql \
    mysqli \
    zip

# (opcjonalnie, ale polecane)
RUN docker-php-ext-enable pdo_mysql mysqli

# Instalacja Node.js i npm
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# Ustawienie uprawnień dla www-data (bez zmiany właściciela)
# Uprawnienia 777/666 dla wp-content, aby zarówno jarek (host) i www-data (container) mogły pisać
RUN mkdir -p /var/www
