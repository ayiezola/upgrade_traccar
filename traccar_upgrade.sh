#!/bin/bash

# ============================================
# Traccar Auto Upgrade Script for Ubuntu
# ============================================

VERSION="6.10.0"   # <<< Change this if newer version is available
FILE="traccar-linux-64-${VERSION}.zip"
URL="https://github.com/traccar/traccar/releases/download/v${VERSION}/${FILE}"

echo "=== Traccar Upgrade Script ==="
echo "Upgrading to version $VERSION"
echo

# 1. Stop Traccar
echo "[1/7] Stopping Traccar..."
sudo systemctl stop traccar

# 2. Backup configuration
echo "[2/7] Backing up configuration..."
sudo cp /opt/traccar/conf/traccar.xml /opt/traccar/conf/traccar.xml.bak

# 3. Backup database (H2)
if [ -f /opt/traccar/data/database.mv.db ]; then
    echo "[3/7] Backing up H2 database..."
    sudo cp /opt/traccar/data/database.mv.db /opt/traccar/data/database.mv.db.bak
else
    echo "[3/7] No H2 database found. Skipping..."
fi

# 4. Download installer
echo "[4/7] Downloading Traccar installer..."
wget -O "$FILE" "$URL"

# 5. Extract installer
echo "[5/7] Extracting installer..."
unzip -o "$FILE"

# 6. Run installer (upgrade)
echo "[6/7] Running Traccar installer..."
sudo ./traccar.run

# 7. Start Traccar
echo "[7/7] Starting Traccar..."
sudo systemctl start traccar

echo
echo "=== Upgrade complete! ==="
sudo systemctl status traccar --no-pager
