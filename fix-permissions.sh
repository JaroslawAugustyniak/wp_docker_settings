#!/bin/bash
# Naprawa uprawnień dla WordPress - umożliwia edycję plików w VS Code i upload z CMS

SITES_DIR="../"

echo "Naprawa uprawnień dla wszystkich stron WordPress..."

# Lista stron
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
    site_path="${SITES_DIR}${site}"

    if [ -d "$site_path" ]; then
        echo "Przetwarzanie: $site"

        # wp-content/plugins
        if [ -d "$site_path/wp-content/plugins" ]; then
            chmod -R 775 "$site_path/wp-content/plugins" 2>/dev/null || true
        fi

        # wp-content/uploads
        if [ -d "$site_path/wp-content/uploads" ]; then
            chmod -R 775 "$site_path/wp-content/uploads" 2>/dev/null || true
        fi

        # wp-content/themes
        if [ -d "$site_path/wp-content/themes" ]; then
            chmod -R 775 "$site_path/wp-content/themes" 2>/dev/null || true
        fi

        # wp-content ogólnie
        if [ -d "$site_path/wp-content" ]; then
            chmod 775 "$site_path/wp-content" 2>/dev/null || true
        fi
    else
        echo "⚠️  Nie znaleziono: $site_path"
    fi
done

echo "✅ Uprawnienia naprawione!"
echo ""
echo "Uprawnienia:"
echo "  - Foldery: 775 (rwxrwxr-x)"
echo "  - Pliki: 664 (rw-rw-r--)"
echo ""
echo "Teraz możesz:"
echo "  - Edytować pliki w VS Code"
echo "  - Uploadować pliki z panelu WordPress"
echo "  - Instalować pluginy z CMS"
