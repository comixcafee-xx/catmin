#!/usr/bin/env bash
# Pakai: ./update-tunnel.sh https://alamat-tunnel-baru
# Tanpa argumen: mengambil alamat trycloudflare terakhir dari ~/cloudflared.log
set -e
cd "$(dirname "$0")"
URL="$1"
if [ -z "$URL" ] && [ -f "$HOME/cloudflared.log" ]; then
  URL="$(grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' "$HOME/cloudflared.log" | tail -1)"
fi
if [ -z "$URL" ]; then
  echo "Pakai: ./update-tunnel.sh https://alamat-tunnel-baru"
  exit 1
fi
URL="${URL%/}"
printf '{\n  "servers": ["%s"]\n}\n' "$URL" > server.json
git add server.json
git commit -q -m "update tunnel" || echo "(tidak ada perubahan)"
git push -q
echo "Terkirim: $URL"
echo "Tunggu 1-2 menit sampai GitHub Pages selesai deploy, lalu buka ulang Catmin."
