// Pengganti page.typ bawaan Quarto (lewat template-partials di _quarto.yml).
// Kertas UNESCO 15,5 x 23 cm, margin cermin (bagian dalam lebih lebar untuk
// jilid), header berjalan, dan nomor halaman di sisi luar.
// Fungsi header-buku dan footer-buku ada di _typst/halaman-buku.typ.
#set page(
  width: 15.5cm,
  height: 23cm,
  margin: (inside: 2.4cm, outside: 1.8cm, top: 2.2cm, bottom: 2.2cm),
  header: header-buku(),
  footer: footer-buku(),
  columns: 1,
)
