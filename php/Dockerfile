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

# Ustawienie właściciela folderów dla www-data (recursive)
RUN find /var/www -type d -exec chmod 755 {} \; 2>/dev/null || true && \
    find /var/www -type f -exec chmod 644 {} \; 2>/dev/null || true && \
    chown -R www-data:www-data /var/www 2>/dev/null || true
