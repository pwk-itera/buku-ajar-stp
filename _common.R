# Opsi bersama untuk semua bab. Quarto me-render tiap bab dalam sesi R
# terpisah, jadi berkas ini di-source() dari chunk setup di setiap bab:
#
#   ```{r}
#   #| label: setup
#   #| include: false
#   source("_common.R")
#   ```

options(cli.hyperlink = FALSE)
options(OutDec = ",")

knitr::opts_chunk$set(
  echo = FALSE,
  message = FALSE,
  warning = FALSE
)

# kableExtra selalu menghasilkan tabel HTML yang membawa dependensi JS/CSS,
# dan knitr menolak dependensi itu bila keluarannya Typst. Untuk PDF, tabel
# dicetak sebagai blok HTML mentah tanpa dependensi; Quarto lalu mengubahnya
# menjadi tabel Typst. kableExtra dimuat lebih dulu agar method bawaannya
# tidak menimpa method ini saat bab memanggil library(kableExtra).
if (knitr::pandoc_to("typst")) {
  loadNamespace("kableExtra")
  registerS3method("knit_print", "kableExtra", function(x, ...) {
    knitr::asis_output(paste0("\n\n```{=html}\n", x, "\n```\n\n"))
  }, envir = asNamespace("knitr"))
}

# Mengamankan karakter < dan > agar tidak merusak sidebar HTML
safe_html <- function(x) {
  if (knitr::is_html_output()) {
    x <- gsub("<", "&lt;", x)
    x <- gsub(">", "&gt;", x)
  }
  x
}
