#!/bin/bash
# Init script - automatycznie zmienia właściciela i uprawnienia przy starcie

# Czekaj aż kontener PHP się uruchomi
sleep 2

cd "$(dirname "$0")"

echo "Inicjalizowanie uprawnień dla WordPress..."

sites=(
    "feniks"
    "inwenta"
    "agebreaker"
    "better"
    "workloggerlp"
    "xl24"
    "hagi"
    "smieci"
    "zajac"
    "portfolio-api"
)

for site in "${sites[@]}"; do
    echo "  - $site"

    # Zmień właściciela na jarek (UID 1000)
    docker exec wp_php chown -R 1000:1000 /var/www/$site 2>/dev/null || true

    # Zmień uprawnienia wp-content na 775
    docker exec wp_php chmod -R 775 /var/www/$site/wp-content 2>/dev/null || true

    # Zmień uprawnienia wp-config na 666
    docker exec wp_php chmod 666 /var/www/$site/wp-config.php 2>/dev/null || true
done

echo "✅ Inicjalizacja ukończona!"
echo ""
echo "Uprawnień:"
echo "  - Właściciel: jarek:jarek (1000:1000)"
echo "  - wp-content: 775 (rwxrwxr-x)"
echo "  - wp-config.php: 666 (rw-rw-rw-)"
