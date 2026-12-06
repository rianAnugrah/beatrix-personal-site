@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Beatrix Portfolio - Local Server
color 0F

echo.
echo  ============================================
echo   Beatrix Portfolio - Jalankan di komputer
echo  ============================================
echo.

rem ---- 1. Cek Node.js ----
where node >nul 2>nul
if errorlevel 1 (
  echo  [X] Node.js belum terpasang.
  echo.
  echo      Install dulu versi LTS dari https://nodejs.org
  echo      Setelah selesai, tutup jendela ini dan klik dua kali file ini lagi.
  echo.
  start "" "https://nodejs.org/en/download"
  pause
  exit /b 1
)

rem ---- 2. Cek versi Node minimal 18 ----
for /f "tokens=1 delims=." %%v in ('node -v') do set "NODE_MAJOR=%%v"
set "NODE_MAJOR=%NODE_MAJOR:v=%"
if %NODE_MAJOR% LSS 18 (
  echo  [X] Node.js yang terpasang terlalu lama: v%NODE_MAJOR%
  echo      Butuh Node.js 18 atau lebih baru. Install versi LTS dari https://nodejs.org
  echo.
  start "" "https://nodejs.org/en/download"
  pause
  exit /b 1
)

echo  [OK] Node.js v%NODE_MAJOR% ditemukan.

rem ---- 3. Install dependency kalau belum ada ----
if not exist "node_modules" (
  echo.
  echo  Memasang dependency pertama kali. Ini bisa 1-3 menit...
  echo.
  call npm install
  if errorlevel 1 (
    echo.
    echo  [X] Gagal memasang dependency.
    echo      Cek koneksi internet, lalu jalankan file ini lagi.
    pause
    exit /b 1
  )
)

rem ---- 4. Buka browser setelah server siap ----
echo.
echo  Server akan jalan di http://localhost:4321
echo  Kalau port 4321 dipakai, cek alamat "Local" di bawah.
echo  Tutup jendela ini atau tekan Ctrl+C untuk berhenti.
echo.
start "" cmd /c "timeout /t 5 >nul & start http://localhost:4321"

call npm run dev

echo.
echo  Server berhenti.
pause