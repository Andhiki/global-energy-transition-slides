# Templat Presentasi Beamer UGM + Deck Global Energy Transition

Folder ini berisi dua hal terpisah:

1. **Templat UGM** — paket `ugm-template.sty` beserta contoh kerangka presentasi
   `template.tex` (hasil build: `template.pdf`).
2. **Deck Global Energy Transition** — `slides.tex` (hasil build: `slides.pdf`),
   yaitu presentasi 10 slide yang memakai templat yang sama.

Lembar antisipasi pertanyaan dosen (LaTeX/Beamer dan konten) ada di
[`TANYA-JAWAB-DOSEN.md`](TANYA-JAWAB-DOSEN.md).

Tema `ugm1`, font Gama Sans, dan gambar UGM disimpan lokal di folder ini,
sehingga tidak bergantung pada repo luar. Tema `ugm1` dan font Gama Sans berasal
dari [canggihpw/ugm-beamer-template](https://github.com/canggihpw/ugm-beamer-template)
(lisensi MIT; lihat `LICENSE-ugm1-theme`), dengan tambahan baris penulis,
afiliasi, dan tanggal di halaman judul. Tema tersebut merupakan adaptasi tidak
resmi dari templat PPTX UGM; logo dan identitas UGM tetap milik Universitas
Gadjah Mada.

## Struktur folder

```text
.
├── ugm-template.sty        # inti templat: tema, helper, lingkungan contentframe
├── template.tex            # contoh kerangka presentasi UGM (standalone)
├── template.pdf            # hasil build template.tex
├── slides.tex              # deck Global Energy Transition (10 slide)
├── slides.pdf              # hasil build slides.tex
├── assets/energy/          # gambar yang diekstrak dari PDF Global Energy Transition
├── themes/ugm1/            # tema, gambar latar, logo UGM
├── fonts/                  # Gama Sans (OTF)
├── Makefile
├── latexmkrc
├── LICENSE-ugm1-theme
└── README.md
```

## Build

Butuh TeX Live dengan `xelatex`, `latexmk`, dan `make`. **XeLaTeX wajib**
karena tema memakai `fontspec` dan font OTF Gama Sans.

```sh
make            # build slides.pdf (deck utama)
make template   # build template.pdf (contoh kerangka templat)
make clean      # hapus berkas bantu, PDF tetap ada
make distclean  # hapus semua hasil build, termasuk PDF
```

`latexmk` juga bisa dipakai langsung: `latexmk` untuk `slides.tex`,
`latexmk -xelatex template.tex` untuk templat, dan `latexmk -C` untuk
membersihkan. Jika memanggil XeLaTeX manual dari folder ini:

```sh
TEXINPUTS=./themes//: xelatex slides.tex
```

Di Overleaf, unggah seluruh folder (termasuk `themes/`, `fonts/`, dan
`assets/`) sebagai zip, lalu pilih **XeLaTeX** di Menu → Compiler.

## Deck Global Energy Transition (`slides.tex`)

Deck mengikuti penanda `SLIDE 1`–`SLIDE 9` di dokumen sumber, ditambah satu
slide penutup **Terima Kasih** dari templat (menggantikan halaman Daftar
Pustaka):

| Slide | Judul | Isi |
|---|---|---|
| 1 | Cover | Judul, nama, NIM, program studi, mata kuliah |
| 2 | Latar Belakang | Hidrogen sebagai *energy carrier* + studi kasus stasiun pengisian hidrogen Kjørbo |
| 3 | Energi Hidrogen | Tiga jenis hidrogen (Grey, Blue, Green) bergambar di kiri, pemanfaatan (kanan atas), karakteristik fisik (kanan bawah) |
| 4 | Produksi Hidrogen | Steam methane reforming (SMR) dan water electrolysis |
| 5 | Penyimpanan dan Distribusi Hidrogen | Tiga metode penyimpanan bergambar di atas, distribusi dan analisis risiko di bawah |
| 6 | Hazard di Industri Hidrogen | Enam bahaya utama |
| 7 | Analisis HAZOP pada Fasilitas Produksi Hidrogen | Definisi, diagram alir, urutan proses, tabel HAZOP |
| 8 | Process Safety | Metode dan fokus analisis keselamatan proses |
| 9 | Kesimpulan | Lima poin kesimpulan |
| 10 | Terima Kasih | Slide penutup `\quoteslide` dari templat |

Slide 2, 3, 5, dan 7 mengikuti PDF revisi terakhir. Nomor halaman ditampilkan
di kanan bawah (tanpa format `/total`), termasuk pada slide penutup; halaman
cover tidak menampilkan nomor tetapi tetap dihitung sebagai halaman 1.

## Memakai templat untuk deck baru

Cara paling mudah: salin `template.tex` menjadi berkas baru, lalu ubah
metadata dan frame di dalamnya. Bagian pentingnya:

```latex
\documentclass[11pt,aspectratio=169]{beamer}
\usepackage{ugm-template}

\title{Judul Presentasi}
\subtitle{Subjudul}
\author{Nama Presenter}
\institute{Program Studi ..., Universitas Gadjah Mada}
\date{2026}

\begin{document}
\maketitle

\begin{contentframe}{Judul Slide}
    Isi slide...
\end{contentframe}
\end{document}
```

- `contentframe` otomatis memasang latar `backgroundcontent` (logo, garis
  kuning-biru, footer UGM), menempelkan konten tepat di bawah judul, dan
  menutup grupnya.
- Halaman bagian memakai `\begin{frame}\sectionpage\end{frame}` setelah
  `\section{...}`; halaman penutup memakai `\quoteslide{...}`.
- Judul slide panjang dapat diperkecil lewat
  `\setbeamerfont{frametitle}{size=...}` (lihat `slides.tex`).

### Helper di `ugm-template.sty`

| Perintah | Fungsi |
|---|---|
| `\bodysize{ukuran}{jarak baris}` | Menyamakan ukuran teks dan list dalam satu frame |
| `\colhead{...}` | Subjudul kolom berwarna biru UGM |
| `\keybox{...}` | Kotak sorotan kuning untuk pesan kunci |
| `\src{...}` | Catatan sumber/keterangan kecil |
| `\reflink{url}{teks}` | Tautan berwarna biru UGM |
| `contentframe` | Lingkungan frame isi dengan latar UGM |

Warna UGM ada di `themes/ugm1/beamercolorthemeugm1.sty` (`ugmblue`,
`ugmyellow`, `ugmbackgroundblue`). Pemenggalan kata dimatikan agar kata bahasa
Indonesia tidak terpotong di tempat janggal. Untuk catatan pembicara, tambahkan
`\note{...}` di dalam frame.
