# Beatrix Portfolio — Design Reference (dari gambar)

Sumber: screenshot full-page landing (`image.png`), 786 × 1866 px (tampilan).
Dokumen ini jadi acuan kalau file Figma tidak bisa diakses lagi.

---

## 1. Struktur halaman (atas ke bawah)

1. **Navbar** — logo kiri, menu + ikon kanan.
2. **Hero** — judul + paragraf.
3. **Case study unggulan** (3 kartu, format gambar kiri / teks kanan):
   Alibaba.com → Savicore → Parabled
4. **Other Projects** — 2 kartu berdampingan (grid 2 kolom):
   BrightWaste → Grocery Go
5. **Trusted by** — judul + paragraf + deretan logo.

Tidak ada footer di gambar (footer mengikuti kode yang ada).

---

## 2. Grid & jarak

| Elemen | Nilai |
|---|---|
| Kolom konten | `max-w-[80rem]` (1280px), padding kiri-kanan `lg:px-[7.5rem]` (120px) |
| Kartu case study | tinggi tetap `lg:h-[30rem]` (480px), gambar `lg:w-[35.5rem]` (568px) × 480px |
| Jarak antar kartu | terasa ± 100–120px (dari gambar), konsisten |
| Judul section | di tengah, jarak ± 48–64px ke konten di bawahnya |
| Kartu Other Projects | 2 kolom, gap ± 32px, lebar tiap kartu ± 50% |

---

## 3. Tipografi

| Peran | Font | Ukuran / gaya |
|---|---|---|
| Logo | serif italic | ± 22px, hitam |
| Menu | sans | ± 14px, item aktif biru |
| H1 hero | **Playfair Display** | ± 64px, `Beatrix` berwarna aksen |
| Paragraf hero | sans | ± 18–20px, **semibold**, rata tengah, lebar ± 700px |
| Judul kartu | **Playfair Display** | ± 32–40px, bold |
| Sub-judul tebal kartu | **Playfair Display** | ± 20px, bold |
| Meta kartu | **Playfair Display** | ± 20px, regular, tidak miring |
| Deskripsi kartu | sans | ± 20px, *italic* |
| CTA | **Playfair Display** | ± 20px, semibold, underline, warna aksen |

Aturan: **serif untuk judul/meta, sans untuk paragraf & deskripsi.**

---

## 4. Warna

| Token | Nilai | Dipakai untuk |
|---|---|---|
| Aksen | `#2f0bff` | kata di H1, CTA, meta Other Projects, hover menu |
| Teks | `#020202` | seluruh teks |
| Latar | putih | halaman |
| Netral lain | `#0a0614`, `#323232`, `#fefefe` | teks sekunder |

Tidak ada warna merah/biru lain — semua aksen memakai `#2f0bff`.

---

## 5. Komponen

### Navbar
- Kiri: logo `beatrixcdn` (serif italic).
- Kanan: `Work` · `About` · `My Process` · `Achievement`, lalu ikon LinkedIn dan email.
- Item halaman aktif berwarna `#2f0bff`.

### Hero
- H1: `Hey, I'm Beatrix!` — "Beatrix" aksen.
- Paragraf semibold rata tengah, dua frasa ditebalkan (`Alibaba Group`, `2.49% lift in purchase conversion`).

### Kartu case study (unggulan)
- Gambar kiri 568×480 (`object-contain`, `shrink-0` supaya tidak menyusut), teks kanan.
- Urutan teks: judul → sub-judul tebal → meta → deskripsi *italic* → `Read case study`.
- Hanya kartu yang halamannya ada yang boleh dijadikan link.

### Kartu Other Projects
- Gambar di atas (lebar penuh kartu), lalu meta ungu, judul serif bold, deskripsi *italic*, `Read case study`.
- Meta berada **di atas** judul — beda dari kartu unggulan.

### Trusted by
- Judul serif di tengah, paragraf pendukung, lalu satu baris logo (Alibaba Group, Savicore, Lucent) dan satu baris ikon.
- Logo pihak ketiga **tidak** diwarnai ulang mengikuti aksen.

---

## 6. Copy lengkap

**Hero**
> Senior Content Strategist & UX Writer (5+ yrs) specializing in multilingual content, data-driven localization and AI content systems. Previously at Alibaba Group, where I drove a 2.49% lift in purchase conversion for the Indonesian market.

**Alibaba.com** — B2B funnel purchase journey · App | UX Writing | Localization
> Navigate the B2B purchase journey for Indonesian business buyers to outperform global benchmarks by 2.49%.

**Savicore** — Web | Mobile | UX Design | UX Writing
> Create a seamless path from digital dashboard to esport group coaching for 250+ students monthly.

**Parabled** — First version of Savicore · Web | Mobile | UX Design | UX Writing
> Revamp the entire learning platform website to attract users and encourage them to register for our coaching plans.

**BrightWaste** — Web | UX Design | UX Writing
> A sustainable marketplace website that offers users the option to either sell used items or upcycle them.

**Grocery Go** — Mobile | UX Design | UX Writing
> An iOS shopping app that automatically scans items in a customer's offline grocery cart, successfully increased shop revenue by 25%.

**Trusted by**
> Through my collaborations with diverse teams, startups, and companies, I have successfully driven sales and performance growth.

---

## 7. Selisih dengan kondisi repo sekarang

- ✅ Hero, Alibaba, Savicore, Parabled, Other Projects, Trusted by — sudah mengikuti gambar.
- ❌ Menu **My Process** masih dikomentari di `Navbar.astro` (halaman `/my-process` belum ada).
- ❌ Halaman `/works/alibaba` dan `/works/savicore` belum ada, jadi CTA-nya tampil tapi belum bisa diklik.

## 8. Aturan kalau Figma hilang

1. Ikuti dokumen ini, bukan tebakan.
2. Ukuran mengikuti tabel di bagian 2–3; jangan mengubah tinggi/lebar kartu tanpa alasan.
3. Semua aksen tetap `#2f0bff`; logo brand pihak ketiga tidak diubah warnanya.
4. Copy di bagian 6 dianggap final kecuali Rian bilang lain.