# Buku Ajar Statistika untuk Perencanaan — Katalog L1 (Umbrella ICM)

Katalog ini adalah kontrak *umbrella* repositori: bentuk ICM, letak
produk dan *factory*, alur kerja, dan gerbang pemeriksaan manusia.
Katalog L0 di [`AGENTS.md`](AGENTS.md) merujuk ke berkas ini.

## Bentuk ICM: Umbrella Ringan + Peta Dampak

Repositori dikelola sebagai **Umbrella Ringan + Peta Dampak** untuk
target rilis Edisi Kuliah (Februari 2027). Satu *umbrella* menaungi
tiga alur kerja operasional dan satu peta dampak ringan, tanpa
memecah repositori menjadi puluhan kartu objek/proses.

Buku terbit dalam dua media dari satu sumber naskah:

- Web GitHub Pages di `docs/`;
- PDF cetak UNESCO 15,5 × 23 cm lewat Typst, tanpa LaTeX.

Ketetapan lintas media: naskah memakai *single-source* `.qmd` per bab
dengan lapisan adaptif, kode R tidak ditampilkan (`echo = FALSE`
secara global), dan sitasi/daftar pustaka memakai APA edisi ke-7
(`apa.csl`).

## Pengecualian Terdokumentasi: Factory vs Product

Lapisan *factory* ICM berada di `_tools/`, `_templates/`, `_typst/`,
`_tests/`, `_archive/`, `.agents/skills/`, `workflows/`, `ilustrasi/`,
dan `map/`. Aturan penulisan berada di `.agents/skills/` (L3) dan
dirujuk langsung oleh katalog ini tanpa digandakan.

Sebagai pengecualian terdokumentasi Invarian #5 (*Factory vs
Product*), berkas produk Quarto tetap berada di akar repositori:

- naskah: `*.qmd`, `index.qmd`, `90-lampiran-tabel-statistik.qmd`;
- konfigurasi dan filter: `_quarto.yml`, `_common.R`,
  `callout-buku.lua`, `style.css`, `referensi.bib`, `render_book.py`;
- aset dan keluaran: `images/`, `datasets/`, `docs/`.

Letak di akar dipertahankan agar URL GitHub Pages, `quarto preview`,
proyek RStudio, dan jalur relatif di dalam bab tetap utuh.

## Alur Kerja Operasional

1. Penulisan, revisi, dan peninjauan bab:
   [`workflows/01_tulis-tinjau/CONTEXT.md`](workflows/01_tulis-tinjau/CONTEXT.md)
2. Antrean ilustrasi konseptual:
   [`ilustrasi/CONTEXT.md`](ilustrasi/CONTEXT.md)
3. Produksi Web/PDF, uji render, dan rilis:
   [`workflows/03_produksi-rilis/CONTEXT.md`](workflows/03_produksi-rilis/CONTEXT.md)

Peta komponen dan dampak perubahan masing-masing komponen dibaca di
[`map/CONTEXT.md`](map/CONTEXT.md).

## Gerbang Pemeriksaan Manusia

Pemeriksaan teknis dijalankan otomatis oleh skrip, sedangkan manusia
menjadi gerbang persetujuan pada tiga titik:

- **Gerbang #1 — Rencana revisi bab:** persetujuan rencana revisi
  substansi bab sebelum penyuntingan besar.
- **Gerbang #2 — Persetujuan ilustrasi:** perubahan status
  `dihasilkan` menjadi `disetujui` di `ilustrasi/` sebelum gambar
  dipindahkan ke `images/` dan dipasang di bab.
- **Gerbang #3 — Inspeksi visual rilis:** inspeksi visual Web dan
  PDF sebelum commit `docs/` dan `git push`.
