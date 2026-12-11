// Definisi Typst buku (via include-in-header): kotak callout yang boleh
// terpotong antarhalaman, ukuran huruf tabel, dan penomoran persamaan.
#let kotak-warna = (
  capaian: (garis: rgb("#007d40"), latar: rgb("#eef7f1")),
  kasus: (garis: rgb("#b86200"), latar: rgb("#fdf6ea")),
  latihan: (garis: rgb("#6d1b85"), latar: rgb("#f6eef8")),
  penting: (garis: rgb("#b71c1c"), latar: rgb("#fdf0f0")),
  catatan: (garis: rgb("#1565c0"), latar: rgb("#eef5fc")),
)

#let kotak-buku(jenis: "catatan", judul: none, isi) = {
  let w = kotak-warna.at(jenis)
  block(
    breakable: true,
    width: 100%,
    fill: w.latar,
    stroke: (left: 3pt + w.garis, rest: 0.4pt + w.garis.lighten(65%)),
    inset: (x: 10pt, y: 8pt),
    above: 1.2em,
    below: 1.2em,
  )[
    #if judul != none {
      block(sticky: true, below: 0.8em, text(weight: "bold", fill: w.garis.darken(35%), judul))
    }
    #isi
  ]
}

// Ukuran huruf tabel tidak boleh melebihi teks badan.
#show table: set text(size: 0.9em)

// Hanya persamaan berlabel ({#eq-...}) yang bernomor, sama seperti di HTML.
// Persamaan tanpa label dirender ulang tanpa nomor dan penghitungnya
// dikembalikan, agar nomor persamaan berlabel tidak bergeser.
#show math.equation.where(block: true): it => {
  if it.has("label") {
    it
  } else {
    counter(math.equation).update(n => n - 1)
    [#math.equation(it.body, block: true, numbering: none)<eq-tanpa-nomor>]
  }
}
