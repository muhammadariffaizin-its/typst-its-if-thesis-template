//=============================================================================
// ITS Informatics Department Thesis (Typst)
//
// This is your main entry point. Edit the content below and
// customize the configuration variables at the top of this file
// for your thesis metadata.
//
// Department of Informatics
// Faculty of Intelligent Electrical and Informatics Technology
// Institut Teknologi Sepuluh Nopember (ITS)
// Surabaya, Indonesia
//=============================================================================

//=============================================================================
// THESIS CONFIGURATION
// Edit the variables below to customize your thesis metadata.
// All variables are available directly (without prefix) throughout
// this file and are also passed to the template as named arguments.
//=============================================================================

// --- Author Information ---
#let author = "Nama Mahasiswa"
#let nrp = "60xxxxxxxx"
#let sign = "resources/fake-sign.svg"

// --- Supervisor Information ---
#let supervisors = (
  (name: "Dosen Pembimbing ke-1", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg"),
  (name: "Dosen Pembimbing ke-2", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg"),
)

// --- Examiner Information ---
#let examiners = (
  (name: "Dosen Penguji ke-1", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg"),
  (name: "Dosen Penguji ke-2", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg"),
  (name: "Dosen Penguji ke-3", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg"),
)

// --- Head of Department ---
#let chief = (name: "Nama Kepala Departemen Informatika", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg")

// --- Dates ---
#let dates = (
  writing: "27 Juni 2024",
  exam: (day: "Rabu", date: "10 Juli 2024", place: "Ruang 217B"),
  graduationPeriod: "September 2024",
)

// --- Academic Program ---
#let program = (
  type: "Program Magister",
  title: "Magister Komputer (M.Kom.)",
  concentration: "Teknik Informatika",
  courseClass: "Teknologi Jaringan dan Keamanan Siber Cerdas",
  courseClassShort: "NETICS",
  degree: "S2",
  department: "Departemen Teknik Informatika",
  faculty: "Fakultas Teknologi Elektro dan Informatika Cerdas",
  university: "Institut Teknologi Sepuluh Nopember",
  city: "Surabaya",
  year: 2026,
)

// --- Essay Code ---
#let essay = "Tesis Sidang Akhir - EF235401"

// --- Thesis Titles ---
#let title = (
  id: "Tesis Mahasiswa Departemen Teknik Informatika Institut Teknologi Sepuluh Nopember (dalam Bahasa Indonesia)",
  en: "Master Student Thesis of the Department of Informatics, Institut Teknologi Sepuluh Nopember (in English)",
)

// --- Resource Paths (relative to src/) ---
#let paths = (
  logo: "resources/its-logo.png",
  coverBackground: "resources/its-thesis-cover-without-logo.svg",
  coverBackgroundSecondary: "resources/its-thesis-cover-without-logo-2.svg",
  validationBackground: "resources/its-thesis-validation.png",
  bibliography: "bibliography.bib",
)

// HELPER
#let tab-to(target-width, body) = context {
  let current-width = measure(body).width
  if current-width < target-width {
    h(target-width - current-width)
  } else {
    h(0pt)
  }
}

//=============================================================================
// TEMPLATE SETUP
// Each config variable is passed directly as a named argument to the
// template — no `cfg` wrapper needed. Use them directly in your content.
//=============================================================================

#import "template.typ": thesis, restart-page-numbering

#show: thesis.with(
  author: author,
  nrp: nrp,
  sign: sign,
  supervisors: supervisors,
  examiners: examiners,
  chief: chief,
  dates: dates,
  program: program,
  essay: essay,
  title: title,
  paths: paths,
  proposal: true, // true or false
  // Start every chapter / level-1 heading on an odd (front) page and fill
  // the skipped even page with "(Halaman ini sengaja dikosongkan)".
  blank-page-filler: true, // true or false
  // blank-page-text: emph[(Halaman ini sengaja dikosongkan)],
)

// Citations and DAFTAR PUSTAKA use its-apa.csl: APA 7th edition (ITS final project
// guide 2022) adapted for Indonesian: "(Faizin dkk., 2024)", "(Fiat dan Shamir, 1987)".
// Narrative citation ("Menurut Faizin dkk. (2024) ..."): #cite(<key>, form: "prose")

//=============================================================================
// 1. DEDICATION
//=============================================================================

// Unnumbered heading kept out of DAFTAR ISI (outlined: false)
#heading(text(size: 13pt)[HALAMAN PERSEMBAHAN], numbering: none, outlined: false)
#align(left)[
  Dengan penuh rasa syukur, dengan telah diselesaikannya Tesis ini, Penulis mempersembahkannya kepada: \
  + istriku tercinta, anak-anakku tersayang, dan kedua orang tuaku yang selalu mendukungku dan mendoakanku. 
  + #lorem(50)
  + #lorem(50)
  + #lorem(50)
  + #lorem(50)
  + #lorem(50)
  + #lorem(50)
]

#pagebreak()

//=============================================================================
// 2. FOREWORD  (Kata Pengantar)
//=============================================================================

// Typst 0.13+ removed par(indent: ...)
// Use explicit first-line indentation if needed: #indent[content]

// Unnumbered heading kept out of DAFTAR ISI (outlined: false)
#heading(text(size: 13pt)[KATA PENGANTAR], numbering: none, outlined: false)

Puji dan syukur ke hadirat Allah SWT atas segala limpahan nikmat dan
rahmat-Nya sehingga penulis dapat menyelesaikan penelitian tesis dengan
judul yang telah ditentukan.

Tujuan dari penulisan tesis ini adalah untuk melengkapi salah satu syarat
dalam mencapai derajat Magister Komputer (M.Kom.) di Departemen Teknik
Informatika, Fakultas Teknologi Elektro dan Informatika Cerdas (FT-EIC),
Institut Teknologi Sepuluh Nopember (ITS), Surabaya, Indonesia.

Dalam penyusunan tesis ini tidak terlepas dari pihak-pihak yang memberikan
dukungan baik secara materiil maupun non-materiil.

+ #lorem(30)
+ #lorem(30)
+ #lorem(30)
+ #lorem(30)

Semoga Allah SWT selalu melindungi dan memberikan rahmat-Nya.

Penulis sangat menyadari bahwa penulisan ini tidaklah luput dari kesalahan
dan kekurangan.

Akhir kata, penulis mengharapkan semoga hasil dari penulisan dan penelitian
ini dapat memberikan informasi yang bermanfaat bagi para pembaca.

#v(2em)
#align(right)[
  Surabaya, tanggal bulan tahun \
  \
  \
  \
  Penulis
]

#pagebreak()

//=============================================================================
// 3. INDONESIAN ABSTRACT  (Abstrak)
//=============================================================================

// Typst 0.13+ doesn't support par(indent: ...)
// For abstracts, we can leave paragraphs without indent or use #par.leading

// The thesis title is this page's heading; the "ABSTRAK" label stays below it.
// Unnumbered heading kept out of DAFTAR ISI (outlined: false)
#heading(text(size: 12pt, upper(title.id)), numbering: none, outlined: false)
#par(first-line-indent: 0pt)[
  Nama Mahasiswa#tab-to(3.5cm, [Nama Mahasiswa]): #author \
  NRP#tab-to(3.5cm, [NRP]): #nrp \
  Pembimbing 1#tab-to(3.5cm, [Pembimbing 1]): #supervisors.at(0).name \
  Pembimbing 2#tab-to(3.5cm, [Pembimbing 2]): #supervisors.at(1).name
]

#v(2em)
#align(center, text(size: 13pt, weight: "bold")[#upper("ABSTRAK")])

#v(1em)
Tulis abstrak bahasa Indonesia di sini. #lorem(250)

#v(1em)
#par(first-line-indent: 0pt)[
  #text(weight: "bold")[Kata Kunci:] Pertama, Kedua, Ketiga, Keempat, Kelima.
]

#pagebreak()

//=============================================================================
// 4. ENGLISH ABSTRACT
//=============================================================================

// The thesis title is this page's heading; the "ABSTRACT" label stays below it.
// Unnumbered heading kept out of DAFTAR ISI (outlined: false)
#heading(text(size: 12pt, upper(title.en)), numbering: none, outlined: false)
#par(first-line-indent: 0pt)[
  Name#tab-to(4.3cm, [Name]): #author \
  Student Identity Number#tab-to(4.3cm, [Student Identity Number]): #nrp \
  Supervisor 1#tab-to(4.3cm, [Supervisor 1]): #supervisors.at(0).name \
  Supervisor 2#tab-to(4.3cm, [Supervisor 2]): #supervisors.at(1).name
]

#v(2em)
#align(center, text(size: 13pt, weight: "bold")[#upper("ABSTRACT")])

#v(1em)
Write your English abstract here. #lorem(250)

#v(1em)
#par(first-line-indent: 0pt)[
  #text(weight: "bold")[Keywords:] First, Second, Third, Fourth, Fifth.
]

#pagebreak()

//=============================================================================
// 5. TABLE OF CONTENTS
//=============================================================================

#outline(
  title: [#align(center, text(size: 14pt, weight: "bold")[#upper("DAFTAR ISI")])],
  indent: auto,
  depth: 3,
)

#pagebreak()

//=============================================================================
// 6. LIST OF TABLES
//=============================================================================

#outline(
  title: [#align(center, text(size: 14pt, weight: "bold")[#upper("DAFTAR TABEL")])],
  target: figure.where(kind: table),
)

#pagebreak()

//=============================================================================
// 7. LIST OF FIGURES
//=============================================================================

#outline(
  title: [#align(center, text(size: 14pt, weight: "bold")[#upper("DAFTAR GAMBAR")])],
  target: figure.where(kind: image),
)

// Restart arabic numbering; keeps inside/outside margins mirrored correctly
// for the chapters and all back matter that follows.
#show: restart-page-numbering.with(numbering: "1")

#include "content.typ"

//=============================================================================
// BIBLIOGRAPHY
//=============================================================================

#set heading(numbering: none)

= DAFTAR PUSTAKA
#bibliography(
  "bibliography.bib",
  title: none,
  style: "its-apa.csl", // APA 7th edition, ITS guide 2022
  full: false,
)

#pagebreak()

//=============================================================================
// APPENDICES
//=============================================================================

= Lampiran A. Instrumen Pengujian

Isi lampiran A di sini ...

#pagebreak()

= Lampiran B. Rincian Kasus Uji

#table(
  columns: (auto, auto, auto),
  [No.], [Kasus], [Hasil],
  [1], [Kasus A], [Lulus],
  [2], [Kasus B], [Lulus],
  [3], [Kasus C], [Gagal],
)

#pagebreak()

= Lampiran C. Penjelasan Hasil

Isi lampiran C di sini ...

#pagebreak()

//=============================================================================
// BIOGRAPHY
//=============================================================================

#set heading(numbering: none)
#align(center, text(size: 13pt, weight: "bold")[#upper("BIOGRAFI PENULIS")])

#v(1.5em)

Tulis biografi penulis di sini.
