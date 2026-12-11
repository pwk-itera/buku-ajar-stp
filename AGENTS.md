# Buku Ajar Statistika untuk Perencanaan — Katalog L0

Buku ini adalah naskah *single-source* Quarto (`.qmd` per bab) untuk dua
media: Web GitHub Pages di `docs/` dan PDF cetak ukuran UNESCO 15,5 × 23 cm
lewat Typst, tanpa LaTeX.

Arsitektur *umbrella*, pengecualian letak produk di akar repositori, dan
3 Gerbang Pemeriksaan Manusia dijelaskan di [`CONTEXT.md`](CONTEXT.md).

## Routing

| Kebutuhan | Mulai dari |
| --- | --- |
| Arsitektur & alur kerja | [`CONTEXT.md`](CONTEXT.md) |
| Peta komponen & dampak perubahan | [`map/CONTEXT.md`](map/CONTEXT.md) |
| Menulis, merevisi, atau meninjau bab | [`workflows/01_tulis-tinjau/CONTEXT.md`](workflows/01_tulis-tinjau/CONTEXT.md), [`.agents/skills/menulis-bab/SKILL.md`](.agents/skills/menulis-bab/SKILL.md), [`.agents/skills/tinjau-bab/SKILL.md`](.agents/skills/tinjau-bab/SKILL.md) |
| Membuat atau memasang ilustrasi | [`ilustrasi/CONTEXT.md`](ilustrasi/CONTEXT.md), [`.agents/skills/buat-ilustrasi/SKILL.md`](.agents/skills/buat-ilustrasi/SKILL.md) |
| Render HTML/PDF, uji render, & rilis | [`workflows/03_produksi-rilis/CONTEXT.md`](workflows/03_produksi-rilis/CONTEXT.md), [`.agents/skills/render-buku/SKILL.md`](.agents/skills/render-buku/SKILL.md) |

Produk Quarto (`*.qmd`, `_quarto.yml`, `_common.R`, `callout-buku.lua`,
`style.css`, `referensi.bib`, `render_book.py`, `images/`, `datasets/`,
`docs/`) tetap di akar sebagai pengecualian terdokumentasi; lapisan
*factory* ICM berada di `_tools/`, `_templates/`, `_typst/`, `_tests/`,
`_archive/`, `.agents/skills/`, `workflows/`, `ilustrasi/`, dan `map/`.

## Ketetapan lintas media

- Kode R tidak ditampilkan: `echo = FALSE` secara global lewat `_common.R`.
- Sitasi dan daftar pustaka memakai APA edisi ke-7 (`apa.csl`).
- Aturan penulisan berada di `.agents/skills/`; katalog ini dan setiap
  `CONTEXT.md` merujuk ke sana tanpa menggandakan aturan.

Tiga gerbang manusia: (1) persetujuan rencana revisi bab, (2) persetujuan
ilustrasi sebelum dipindahkan ke `images/`, dan (3) inspeksi visual Web/PDF
sebelum commit `docs/` dan `git push`.

## Pemeriksaan wajib sebelum commit

Jalankan dari akar repositori sebelum commit perubahan bab atau `docs/`:

- `python _tools/lint_buku.py`
- `python -I _tools/links.py`
