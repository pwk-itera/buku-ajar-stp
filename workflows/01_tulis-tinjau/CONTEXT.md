# 01_tulis-tinjau — Penulisan, Revisi, dan Peninjauan Bab

Kontrak alur penulisan dan peninjauan satu bab, dari rencana revisi
sampai naskah lolos linter dan tinjauan kualitatif.

## Inputs

- Working (this run): `{bab}.qmd`, `datasets/`
- Reference (every run): `.agents/skills/menulis-bab/SKILL.md`, `.agents/skills/tinjau-bab/SKILL.md`, `_templates/rencana-revisi-bab.md`, `_templates/bab-baru.qmd`, `map/CONTEXT.md`

## Process

1. Susun rencana revisi bab dari `_templates/rencana-revisi-bab.md`
   dan berhenti di **Gerbang Manusia #1** untuk persetujuan sebelum
   penyuntingan substansi besar.
2. Sunting bab mengikuti `.agents/skills/menulis-bab/SKILL.md`
   (`echo = FALSE`, urutan Konsep -> Studi Kasus -> Soal Latihan,
   tanpa meta-commentary); bila butuh ilustrasi konseptual baru,
   tulis permintaan ke `ilustrasi/permintaan/` dan pasang penanda
   komentar HTML.
3. Jalankan `python _tools/lint_buku.py` hingga 0 galat.
4. Jalankan tinjauan kualitatif mengikuti
   `.agents/skills/tinjau-bab/SKILL.md`.

## Outputs

- Naskah `{bab}.qmd` yang telah diperbarui.
- Laporan tinjauan bab.

## Check

- **Gerbang Manusia #1** — persetujuan rencana revisi sebelum
  perombakan bab.
- Pemeriksaan otomatis: `python _tools/lint_buku.py` menghasilkan
  `0 galat`.
