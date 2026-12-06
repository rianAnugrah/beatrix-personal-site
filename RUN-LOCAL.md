# Panduan Menjalankan Situs di Komputer Sendiri

Panduan ini untuk yang baru pertama kali: dari komputer kosong sampai situs bisa dibuka di browser. Tidak perlu paham coding.

Waktu yang dibutuhkan: sekitar 5-10 menit (paling lama saat pemasangan pertama).

---

## 1. Pasang dua aplikasi ini

| Aplikasi | Wajib? | Untuk apa | Link |
|---|---|---|---|
| **Node.js (versi LTS)** | Wajib | Mesin yang menjalankan situs | https://nodejs.org |
| **Git** | Opsional | Mengambil dan memperbarui kode | https://git-scm.com/downloads |

Saat memasang Node.js, cukup klik **Next** terus sampai selesai. Jangan ubah pilihan apa pun.

Kalau tidak mau pakai Git, Node.js saja sudah cukup (lihat langkah 2 cara unduh ZIP).

### Cek sudah terpasang atau belum

- **Windows:** buka **Command Prompt** (tombol Start → ketik `cmd` → Enter), lalu ketik:
  ```
  node -v
  ```
- **macOS:** buka **Terminal** (Launchpad → ketik `Terminal`), lalu ketik:
  ```
  node -v
  ```

Kalau muncul angka versi, misalnya `v22.11.0`, berarti sudah siap. Kalau muncul tulisan *not recognized* / *command not found*, ulangi pemasangan Node.js lalu **tutup dan buka lagi** jendela terminal.

Versi Node.js harus **18 atau lebih baru**. Skrip di bawah akan memberi tahu kalau versinya terlalu lama.

---

## 2. Ambil kode proyek

Pilih salah satu:

**A. Pakai Git (disarankan, mudah diperbarui nanti)**

Buka Command Prompt / Terminal, lalu:

```bash
git clone https://github.com/rianAnugrah/beatrix-personal-site.git
cd beatrix-personal-site
```

**B. Tanpa Git (unduh ZIP)**

1. Buka https://github.com/rianAnugrah/beatrix-personal-site
2. Klik tombol hijau **Code** → **Download ZIP**
3. Ekstrak ZIP-nya, misalnya ke `Dokumen\beatrix-personal-site`

> Catatan: kalau pakai ZIP, memperbarui ke versi terbaru berarti mengunduh ZIP baru lagi.

---

## 3. Jalankan dengan sekali klik

Skrip sudah disiapkan. Skrip ini otomatis mengecek Node.js, memasang kebutuhan proyek saat pertama kali, menyalakan server, lalu membuka browser.

| Sistem | File yang diklik |
|---|---|
| **Windows** | `start-local.bat` |
| **macOS** | `start-local.command` |
| **Linux** | `start-local.sh` |

### Windows

Klik dua kali **`start-local.bat`**.

Kalau muncul peringatan dari Windows ("Windows protected your PC"), klik **More info** → **Run anyway**.

### macOS

1. Klik dua kali **`start-local.command`**.
2. Kalau muncul *"cannot be opened because the developer cannot be verified"*: klik kanan file → **Open** → **Open** sekali lagi. Setelah itu klik dua kali seperti biasa.
3. Kalau masih ditolak, buka Terminal di folder proyek lalu jalankan:
   ```bash
   chmod +x start-local.command start-local.sh
   ./start-local.command
   ```

### Linux

Buka Terminal di folder proyek, lalu:

```bash
chmod +x start-local.sh
./start-local.sh
```

### Yang akan terjadi

1. Jendela hitam (terminal) terbuka dan menampilkan proses.
2. Saat pertama kali, muncul **"Memasang dependency"** - tunggu 1-3 menit, jangan ditutup.
3. Setelah muncul tulisan `astro ready` dan `Local http://localhost:4321/`, browser terbuka otomatis.
4. Kalau browser tidak terbuka sendiri, buka manual: **http://localhost:4321**

> Penting: alamat yang dibuka adalah **localhost:4321**, bukan `beatrixcdn.vercel.app`. Yang localhost itu versi di komputer sendiri, yang vercel itu situs yang sudah online.

### Cara berhenti

Tutup jendela terminal, atau klik di jendela itu lalu tekan **Ctrl + C** (macOS juga Ctrl + C, bukan Cmd + Q).

---

## 4. Cara manual (kalau skrip tidak dipakai)

Dari dalam folder proyek:

```bash
npm install     # sekali saja, saat pertama kali
npm run dev     # menyalakan server
```

Lalu buka http://localhost:4321

Perintah lain yang berguna:

```bash
npm run build     # membuat versi siap online di folder dist/
npm run preview   # mengecek hasil build seperti versi online
```

---

## 5. Memperbarui ke versi terbaru

```bash
git pull
npm install     # hanya kalau ada pemberitahuan dependency berubah
```

Lalu jalankan skrip lagi.

---

## 6. Kalau ada masalah

| Gejala | Artinya | Solusi |
|---|---|---|
| `'node' is not recognized` / `node: command not found` | Node.js belum terpasang atau terminal belum di-restart | Pasang Node.js LTS, tutup lalu buka terminal |
| `npm.ps1 cannot be loaded because running scripts is disabled` (muncul hanya di PowerShell) | Kebijakan Windows memblokir skrip PowerShell | Klik dua kali `start-local.bat` (tidak lewat PowerShell), atau jalankan `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` di PowerShell |
| `npm install` gagal di tengah jalan | Koneksi internet terputus atau paket gagal diunduh | Jalankan ulang, atau hapus folder `node_modules` lalu ulangi |
| `sharp` gagal dipasang | Paket pengolah gambar butuh komponen sistem | Di macOS/Linux coba `npm install --force`; di Windows pastikan Node.js 18+ lalu ulangi |
| Port 4321 sudah dipakai | Aplikasi lain memakai port yang sama | Astro otomatis pindah ke 4322 - lihat alamat `Local` di terminal, buka alamat itu |
| Halaman terbuka tapi isinya versi lama / kosong | Browser membuka alamat yang salah atau cache lama | Pastikan URL `http://localhost:4321`, tekan Ctrl+Shift+R |
| Teks terminal berhenti di "watching for file changes" | Itu normal - server sedang jalan | Biarkan, buka browsernya |

---

## 7. Isi folder proyek (sekadar tahu)

| Folder / file | Isi |
|---|---|
| `src/pages/` | Semua halaman: `index.astro` (Home), `about.astro`, `achievement.astro`, `works/` (studi kasus) |
| `src/components/` | Potongan tampilan yang dipakai berulang (navbar, footer, kartu, dsb.) |
| `src/assets/` | Gambar dan video sumber |
| `public/` | File statis (favicon, robots.txt) |
| `astro.config.mjs` | Pengaturan situs |
| `tailwind.config.mjs` | Pengaturan warna dan gaya |

---

## 8. Catatan

- Folder `node_modules` dan `dist` tidak perlu di-commit; keduanya dibuat ulang oleh `npm install` dan `npm run build`.
- Situs online otomatis diperbarui setiap kali ada push ke branch `main` (Vercel).
- Jangan mengubah apa pun di folder `dist/` secara manual - folder itu hasil build dan akan tertimpa.