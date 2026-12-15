# Antisipasi Tanya-Jawab Dosen

Lembar bantu untuk presentasi **Global Energy Transition** (10 slide, tema UGM,
LaTeX Beamer). Bagian A fokus pada pertanyaan seputar LaTeX/Beamer; Bagian B
berisi pertanyaan konten sebagai cadangan.

**Tips menjawab:** jawab inti 1–2 kalimat dulu, baru tambah detail jika ditanya
lanjut. Jujur jika ada bagian yang dibantu orang lain/AI atau belum dikuasai.

---

## A. Pertanyaan tentang LaTeX / Beamer

### 1. Apa sih LaTeX dan Beamer itu?
**Jawaban:** LaTeX adalah sistem penulisan dokumen berbasis kode; kita menulis
isi dan struktur di berkas `.tex`, lalu dikompilasi menjadi PDF. Beamer adalah
kelas LaTeX untuk membuat presentasi. Jadi ini bukan aplikasi WYSIWYG seperti
PowerPoint, tetapi hasil akhirnya tetap PDF yang bisa langsung dipresentasikan.

### 2. Kenapa memilih LaTeX/Beamer, bukan PowerPoint?
**Jawaban:** Karena isi presentasi ini padat—tabel, rumus, dan banyak gambar—
dan saya butuh layout yang konsisten. Di LaTeX, warna, font, logo, footer, dan
posisi konten diatur template; saya tinggal mengisi konten. Hasilnya rapi,
mudah direproduksi, dan perubahannya bisa dilacak lewat Git.

### 3. Template UGM-nya resmi dari UGM?
**Jawaban:** Bukan resmi. Ini adaptasi tidak resmi dari template PPTX UGM di
repo `canggihpw/ugm-beamer-template` (lisensi MIT), lalu kami sesuaikan untuk
kebutuhan presentasi ini. Logo, warna, dan tagline mengikuti identitas UGM;
untuk publikasi resmi tetap harus mengikuti brand guideline UGM.

### 4. Bagaimana cara mengedit atau menambah slide?
**Jawaban:** Semua isi ada di `slides.tex`. Satu slide isi ditulis sebagai:

```latex
\begin{contentframe}{Judul Slide}
    Isi slide...
\end{contentframe}
```

Untuk deck baru, salin `template.tex`; untuk menambah slide di deck ini, salin
satu blok `contentframe` lalu ubah isinya. Setelah itu jalankan `make`.

### 5. Kenapa compiler-nya harus XeLaTeX? Tidak bisa pdfLaTeX?
**Jawaban:** Tema UGM memakai font Gama Sans berformat OTF dan memuatnya lewat
`fontspec`; fitur ini butuh XeLaTeX (atau LuaLaTeX). Karena itu `Makefile` dan
`latexmkrc` sudah diatur memakai XeLaTeX, jadi cukup jalankan `make`.

### 6. Bagaimana proses build-nya?
**Jawaban:** `make` memanggil `latexmk -xelatex` pada `slides.tex` dan
menghasilkan `slides.pdf`. `make template` membangun `template.pdf`. Jika
manual: `TEXINPUTS=./themes//: xelatex slides.tex`.

### 7. Apakah butuh internet atau Overleaf?
**Jawaban:** Tidak. Semua berkas ada di folder proyek: tema di `themes/ugm1/`,
font di `fonts/`, gambar di `assets/energy/`. Selama TeX Live sudah terpasang,
build bisa dilakukan offline. Kalau ingin lewat Overleaf, unggah seluruh folder
sebagai zip dan pilih compiler XeLaTeX.

### 8. Gambar-gambarnya dari mana?
**Jawaban:** Gambar diekstrak dari dokumen brief PDF yang diberikan, lalu
dipilih, dipadatkan, dan disimpan di `assets/energy/`. Logo dan latar UGM
berasal dari paket tema. Tidak ada gambar yang diambil dari internet saat
build.

### 9. Tabel dan rumusnya screenshot atau ditulis ulang?
**Jawaban:** Ditulis ulang secara native di LaTeX. Rumus SMR dan elektrolisis
memakai mode matematika; tabel memakai `tabularx`, `booktabs`, dan `colortbl`.
Dengan begitu hasilnya tajam, konsisten, dan masih bisa diedit.

### 10. Kenapa beberapa slide terlihat padat dan fontnya kecil?
**Jawaban:** Karena ada batas jumlah halaman dan isi brief harus dimuat dalam
satu slide per bagian. Slide terpadat adalah Slide 5 dan 7. Ini keputusan sadar
agar batas halaman tetap terpenuhi; kalau batas halaman dilonggarkan, bagian
itu bisa dipecah agar lebih lega.

### 11. Bagaimana memastikan jumlah halamannya tetap 10?
**Jawaban:** Satu `contentframe` menghasilkan satu halaman, dan tidak ada
pengaturan `allowframebreaks`. Totalnya 10 halaman: Slide 1–9 mengikuti
pembagian `SLIDE 1`–`SLIDE 9` di dokumen, ditambah Slide 10 penutup
“Terima Kasih” dari template. Jumlah ini juga terlihat di PDF.

### 12. Kenapa cover tidak ada nomor halaman?
**Jawaban:** Memang disengaja supaya sampul lebih bersih. Cover tetap dihitung
sebagai halaman 1, jadi slide berikutnya mulai dari nomor 2. Nomor halaman
ditampilkan di kanan bawah tanpa format `/total`.

### 13. Daftar Pustakanya mana?
**Jawaban:** Sesuai arahan revisi, halaman Daftar Pustaka diganti dengan slide
penutup “Terima Kasih” dari template agar pembagian halaman tetap sesuai
batas. Referensinya ada di dokumen sumber; kalau diizinkan, bisa ditambahkan
sebagai slide cadangan.

### 14. Kenapa memakai Git/GitHub?
**Jawaban:** Untuk menyimpan versi, backup, dan melacak perubahan. Repo-nya
privat. Karena sumbernya teks, perubahan antarversi lebih mudah dicek
dibandingkan file presentasi biner.

### 15. Template ini buatan sendiri?
**Jawaban:** Tema dasarnya `ugm1` karya Canggih Puspo Wibowo (lisensi MIT).
Kami menyalin tema itu ke folder proyek, lalu menyesuaikan beberapa hal:
baris penulis/afiliasi di sampul, nomor halaman di footer, helper penulisan,
dan lingkungan `contentframe`. Kredit dan lisensi tetap dicantumkan di
`LICENSE-ugm1-theme` dan README.

### 16. Apakah aman memakai logo UGM di sini?
**Jawaban:** Untuk keperluan akademik presentasi ini, ya, dengan catatan
identitas UGM tetap milik UGM dan penggunaannya mengikuti brand guideline.
Tema MIT tidak untuk mengklaim logo UGM; ini hanya adaptasi tampilan untuk
tugas kuliah.

### 17. Kalau dosen minta format resmi UGM, bagaimana?
**Jawaban:** Tinggal ganti tema atau aset visualnya; isi presentasi tetap di
`slides.tex`. Kalau wajib memakai PPTX resmi, konten bisa dipindahkan ke
template tersebut. Struktur slide dan isinya sudah siap.

### 18. Apa kekurangan memakai LaTeX?
**Jawaban:** Butuh belajar awal, harus memasang TeX Live, dan tidak WYSIWYG,
jadi revisi layout dilakukan lewat kode. Kolaborasi dengan orang yang tidak
terbiasa LaTeX juga lebih sulit. Untuk deck ini LaTeX dipilih karena
konsistensi dan presisi rumus/tabel.

### 19. Apakah PDF-nya bisa dibuka di komputer lain?
**Jawaban:** Bisa. Hasilnya PDF 16:9 dengan font ter-embed, jadi bisa dibuka
dan dipresentasikan tanpa perlu memasang LaTeX.

### 20. Seberapa cepat revisi setelah build?
**Jawaban:** Beberapa detik. Ubah teks/gambar di `slides.tex` atau
`assets/energy/`, jalankan `make`, lalu PDF baru langsung jadi. Tidak perlu
menata ulang posisi elemen satu per satu.

### 21. Ini dibantu AI, ya?
**Jawaban (jujur):** Betul, penyiapan kode LaTeX dan penyesuaian layout dibantu
AI. Isi, data, dan keputusan teknisnya berasal dari saya dan mengacu ke
dokumen brief; saya bisa menjelaskan isi tiap slide dan cara mengedit kodenya.
Kalau ditanya detail teknis yang belum dikuasai, katakan akan dipelajari/dicek
dulu—jangan mengarang.

### 22. Kalau ditanya hal yang tidak tahu?
**Jawaban:** “Terima kasih, untuk detail itu belum saya masukkan di slide ini.
Setahu saya dari sumber yang saya baca [sebut sumber]; saya akan cek lagi agar
lebih pasti.” Lebih baik jujur daripada mengarang.

---

## B. Cadangan: pertanyaan tentang konten

### 1. Kenapa hidrogen yang dipilih?
**Jawaban:** Hidrogen adalah *energy carrier* yang fleksibel: bisa untuk
transportasi, industri bertemperatur tinggi, penyimpanan energi terbarukan,
dan pembangkit listrik. Cocok untuk mendukung dekarbonisasi sektor yang sulit
didekarbonisasi.

### 2. Apa beda Grey, Blue, dan Green Hydrogen?
**Jawaban:** Grey: dari bahan bakar fosil tanpa CCS, emisi CO₂ tinggi. Blue:
dari fosil tetapi CO₂ ditangkap dan disimpan (CCS), emisinya berkurang tetapi
tidak nol. Green: elektrolisis air dengan listrik energi terbarukan, emisi
operasionalnya rendah.

### 3. Kenapa memakai studi kasus Kjørbo?
**Jawaban:** Insiden Kjørbo 2019 adalah contoh nyata kebocoran hidrogen
bertekanan tinggi yang berujung kebakaran. Ini menunjukkan bahwa tantangan
keselamatan hidrogen bukan sekadar teori.

### 4. Apa itu HAZOP, dan kenapa dipilih?
**Jawaban:** HAZOP (*Hazard and Operability Study*) adalah metode sistematis
untuk mengidentifikasi penyimpangan proses, penyebab, konsekuensi, dan
pengamannya. Di sini HAZOP diterapkan pada sistem produksi green hydrogen
berbasis elektrolisis air.

### 5. Apa beda HAZID, HAZOP, QRA, FLACS, EFFECTS, dan RISKCURVES?
**Jawaban:** HAZID untuk mengidentifikasi potensi bahaya; HAZOP untuk
menganalisis penyimpangan proses dan konsekuensinya; FLACS adalah CFD untuk
memodelkan dispersi gas, jet fire, ledakan, dan ventilasi; EFFECTS memodelkan
konsekuensi kebakaran/ledakan/paparan panas; RISKCURVES mengestimasi risiko
individu dan sosial; QRA mengkuantifikasi risiko berdasarkan frekuensi dan
konsekuensi.

### 6. Kenapa Blue Hydrogen tidak ada di Slide 4 (Produksi)?
**Jawaban:** Sesuai revisi brief, Slide 4 dibatasi ke SMR dan water
electrolysis. Blue Hydrogen tetap dibahas di Slide 3 sebagai salah satu jenis
hidrogen.

### 7. Apa batasan presentasi ini?
**Jawaban:** Ini paparan berbasis kajian dan identifikasi bahaya; belum
menghitung simulasi CFD atau QRA penuh. Fokusnya menunjukkan kerangka analisis
dan contoh penerapan HAZOP pada fasilitas produksi green hydrogen.

### 8. Sumbernya dari mana?
**Jawaban:** Mengacu pada dokumen brief dan referensi di dalamnya, antara lain
IEA *Global Hydrogen Review 2025*, U.S. DOE *Hydrogen Storage*, NREL
*Hydrogen Technologies Safety Guide*, dan publikasi Gexcon. Daftar lengkapnya
ada di dokumen sumber.
