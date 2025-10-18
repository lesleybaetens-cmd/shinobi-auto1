#!/bin/bash
# Shinobi automatische installatie (main + child)
set -e

MAIN_IP="10.0.0.254"
SELF_IP=$(hostname -I | awk '{print $1}')
INSTALLER_URL="https://git.io/JYf2X"

echo "🚀 Start automatische Shinobi-installatie..."
echo "📡 Gedetecteerd IP: $SELF_IP"

# Installeer Shinobi (officiële installer)
curl -sSL ${INSTALLER_URL} | sudo bash

sleep 3
sudo systemctl stop shinobi || true

if [ "$SELF_IP" = "$MAIN_IP" ]; then
    echo "🟢 Dit is de MAIN server ($MAIN_IP)"
    sudo sed -i 's/"is_master":.*/"is_master": true,/' /opt/shinobi/conf.json
    echo "✅ Shinobi main ingesteld."
else
    echo "🔵 Dit is een CHILD node"
    sudo sed -i 's/"is_master":.*/"is_master": false,/' /opt/shinobi/conf.json
    sudo sed -i '/"is_master": false,/a \  "master_host": "'"$MAIN_IP"'",' /opt/shinobi/conf.json
    echo "✅ Shinobi child gekoppeld aan $MAIN_IP"
fi

sudo systemctl start shinobi
echo "🎉 Installatie voltooid!"
echo "➡️  Open http://$SELF_IP:8080 voor deze node"
if [ "$SELF_IP" != "$MAIN_IP" ]; then
    echo "➡️  Deze node synchroniseert met main server $MAIN_IP"
fi
