# Peta Komponen & Matriks Dampak — Peta Dampak Ringan (L2)

Peta ini adalah kartu ringkas komponen buku dan dampak perubahannya.
Kontrak *umbrella* berada di [`../CONTEXT.md`](../CONTEXT.md);
perubahan komponen mengikuti alur kerja yang dirujuk pada matriks.

## Kartu Komponen

- **Naskah Bab (`*.qmd`)** — isi bab di akar repositori, termasuk
  `index.qmd` dan lampiran. Sumber tunggal untuk Web dan PDF.
- **Konfigurasi (`_quarto.yml` & `_common.R`)** — struktur buku,
  profil Web/Typst, sitasi, dan opsi chunk global (`echo = FALSE`).
- **Filter Callout (`callout-buku.lua` & `_tools/indeks_callout.py`)** —
  pemetaan blok `.capaian`, `.kasus`, `.latihan`, `.penting`, dan
  `.catatan` serta indeks callout untuk Web.
- **Gaya Web (`style.css`)** — tampilan halaman HTML, *sidebar*, dan
  tabel responsif di `docs/`.
- **Gaya PDF (`_typst/kotak-buku.typ`)** — kotak callout dan tampilan
  cetak Typst untuk PDF UNESCO.
- **Aset (`images/` & `datasets/`)** — gambar statis dan dataset yang
  dirujuk bab; ilustrasi disetujui dipindahkan ke `images/`.
- **Keluaran (`docs/`)** — situs HTML dan buku PDF hasil render untuk
  GitHub Pages.

## Matriks Dampak Perubahan

| Komponen diubah | Periksa / jalankan |
| --- | --- |
| Naskah Bab (`*.qmd`) | Ikuti kontrak tulis-tinjau; jalankan linter bab hingga 0 galat, lalu tinjauan kualitatif (Gerbang Manusia #1 berlaku untuk revisi substansi besar). |
| Konfigurasi (`_quarto.yml` & `_common.R`) | Jalankan uji render cepat dan render penuh; periksa Web dan PDF lintas media (Gerbang Manusia #3). |
| Filter Callout (`callout-buku.lua` & `_tools/indeks_callout.py`) | Jalankan uji render cepat tanpa R pada proyek uji callout, periksa indeks, lalu inspeksi Web/PDF (Gerbang Manusia #3). |
| Gaya Web (`style.css`) | Render Web, periksa tampilan halaman/tabel di browser, lalu Gerbang Manusia #3 sebelum commit `docs/`. |
| Gaya PDF (`_typst/kotak-buku.typ`) | Render PDF, periksa ukuran kertas UNESCO, kotak callout, dan keterbacaan *grayscale* (Gerbang Manusia #3). |
| Aset (`images/` & `datasets/`) | Periksa rujukan bab yang memakainya, ukuran berkas gambar (target PDF ≤ 15 MB), dan status persetujuan ilustrasi (Gerbang Manusia #2). |
| Keluaran (`docs/`) | Jalankan pemeriksaan tautan dan linter, inspeksi visual Web dan PDF (Gerbang Manusia #3), baru commit `docs/` dan `git push`. |

Perintah pemeriksaan yang dirujuk matriks di atas dijalankan dari
akar repositori sesuai kontrak
[`../workflows/03_produksi-rilis/CONTEXT.md`](../workflows/03_produksi-rilis/CONTEXT.md).
