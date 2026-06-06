#!/bin/bash
set -euo pipefail

TARGET="$HOME/.local/share/omarchy/bin/omarchy-launch-webapp"
BACKUP="${TARGET}.bak"

# Create backup
cp -f "$TARGET" "$BACKUP"

# Write replacement launcher
cat > "$TARGET" <<'EOF'
#!/bin/bash

# omarchy:summary=Launch a URL as a web app in Ungoogled Chromium Flatpak
# omarchy:args=<url>

url="$1"

exec setsid uwsm-app -- \
    flatpak run io.github.ungoogled_software.ungoogled_chromium \
    --app="$url"
EOF

chmod +x "$TARGET"

echo "Backup created: $BACKUP"
echo "Updated launcher to ungoogle chrome"