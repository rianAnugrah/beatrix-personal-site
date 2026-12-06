#!/usr/bin/env bash
# Beatrix Portfolio - jalankan situs di komputer (macOS / Linux)
set -u

cd "$(dirname "$0")" || exit 1

echo
echo " ============================================"
echo "  Beatrix Portfolio - Jalankan di komputer"
echo " ============================================"
echo

open_url() {
  if command -v open >/dev/null 2>&1; then
    open "$1" >/dev/null 2>&1 || true
  elif command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$1" >/dev/null 2>&1 || true
  fi
}

pause_exit() {
  echo
  read -r -p "Tekan Enter untuk menutup..." _ || true
  exit "${1:-0}"
}

# ---- 1. Cek Node.js ----
if ! command -v node >/dev/null 2>&1; then
  echo " [X] Node.js belum terpasang."
  echo
  echo "     Install dulu versi LTS dari https://nodejs.org"
  echo "     Setelah selesai, tutup jendela ini dan jalankan file ini lagi."
  echo
  open_url "https://nodejs.org/en/download"
  pause_exit 1
fi

# ---- 2. Cek versi Node minimal 18 ----
NODE_MAJOR="$(node -v | sed 's/^v//' | cut -d. -f1)"
if [ "${NODE_MAJOR:-0}" -lt 18 ]; then
  echo " [X] Node.js yang terpasang terlalu lama: v$NODE_MAJOR"
  echo "     Butuh Node.js 18 atau lebih baru. Install versi LTS dari https://nodejs.org"
  echo
  open_url "https://nodejs.org/en/download"
  pause_exit 1
fi

echo " [OK] Node.js v$NODE_MAJOR ditemukan."

# ---- 3. Install dependency kalau belum ada ----
if [ ! -d node_modules ]; then
  echo
  echo " Memasang dependency pertama kali. Ini bisa 1-3 menit..."
  echo
  if ! npm install; then
    echo
    echo " [X] Gagal memasang dependency."
    echo "     Cek koneksi internet, lalu jalankan file ini lagi."
    pause_exit 1
  fi
fi

# ---- 4. Buka browser setelah server siap ----
echo
echo " Server akan jalan di http://localhost:4321"
echo " Kalau port 4321 dipakai, cek alamat 'Local' di bawah."
echo " Tekan Ctrl+C untuk berhenti."
echo
( sleep 5; open_url "http://localhost:4321" ) &

npm run dev

echo
echo " Server berhenti."