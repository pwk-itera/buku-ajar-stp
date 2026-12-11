# 03_produksi-rilis — Build Web/PDF, Uji Render, dan Gerbang Rilis

Kontrak produksi Web dan PDF, uji render, dan gerbang rilis sebelum
commit `docs/` dan `git push`.

## Inputs

- Working (this run): `_quarto.yml`, `index.qmd`, `style.css`, `callout-buku.lua`, `apa.csl`, `_typst/kotak-buku.typ`, `_typst/halaman-buku.typ`, `_typst/page.typ`, `_typst/typst-template.typ`, `_typst/typst-show.typ`, `_typst/biblio.typ`, `_typst/fonts/`, `images/`, `datasets/`
- Reference (every run): `.agents/skills/render-buku/SKILL.md`, `map/CONTEXT.md`, `render_book.py`

## Process

1. Jalankan `python -I _tools/links.py` dan
   `python _tools/lint_buku.py` dari akar repositori.
2. Jalankan uji render cepat tanpa R dengan
   `python _tools/uji_render.py` saat mengubah markup/callout/
   konfigurasi.
3. Jalankan render penuh dengan `python render_book.py` untuk
   memperbarui HTML dan PDF di `docs/`.
4. Periksa ukuran berkas PDF di `docs/` (target ≤ 15 MB) dan
   tampilan lintas media.

## Outputs

- Keluaran situs HTML dan buku PDF di `docs/`.

## Check

- Skrip otomatis (`links.py`, `lint_buku.py`, `uji_render.py`) lulus
  0 galat/peringatan.
- **Gerbang Manusia #3** — inspeksi visual Web dan PDF oleh Pak Abdul
  sebelum commit `docs/` dan `git push`.
