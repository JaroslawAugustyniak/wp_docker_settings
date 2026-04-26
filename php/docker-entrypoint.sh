#!/bin/sh

# Popraw uprawnienia dla www-data na zamontowanych folderach
for dir in /var/www/*/wp-content/plugins /var/www/*/wp-content/uploads; do
  if [ -d "$dir" ]; then
    chown -R www-data:www-data "$dir" 2>/dev/null || true
    chmod -R 755 "$dir" 2>/dev/null || true
  fi
done

# Upraw główne foldery www
chown -R www-data:www-data /var/www 2>/dev/null || true
find /var/www -type f -exec chmod 644 {} \; 2>/dev/null || true
find /var/www -type d -exec chmod 755 {} \; 2>/dev/null || true

# Uruchom php-fpm
exec php-fpm
