# ITS-IF-THESIS-TYPST

<p align="center">
  <strong>Typst Template for ITS Thesis — Master's & Undergraduate</strong><br>
  <em>Department of Informatics · Faculty of Intelligent Electrical and Informatics Technology</em><br>
  <em>Institut Teknologi Sepuluh Nopember (ITS) · Surabaya, Indonesia</em>
</p>

<p align="center">
  <img alt="Code Name" src="https://img.shields.io/badge/code-ITS--IF--THESIS--TYPST%200.1.2-blue">
  <img alt="Built With" src="https://img.shields.io/badge/built%20with-Typst-239DAD">
  <img alt="License" src="https://img.shields.io/badge/license-GPLv3.0-green">
</p>

---

## 📖 Overview

[Typst](https://typst.app) is a modern, markup-based typesetting system for the
sciences that serves as a compelling alternative to LaTeX. It combines powerful
scripting capabilities with clean, readable syntax. This template reproduces the
official ITS thesis formatting — for both levels — using Typst's more intuitive
language.

At the **Department of Informatics, Faculty of Intelligent Electrical and
Informatics Technology, Institut Teknologi Sepuluh Nopember (ITS)**, every student
must produce a final academic work:

- **Undergraduate** students → **Tugas Akhir** (Final Project)
- **Master's** students → **Tesis** (Thesis)

This template makes writing those documents easier while still following the ITS
official thesis guidance for both levels.

> Converted from the original LaTeX template by **Ravi Vendra Rishika**.<br>
> Inspired by
> [ravivendra/latex-its-if-thesis-template](https://github.com/ravivendra/latex-its-if-thesis-template).

---

## ✨ Sample Output

<p align="center">
  <img src="samples/master-thesis-sample.jpg" alt="Master's Thesis Sample" width="48%">
  <img src="samples/master-thesis-sample-2.jpg" alt="Master's Thesis Sample 2" width="48%">
</p>
<p align="center">
  <em>Master's Thesis (Tesis)</em>
</p>

<p align="center">
  <img src="samples/undergraduate-thesis-sample.jpg" alt="Undergraduate Thesis Sample" width="48%">
  <img src="samples/undergraduate-thesis-sample-2.jpg" alt="Undergraduate Thesis Sample 2" width="48%">
</p>
<p align="center">
  <em>Undergraduate Thesis (Tugas Akhir)</em>
</p>

---

## 🚀 Getting Started

### Prerequisites

- [Typst](https://typst.app) installed locally, **or**
- Use the [Typst web app](https://typst.app) directly in your browser.

### How to Compile

```bash
# ── Master's Thesis ──────────────────────────────────
make master
# or manually
typst compile src/master-thesis/thesis.typ build/master-thesis.pdf
# live preview
typst watch src/master-thesis/thesis.typ build/master-thesis.pdf

# ── Undergraduate Thesis (Tugas Akhir) ──────────────
make undergraduate
# or manually
typst compile src/undergraduate-thesis/thesis.typ build/undergraduate-thesis.pdf
# live preview
typst watch src/undergraduate-thesis/thesis.typ build/undergraduate-thesis.pdf
```

---

## 📁 File Structure

Two independent template directories live under `src/`. Each is a self-contained
thesis project with its own configuration, template, content, and resources.

```
├── src/
│   ├── master-thesis/             # Master's degree thesis template
│   │   ├── thesis.typ             # Entry point + configuration
│   │   ├── template.typ           # Layout and styling
│   │   ├── content.typ            # Thesis chapters content
│   │   ├── bibliography.bib       # Bibliography database (BibTeX)
│   │   ├── its-apa.csl            # Citation style: APA 7 (ITS guide 2022), Indonesian
│   │   └── resources/             # Image resources
│   │       ├── its-logo.png
│   │       ├── its-thesis-cover-without-logo.svg
│   │       ├── its-thesis-cover-without-logo-2.svg
│   │       ├── its-thesis-validation.png
│   │       ├── fake-sign.svg
│   │       └── chapter-2-power-digital-finance.png
│   │
│   └── undergraduate-thesis/      # Undergraduate thesis (Tugas Akhir) template
│       ├── thesis.typ             # Entry point + configuration
│       ├── template.typ           # Layout and styling
│       ├── content.typ            # Thesis chapters content
│       ├── bibliography.bib       # Bibliography database (BibTeX)
│       ├── its-apa.csl            # Citation style: APA 7 (ITS guide 2022), Indonesian
│       └── resources/             # Image resources
│           ├── its-logo.png
│           ├── its-thesis-cover-without-logo.svg
│           ├── its-thesis-cover-without-logo-2.svg
│           ├── fake-sign.svg
│           └── chapter-2-power-digital-finance.png
│
├── samples/                # Sample rendered pages (JPG)
├── build/                  # Build output directory
│   ├── master-thesis.pdf
│   └── undergraduate-thesis.pdf
├── Makefile                # Build automation
└── LICENSE
```

---

## 🎨 Customization

Each thesis type has its own independent configuration. Edit the variables at the
top of the respective `thesis.typ` file:

- **Master's**: [`src/master-thesis/thesis.typ`](src/master-thesis/thesis.typ)
- **Undergraduate**: [`src/undergraduate-thesis/thesis.typ`](src/undergraduate-thesis/thesis.typ)

All metadata is defined as plain Typst variables — no separate `yaml` file needed.

### Basic Information

```typst
// --- Author Information ---
#let author = "Nama Mahasiswa"
#let nrp = "60xxxxxxxx"
#let sign = "resources/fake-sign.svg"          // Signature image for documents

// --- Thesis Titles ---
#let title = (
  id: "Judul Tesis/Tugas Akhir ... (dalam Bahasa Indonesia)",
  en: "Thesis/Final Project Title ... (in English)",
)
```

### Supervisors, Examiners & Head of Department

Each person entry includes a `sign` field pointing to their signature image (SVG/PNG):

```typst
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
#let chief = (name: "Nama Kepala Departemen", nip: "20xxxxxxxx", sign: "resources/fake-sign.svg")
```

### Dates

```typst
// --- Dates (Master's) ---
#let dates = (
  writing: "27 Juni 2024",
  exam: (day: "Rabu", date: "10 Juli 2024", place: "Ruang 217B"),
  graduationPeriod: "September 2024",
)

// --- Dates (Undergraduate) ---
#let dates = (
  writing: "27 Juni 2024",
  exam: (day: "Rabu", date: "10 Juli 2024", place: "Ruang 217B"),
  writingPeriod: "September 2024",
)
```

### Academic Program

**Master's** uses a single `program` dictionary with additional fields for concentration and course class:

```typst
// --- Master's ---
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
```

**Undergraduate** has separate `program` (Indonesian) and `program-en` (English) dictionaries:

```typst
// --- Undergraduate (Indonesian) ---
#let program = (
  title: "Sarjana Komputer (S.Kom.)",
  degree: "S1",
  concentration: "Teknik Informatika",
  department: "Departemen Teknik Informatika",
  faculty: "Fakultas Teknologi Elektro dan Informatika Cerdas",
  university: "Institut Teknologi Sepuluh Nopember",
  city: "Surabaya",
  year: 2026,
)

// --- Undergraduate (English) ---
#let program-en = (
  title: "Bachelor of Computer Science (B.Comp.Sc.)",
  degree: "S1",
  concentration: "Informatics Engineering",
  department: "Department of Informatics Engineering",
  faculty: "Faculty of Intelligent Electrical and Informatics Technology",
  university: "Sepuluh Nopember Institute of Technology",
  city: "Surabaya",
  year: 2026,
)
```

### Essay Code & Resource Paths

**Master's** uses a plain string for the essay code and includes a validation background image:

```typst
// --- Essay Code (Master's) ---
#let essay = "Tesis Sidang Akhir - EF235401"

// --- Resource Paths (Master's) ---
#let paths = (
  logo: "resources/its-logo.png",
  coverBackground: "resources/its-thesis-cover-without-logo.svg",
  coverBackgroundSecondary: "resources/its-thesis-cover-without-logo-2.svg",
  validationBackground: "resources/its-thesis-validation.png",
  bibliography: "bibliography.bib",
)
```

**Undergraduate** uses a dictionary for essay code with both Indonesian and English labels:

```typst
// --- Essay Code (Undergraduate) ---
#let essay = (
  id: "Tugas Akhir - EF234801",
  en: "Final Project - EF234801",
)

// --- Resource Paths (Undergraduate) ---
#let paths = (
  logo: "resources/its-logo.png",
  coverBackground: "resources/its-thesis-cover-without-logo.svg",
  coverBackgroundSecondary: "resources/its-thesis-cover-without-logo-2.svg",
  bibliography: "bibliography.bib",
)
```

### Template Flags

The configuration is passed to the template with `#show: thesis.with(...)` in each
`thesis.typ`. Besides the metadata, two flags control which pages are generated and
how they are laid out for printing.

**Master's** — [`src/master-thesis/thesis.typ`](src/master-thesis/thesis.typ):

```typst
#show: thesis.with(
  author: author, nrp: nrp, sign: sign,
  supervisors: supervisors,
  examiners: examiners,
  chief: chief,
  dates: dates,
  program: program,
  essay: essay,
  title: title,
  paths: paths,
  proposal: true,           // true → proposal, false → final thesis
  blank-page-filler: true,  // start sections on odd pages + filler pages
  // blank-page-text: emph[(Halaman ini sengaja dikosongkan)],
)
```

**Undergraduate** — [`src/undergraduate-thesis/thesis.typ`](src/undergraduate-thesis/thesis.typ), which also takes `program-en`:

```typst
#show: thesis.with(
  author: author, nrp: nrp, sign: sign,
  supervisors: supervisors,
  examiners: examiners,
  chief: chief,
  dates: dates,
  program: program,
  program-en: program-en,
  essay: essay,
  title: title,
  paths: paths,
  proposal: false,          // true → proposal, false → final thesis
  sidang-proposal: false,   // true → add the proposal seminar approval page
  blank-page-filler: true,  // start sections on odd pages + filler pages
  // blank-page-text: emph[(Halaman ini sengaja dikosongkan)],
)
```

#### `supervisors` and `examiners` (undergraduate)

Both are lists. The first supervisor is the *Pembimbing*; any further entry is
a *Ko-pembimbing*, so delete the second entry if you have none (keep the
trailing comma). Add or delete examiners as needed. The covers, approval
pages, originality statements and abstracts follow the lists. The master's
template still expects two supervisors and three examiners.

#### `proposal` — proposal or final document

Switch this flag when you move from the proposal seminar to the final
thesis. It only changes the approval/statement pages right after the covers;
the covers, abstracts, foreword, lists, chapters, bibliography and appendices
are the same in both modes.

| | `proposal: true` (proposal seminar) | `proposal: false` (final document) |
|---|---|---|
| **Undergraduate** | *Lembar Pengesahan* and *Approval Sheet*, titled *Proposal Tugas Akhir* / *Final Project Proposal* | *Lembar Pengesahan* (Indonesian) and *Approval Sheet* (English) |
| | | *Pernyataan Orisinalitas* and *Statement of Originality* |
| | | *Pernyataan Kode Etik Penggunaan AI Generatif* |
| **Master's** | *Lembar Pengesahan — Proposal Tesis* | *Lembar Pengesahan Tesis* (with the validation background, examiner signatures and the head of department) |
| | | *Pernyataan Orisinalitas Tesis* |

In the undergraduate template, set `sidang-proposal: true` (together with
`proposal: true`) to add the *Lembar Pengesahan — Proposal Tugas Akhir* seminar
page after the two approval pages. It defaults to `false`. The master's template
has no such flag and always shows its proposal approval page.

The proposal approval page lists the seminar details from `dates.exam`
(`day`, `date`, `place`) and the signatures of the examiners and supervisors.
The final pages use `dates.writing` (originality statement) and
`dates.writingPeriod` (undergraduate) or `dates.exam.date` /
`dates.graduationPeriod` and `chief` (master's).

#### `blank-page-filler` — printing double-sided

The thesis is printed double-sided and bound like a book: odd pages are the
**front** of a sheet (read first), even pages are the back. The page margins
already mirror for this — the wider *inside* margin (binding side) is on the
left of odd pages and on the right of even pages.

- **`blank-page-filler: true`** — every new section starts on an odd (front)
  page:
  - each cover page,
  - the first page of the roman (`i`) and arabic (`1`) page numbering,
  - every level-1 heading: approval and statement pages, *Halaman
    Persembahan*, abstracts, *Kata Pengantar*, *Daftar Isi/Tabel/Gambar*,
    each *BAB*, *Daftar Pustaka*, each *Lampiran* and *Biografi Penulis*.

  When the previous section ends on an odd page, the empty even page in
  between is filled with *(Halaman ini sengaja dikosongkan)* at the top
  center of the text area. Filler pages keep their page number in the
  footer (except the ones between the covers, before numbering starts).
- **`blank-page-filler: false`** — sections simply start on the next page,
  without filler pages. Use this for a single-sided PDF or soft copy; the page
  count is smaller.

Change the filler text with `blank-page-text`, for example
`blank-page-text: emph[(This page is intentionally left blank)]`.

> [!TIP]
> To start a new section on its own (odd) page without listing it in the
> *Daftar Isi*, use an unnumbered, non-outlined heading:
> `#heading([JUDUL HALAMAN], numbering: none, outlined: false)`.

### Helper: Horizontal Tab Alignment

Both templates provide a `tab-to` helper for aligning text labels across multiple lines (used in abstracts and approval pages):

```typst
#let tab-to(target-width, body) = context {
  let current-width = measure(body).width
  if current-width < target-width {
    h(target-width - current-width)
  } else {
    h(0pt)
  }
}
```

Use it to create aligned label–value pairs:

```typst
Nama#tab-to(3.5cm, [Nama]): #author \
NRP#tab-to(3.5cm, [NRP]): #nrp
```

---

## 🔧 Makefile Targets

```bash
make master               # Build master's thesis PDF
make undergraduate        # Build undergraduate thesis PDF
make watch-master         # Watch mode for master's thesis (live preview)
make watch-undergraduate  # Watch mode for undergraduate thesis (live preview)
make clean                # Remove build artifacts
make help                 # Show available targets
```

---

## 👤 Author

**Muhammad 'Arif Faizin** <ariffaizin@its.ac.id>

For questions or suggestions to improve this template, feel free to reach out via
the email above.

---

## 📄 License

Released under the **GNU GPL v3.0** — a free, copyleft license for software and
other kinds of works. See the [`LICENSE`](LICENSE) file for details.
