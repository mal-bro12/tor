#!/usr/bin/env bash
set -e

echo "==> Updating packages..."
sudo apt-get update && sudo apt-get upgrade -y
sudo apt-get install -y curl fuse3 git

if ! command -v docker &>/dev/null; then
  echo "==> Installing Docker..."
  curl -fsSL https://get.docker.com | sh
  sudo usermod -aG docker "$USER"
  echo "NOTE: Log out and back in, then run: docker compose up -d"
else
  echo "==> Docker $(docker --version)"
fi

grep -q "^user_allow_other" /etc/fuse.conf 2>/dev/null || echo "user_allow_other" | sudo tee -a /etc/fuse.conf

sudo mkdir -p /mnt/media /mnt/downloads
sudo chown -R "$USER:$USER" /mnt/media /mnt/downloads

echo ""
echo "Get your API key from: https://real-debrid.com/apitoken"
read -rp "Paste your RD API key: " RD_KEY
[ -n "$RD_KEY" ] && sed -i "s/YOUR_REAL_DEBRID_API_KEY/$RD_KEY/" zurg/config.yml

read -rp "Your timezone (e.g. America/New_York): " TZ_INPUT
[ -n "$TZ_INPUT" ] && sed -i "s|America/New_York|$TZ_INPUT|g" .env

PI_IP=$(hostname -I | awk '{print $1}')
echo ""
echo "Done! Run: docker compose up -d"
echo ""
echo "  Radarr   -> http://$PI_IP:7878"
echo "  Sonarr   -> http://$PI_IP:8989"
echo "  Prowlarr -> http://$PI_IP:9696"
echo "  qBit     -> http://$PI_IP:8080"
echo "  Jellyfin -> http://$PI_IP:8096"
