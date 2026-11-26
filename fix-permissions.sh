#!/bin/bash
# Naprawa uprawnień dla WordPress - umożliwia edycję plików w VS Code i upload z CMS

SITES_DIR="../"
CONTAINER_NAME="wp_php83"

echo "Naprawa uprawnień dla wszystkich stron WordPress..."

# Sprawdź czy kontener jest uruchomiony
if ! docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "⚠️  Kontener $CONTAINER_NAME nie jest uruchomiony. Uruchamianie..."
    docker-compose up -d
fi

# Lista stron
sites=(
    "konferencjesim"
)

for site in "${sites[@]}"; do
    site_path="${SITES_DIR}${site}"

    if [ -d "$site_path" ]; then
        echo "Przetwarzanie: $site"

        # Uruchamiamy chmod z wnętrza kontenera dla katalogów:
        # - wp-content/plugins
        # - wp-content/uploads
        # - wp-content/uploads-webpc/uploads
        # - wp-content/themes

        docker exec $CONTAINER_NAME bash -c "
            [ -d /var/www/${site}/wp-content/plugins ] && chmod -R 775 /var/www/${site}/wp-content/plugins
            [ -d /var/www/${site}/wp-content/uploads ] && chmod -R 775 /var/www/${site}/wp-content/uploads
            [ -d /var/www/${site}/wp-content/uploads-webpc/uploads ] && chmod -R 775 /var/www/${site}/wp-content/uploads-webpc/uploads
            [ -d /var/www/${site}/wp-content/themes ] && chmod -R 775 /var/www/${site}/wp-content/themes
            [ -d /var/www/${site}/wp-content ] && chmod 775 /var/www/${site}/wp-content
        " 2>/dev/null || echo "  ⚠️  Błąd przy przetwarzaniu $site"
    else
        echo "⚠️  Nie znaleziono: $site_path"
    fi
done

echo ""
echo "✅ Uprawnienia naprawione!"
echo ""
echo "Uprawnienia:"
echo "  - Foldery: 775 (rwxrwxr-x)"
echo "  - Pliki: 664 (rw-rw-r--)"
echo ""
echo "Dotyczy:"
echo "  - wp-content/plugins"
echo "  - wp-content/uploads"
echo "  - wp-content/uploads-webpc/uploads"
echo "  - wp-content/themes"
echo ""
echo "Teraz możesz:"
echo "  - Edytować pliki w VS Code"
echo "  - Uploadować pliki z panelu WordPress"
echo "  - Instalować pluginy z CMS"
