# v1.3.0 — 2026-12-26

- Added Serika as a selectable eighth theme with a dedicated cover, part opening, local contents motif, dossier, portrait, chapter banners and optional ornament.
- Added a harmonic analysis example, a switch-back test and nine indexed chapter illustrations. The previous seven parts keep their page numbers.
- Retained the v1.2.1 page-target fixes for sections, theorem boxes, and part labels.

# Changelog

## v1.2.1 - 2026-11-23

Maintenance, documentation, and internal-refactor release.  No rendering
change: the full QA suite and the demo book compile with identical page
counts, and the archive-corner dots were refactored with metric-preserving
macros.

### Added

- `LICENSE` (MIT, template code) and `ASSETS_NOTICE.md` (fan-use asset
  ownership notice) and a README notice block.
- `examples/reading-guide-demo.tex`, the first compiled coverage of
  `config/ba-readingguide.sty`.
- README sections for the document/Part/chapter authoring interfaces, the
  archive UI elements, a module map, reserved-option notes, and asset rules.

### Changed

- Renamed the ornament-box public environments from `tcolorbox1` ...
  `tcolorbox7` to `BAOrnamentSchale` ... `BAOrnamentAbydos`
  (`ba-ornament-boxes.sty` v1.1.0).  The old numeric names remain as
  deprecated aliases bound to identical styles.
- Factored the repeated archive-corner dot decoration into the shared macros
  `\BA@ArchiveDotsTheorem`, `\BA@ArchiveDotsCard`, and
  `\BA@ArchiveDotsDossier` in `config/ba-themes.sty`, preserving the exact
  historical metrics of each card family.
- Regenerated the two demo PDFs from their current v1.2.x sources and moved
  both into `examples/`.
- Recompressed the four largest Part CG files at unchanged 2480x3508
  resolution.
- Fixed stale generation notes in `ba-book.cls`, `config/ba-chapters.sty`,
  and `config/ba-themes.sty`, and removed the process memo from
  `COMPILE_TEST_REPORT.md`.
- Removed the ineffective `quote` key data from the demo chapters.  The key
  itself remains accepted for source compatibility.

### Removed

- Seven unreferenced asset files and the empty `assets/backgrounds` and
  `assets/icons` directories.
- Redundant `\makeatletter` wrappers and the contradictory standalone
  fallback blocks in `config/ba-assets.sty`, `config/ba-headerfooter.sty`,
  `config/ba-parttoc.sty`, and `config/ba-theorems.sty`.  These modules are
  internal class components and are always loaded in a fixed order.

## v1.2.0 - 2026-09-02

- Completed the final directory-density pass: Part, Chapter, and Section rows
  now follow a tighter book-style vertical rhythm close to the pre-v1.2
  contents, while retaining the v1.2 hierarchy, neutral global palette, themed
  local palettes, dotted leaders, and fixed page-number column.
- Reduced only directory typography and inter-entry skips; body typography,
  page geometry, numbering, hyperlink targets, and source interfaces are
  unchanged.
- Narrowed the Section number box from `4.2em` to `2.6em` in both global and
  local contents, removing the oversized horizontal gap before Section titles.
- Changed Part-appendix chapter entries from the textual form
  `Appendix A: Title` to the ordinary numbered-entry form `A  Title`; appendix
  identity in chapter openings, running structure, references, and counters is
  unchanged.
- Added the optional `parttoc=true` class option.  Every numbered `\part`
  automatically receives a local Chapter-and-Section contents page immediately
  after its existing CG gate; existing Part and chapter source needs no edits.
- Kept `parttoc=false` as the default for standalone single-Part notes and added
  the runtime switches `\BAPartTOCOn` and `\BAPartTOCOff`.
- Rebuilt the global contents as a neutral ink-and-youth-blue archive navigator,
  independent of the active school theme.
- Added seven school-specific local contents palettes and tiny native-TikZ line
  motifs.  No local contents page uses a frame, logo, CG, or background image.
- Made Trinity local contents entirely blue-grey; no gold is used at directory
  text size.
- Fixed both global and local contents depth at Section.  Subsections remain
  numbered in the body but are absent from every contents list.
- Added local-contents continuation headers and themed folios for long Parts.
- Removed the standalone Part Appendix gate page and the synthetic appendix
  group entry.  Appendix chapters now follow ordinary chapters directly while
  retaining `I.A`, `I.B`, ... identities and `A.1`, `A.2`, ... sections.
- Stopped the last Part collection before `\backmatter` and at end of document,
  preventing global reading guides from leaking into a local contents list.
- Aligned `\frontmatter`, `\mainmatter`, and `\backmatter` with the class's
  `openany` policy: front matter may use Roman folios and main matter restarts at
  Arabic page 1 without a decorated blank verso.
- Added compatibility, boundary, seven-theme, and multi-page contents regression
  sources under `qa/`.

## v1.1.3 - 2026-07-13

- Added the numbered `assumption` environment for formal standing hypotheses.
- Added the numbered `observation` environment for lightweight structural consequences.
- Connected both environments to the shared theorem counter, Hyperref anchors, and `cleveref` singular/plural names.
- Added theme-aware box styles built entirely from the existing `BATheme*` semantic palette, so both environments adapt automatically to Schale, Millennium, Gehenna, Trinity, Shanhaijing, Hyakkiyako, and Abydos.
- Expanded the theorem gallery and seven-theme demo to exercise the new environments.
- Added a dedicated cross-reference and seven-theme regression test.

## v1.1.2 - 2026-07-06

- Added `BAPartAppendices`, a local per-part appendix environment.
- Appendix chapters are numbered by part, for example `I.A`, `I.B`, and `II.A`.
- Appendix chapters do not consume the ordinary global chapter counter, so the next normal chapter keeps the expected chapter number.
- Section, equation, theorem, and header/footer labels follow the local appendix chapter number while appendix mode is active.
- Added `chapters/appendix01-analysis-tools.tex` and inserted a short compiled appendix test in `main.tex`.

## v1.1.1 - date not recorded - CG naming maintenance

- Standardized all theme default CG names to `assets/cg/<school>/part/<school>-part-default.jpg` and `assets/cg/<school>/chapter/<school>-chapter-default.jpg`.
- Converted Shanhaijing, Hyakkiyako, and Abydos part CG files from PNG to JPG so theme paths are consistent.
- Updated `ba-themes.sty`, `ba-assets.sty`, `main.tex`, examples, and README references to the new canonical paths.
- Preserved the older vertical Schale chapter placeholder as `schale-chapter-a4-archive.jpg`.
- Added `ASSET_MIGRATION_MAP.md` for future maintenance.


## v1.1 - 2026-06-11

First large theme-system upgrade.

- Added three first-class school themes: Shanhaijing, Hyakkiyako, and Abydos.
- Expanded `config/ba-themes.sty` from four hard-coded dispatcher branches to a registry-based seven-theme dispatcher.
- Added semantic palettes for jade/vermilion Shanhaijing, warm red/wisteria Hyakkiyako, and sand/oasis Abydos.
- Added default part/chapter background assets and transparent logo badges for the three new schools.
- Added three demonstration chapters and expanded `main.tex` plus `examples/multi-theme-demo.tex` to exercise all seven themes.
- Kept the theorem, proof, solution, header/footer, chapter banner, and archive-card interfaces compatible with v1.0.

## v1.0 - 2026-05-29

Stable template release.

### Added

- Stable class option interface: `lang`, `theme`, `flavor`, `solutions`, `nosolutions`, and `draft`.
- Public version macros: `\BAVersion` and `\BAReleaseDate`.
- Draft/light artwork fallback hook, so large CGs can be disabled while preserving layout.
- Solution toggle for the `solution` environment.
- In-document `Template Usage and Maintenance Manual` chapter.
- Complete `README.md` with compile instructions, class options, theme usage, theorem environments, reading guide commands, asset rules, and maintenance checklist.
- `CHANGELOG.md` and `VERSION` files.
- Example files for minimal usage, theme switching, theorem boxes, and solution hiding.

### Stabilized

- Multi-school theme system for Schale, Millennium, Gehenna, and Trinity.
- Cover, part pages, chapter banners, student dossier cards, mission boxes, and reading guide cards.
- Robust image fallbacks for missing cover, part, chapter, logo, and character assets.

### Release note

v1.0 is intended as the first reusable full template version.  Future versions should add features through `config/` modules and avoid growing `main.tex` into a template engine.

## v0.8.5 - 2026-05-29

- Added the annotated bibliography and reading guide module.
- Added `chapters/annotated-bibliography.tex` as a final guide chapter.

## v0.8.4 - 2026-05-29

- Added preface and part introduction boxes.
- Improved the full-book structure around table of contents, parts, and final guide.

## v0.8.3c - 2026-05-29

- Added real student portrait PNGs for Arona, Yuuka, Hina, and Mika.

## v0.8.3 - 2026-05-28

- Added Schale, Millennium, Gehenna, and Trinity theme switching.
- Added multi-school CG and logo asset paths.

## Earlier prototype line

- Built the base book class, Schale palette, theorem boxes, chapter CG system, student archive UI, and header/footer system.
