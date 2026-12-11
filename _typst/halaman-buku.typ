// Definisi Typst untuk tata letak buku cetak (via include-in-header):
// fase penomoran halaman, header berjalan, halaman depan, dan daftar-daftar.
// Ukuran kertas, margin, header, dan footer dipasang di _typst/page.typ.
//
// Metadata buku diketik di sini karena Quarto tidak meneruskan metadata
// proyek ke berkas yang disisipkan lewat include-in-header.

#let judul-buku = "Buku Ajar Statistika untuk Perencanaan"
#let penulis-buku = ("Muhammad Abdul Mubdi Bindar", "Husna Tiara Putri", "Valendya Rilansari")
#let editor-buku = "Vivian Alvianti"
#let lembaga-buku = "Program Studi Perencanaan Wilayah dan Kota"
#let fakultas-buku = "Fakultas Teknologi Infrastruktur dan Kewilayahan"
#let institusi-buku = "Institut Teknologi Sumatera"

#let warna-aksen = rgb("#0f5c6e")
#let warna-abu = rgb("#5f6b6e")

// Fase halaman: "sampul" (tanpa nomor), "romawi" (Pengantar s.d. daftar),
// "arab" (mulai Bab 1).
#let fase = state("fase", "sampul")


// Paritas cermin fisik (recto = halaman fisik ganjil, verso = genap) agar
// posisi header dan nomor halaman selalu selaras dengan margin inside/outside.
#let halaman-ganjil() = calc.odd(here().page())

#let header-buku() = context {
  if fase.get() != "arab" { return }
  // Halaman pembuka bab tidak berheader.
  let ada-judul-bab = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
  if ada-judul-bab { return }
  let bab-sebelum = query(heading.where(level: 1).before(here())).filter(h => h.supplement != [Bagian])
  let isi = if halaman-ganjil() and bab-sebelum.len() > 0 {
    bab-sebelum.last().body
  } else {
    judul-buku
  }
  set text(size: 8pt, fill: warna-abu, style: "italic")
  align(if halaman-ganjil() { right } else { left }, isi)
  v(-4pt)
  line(length: 100%, stroke: 0.4pt + warna-abu)
}

#let footer-buku() = context {
  let f = fase.get()
  if f == "sampul" { return }
  let nomor = counter(page).display(if f == "romawi" { "i" } else { "1" })
  set text(size: 9pt)
  align(if halaman-ganjil() { right } else { left }, nomor)
}

// ---- Halaman depan ----

#let sampul() = {
  page(margin: (x: 2cm, y: 2.2cm), header: none, footer: none)[
    #set par(justify: false)
    #align(center)[
      #v(1fr)
      #text(size: 10pt, tracking: 0.12em, fill: warna-aksen, weight: "medium")[#upper[Edisi Kuliah]]
      #v(1.2em)
      #line(length: 30%, stroke: 1.2pt + warna-aksen)
      #v(1.2em)
      #text(font: "Vollkorn", size: 30pt, weight: "bold", fill: warna-aksen)[#judul-buku]
      #v(1.2em)
      #line(length: 30%, stroke: 1.2pt + warna-aksen)
      #v(1fr)
      #for p in penulis-buku [
        #text(size: 11pt)[#p] \
      ]
      #v(1.5em)
      #text(size: 8.5pt, fill: warna-abu)[#lembaga-buku \ #institusi-buku]
    ]
  ]
}

#let sampul-dalam() = {
  pagebreak()
  set par(justify: false)
  align(center)[
    #v(3cm)
    #text(font: "Vollkorn", size: 24pt, weight: "bold", fill: warna-aksen)[#judul-buku]
    #v(1.5em)
    #line(length: 20%, stroke: 0.8pt + warna-aksen)
    #v(1.5em)
    #for p in penulis-buku [
      #text(size: 12pt)[#p] \
    ]
    #v(1em)
    #text(size: 9pt, fill: warna-abu)[Editor: #editor-buku]
    #v(1fr)
    #text(size: 9pt, fill: warna-abu)[
      #lembaga-buku \
      #fakultas-buku \
      #institusi-buku
    ]
  ]
}

// Pengisi (placeholder): penerbit, ISBN, dan tahun terbit diisi saat
// naskah diajukan ke penerbit.
#let halaman-isbn() = {
  pagebreak()
  set par(justify: false)
  set text(size: 8.5pt)
  v(1fr)
  text(weight: "bold", size: 9.5pt)[#judul-buku]
  v(0.6em)
  [Penulis: #penulis-buku.join(", ", last: " dan ") \
   Editor: #editor-buku]
  v(0.8em)
  [Edisi Kuliah, Februari 2027 \
   Penerbit: #text(fill: warna-abu)[(belum ditetapkan)] \
   ISBN: #text(fill: warna-abu)[(dalam proses pengajuan)]]
  v(0.8em)
  [#lembaga-buku, #fakultas-buku, #institusi-buku.]
  v(0.8em)
  [Hak cipta dilindungi undang-undang. Dilarang memperbanyak sebagian atau seluruh isi buku ini tanpa izin tertulis dari penulis.]
}

// Disinkronkan dengan 00-b-lembar-persembahan.qmd (khusus edisi cetak PDF).
#let lembar-persembahan() = {
  pagebreak()
  set par(justify: false)
  v(1.8cm)
  text(font: "Vollkorn", size: 22pt, weight: "bold", fill: warna-aksen)[Lembar Persembahan]
  v(1.2em)
  emph[Buku ini kami dedikasikan untuk guru-guru kami, Ibu #strong[Dewi Sawitri Tjokropandojo] dan Ibu #strong[Sri Maryati], atas ilmu dan teladan yang tak ternilai]
}

// Daftar isi, daftar tabel, dan daftar gambar (fase romawi). Judul daftar
// dibuat sendiri karena judul bawaan outline berupa heading dan akan
// terkena aturan show heading di bawah.
#let judul-daftar(teks) = heading(level: 1, numbering: none, outlined: false)[#teks]

#let daftar-buku() = {
  judul-daftar("Daftar Isi")
  outline(title: none, depth: 2, indent: 1.2em)
  judul-daftar("Daftar Tabel")
  outline(title: none, target: figure.where(kind: "quarto-float-tbl"))
  judul-daftar("Daftar Gambar")
  outline(title: none, target: figure.where(kind: "quarto-float-fig"))
}

// ---- Bagian (part) dan lampiran ----
// Filter orange-book.lua dari Quarto menulis #part[...] dan
// #show: appendices.with(...) di dokumen; keduanya didefinisikan di sini
// karena templat orange-book tidak dipakai.

#let bagian-heading(h) = h.supplement == [Bagian]

#let part(judul) = {
  counter("bagian").step()
  heading(level: 1, numbering: none, supplement: [Bagian])[#judul]
}

#let lampiran-aktif = state("lampiran-aktif", false)

#let appendices(judul, doc, hide-parent: false) = {
  counter(heading).update(0)
  lampiran-aktif.update(true)
  set figure(numbering: num => numbering("A.1", counter(heading).get().first(), num))
  set math.equation(numbering: num => numbering("(A.1)", counter(heading).get().first(), num))
  set heading(numbering: (..nums) => {
    let v = nums.pos()
    if v.len() == 1 { str(numbering("A", ..v)) + "." } else { numbering("A.1", ..v) }
  })
  doc
}

// ---- Gaya judul, penomoran, dan daftar ----

#set math.equation(numbering: num => numbering("(1.1)", counter(heading).get().first(), num))
#set figure(numbering: num => numbering("1.1", counter(heading).get().first(), num), gap: 1.1em)
#show figure: set align(center)
#show figure.where(caption: none): set figure(outlined: false)

// Judul halaman depan (index.qmd) dan pembagi sintetis "Lampiran" dari Quarto
// tidak perlu tampil di isi maupun daftar isi.
#let judul-tersembunyi(it) = {
  (it.has("label") and it.label == <statistika-untuk-perencanaan>) or (
    it.body == [Lampiran] and it.numbering == none
  )
}

#show heading: set text(font: "Vollkorn", fill: warna-aksen)
#show heading.where(level: 1): set heading(supplement: [Bab])
#show heading.where(level: 1): it => {
  if judul-tersembunyi(it) { return }
  pagebreak(weak: true)
  // Lokasi heading dipasang di awal halaman agar daftar isi mencatat
  // halaman yang tepat.
  place(top + left, hide(it))
  // Penghitung gambar, tabel, dan persamaan diulang tiap bab.
  counter(figure.where(kind: "quarto-float-fig")).update(0)
  counter(figure.where(kind: "quarto-float-tbl")).update(0)
  counter(figure.where(kind: "quarto-float-lst")).update(0)
  counter(figure.where(kind: "quarto-callout-Note")).update(0)
  counter(figure.where(kind: "quarto-callout-Warning")).update(0)
  counter(figure.where(kind: "quarto-callout-Caution")).update(0)
  counter(figure.where(kind: "quarto-callout-Tip")).update(0)
  counter(figure.where(kind: "quarto-callout-Important")).update(0)
  counter(math.equation).update(0)
  set par(justify: false, first-line-indent: 0pt)
  if bagian-heading(it) {
    v(1fr)
    align(center)[
      #text(size: 11pt, tracking: 0.12em, fill: warna-abu)[#upper[Bagian]]
      #v(0.4em)
      #context text(size: 48pt, weight: "bold")[#counter("bagian").display("I")]
      #v(0.6em)
      #line(length: 25%, stroke: 1pt + warna-aksen)
      #v(0.8em)
      #text(size: 20pt, weight: "bold")[#it.body]
    ]
    v(2fr)
  } else {
    v(1.8cm)
    if it.numbering != none and it.supplement != none {
      context {
        let lampiran = lampiran-aktif.get()
        text(size: 11pt, tracking: 0.1em, fill: warna-abu, weight: "medium")[
          #if lampiran [LAMPIRAN #counter(heading).display("A")] else [#upper[#it.supplement] #counter(heading).display("1")]
        ]
      }
      v(0.3em)
    }
    text(size: 22pt, weight: "bold")[#it.body]
    v(1.2em)
  }
}
#show heading.where(level: 2): it => {
  set text(size: 14pt)
  v(0.8em, weak: true)
  block(sticky: true)[#if it.numbering != none [#counter(heading).display(it.numbering)#h(0.5em)]#it.body]
  v(0.4em, weak: true)
}
#show heading.where(level: 3): set text(size: 11.5pt)
#show heading.where(level: 4): set text(size: 10.5pt, style: "italic")

// Entri daftar isi: Bagian ditebalkan; pembagi sintetis "Lampiran" disembunyikan.
#show outline.entry.where(level: 1): it => {
  if judul-tersembunyi(it.element) { return }
  if bagian-heading(it.element) {
    v(0.9em, weak: true)
    context {
      let n = counter("bagian").at(it.element.location())
      text(weight: "bold", fill: warna-aksen)[
        #link(it.element.location())[Bagian #numbering("I", ..n) --- #it.element.body]
        #box(width: 1fr, repeat[#h(0.3em).#h(0.3em)])
        #it.page()
      ]
    }
  } else {
    it
  }
}
#show <statistika-untuk-perencanaan>: set heading(outlined: false, bookmarked: false)
