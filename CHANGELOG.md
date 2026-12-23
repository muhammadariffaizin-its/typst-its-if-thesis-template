# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- `sidang-proposal` option in the undergraduate template to add the proposal seminar approval page when `proposal` is `true`

### Changed
- Undergraduate `proposal: true` now shows the Indonesian and English approval pages, titled "Proposal Tugas Akhir" / "Final Project Proposal", instead of only the seminar approval page
- Undergraduate template: the co-supervisor is optional and any number of examiners is supported

## [0.1.2] - 2026-11-29

### Added
- `blank-page-filler` option (with `blank-page-text`) to start every cover, page-numbering restart and level-1 heading on an odd page, filling the skipped even page with "(Halaman ini sengaja dikosongkan)"
- `restart-page-numbering` helper that restarts roman/arabic page numbering while keeping mirrored margins correct
- `its-apa.csl` citation style: APA 7th edition following the ITS final project guide (2022), adapted for Indonesian ("dkk.", "dan", "t.t.", "hlm.", "Diakses pada ..., dari")
- README documentation for the `proposal` and `blank-page-filler` flags

### Changed
- Master's front-matter pages (approval, originality, dedication, foreword, abstracts) are now headings, so they follow the odd-page rule, without appearing in the table of contents
- Originality and AI code of conduct pages use inside/outside margins instead of fixed left/right margins
- Bibliography uses `its-apa.csl` instead of the built-in `apa` style

### Removed
- Global `#show "et al.": "dkk"` and `#show " & ": " dan "` text replacements, which also rewrote ordinary body text

### Fixed
- Inside/outside (binding) margins were swapped on odd and even pages after the page counter was reset
- Bibliography sample data: invalid DOI, author name with a leading backtick (now `` {\`{}}Arif ``), acronym casing in a conference title, and a conference paper rendered with a duplicated title and missing pages (now `@inbook`)

## [0.1.1] - 2026-07-19

### Added
- Add code of conduct for generative AI and AI assisted usage for undergraduate thesis
- Update undergraduate template to follow the latest templates
- Add examples of appendix and writer biography
- Add profile picture resource for undergraduate thesis

### Changed
- Makefile commands improvement for better cross-platform compatibility
- Update build PDF with latest templates
- Change "dosen pembimbing 2" to "ko-pembimbing" in undergraduate thesis

### Fixed
- Table of contents wrong numbering and prefix
- Page number position for odd and even pages
- Build PDF generation issues

## [0.1.0] - Initial Release

Initial release of ITS-IF-THESIS-TYPST template supporting both Master's and Undergraduate thesis formats.
