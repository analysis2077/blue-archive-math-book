# Compile and release test report - v1.2.0

## Scope

This release upgrades the complete Blue Archive book template with an optional,
automatic per-Part contents system, a neutral global contents design, seven
school-specific local contents designs, inline per-Part appendices, and the
final compact directory-density pass.

## Build environment

- XeTeX: 3.141592653-2.6-0.999995, TeX Live 2023/Debian
- `latexmk`: 4.83
- Paper size: A4
- Validation date: 2026-09-02

All targets used:

```text
latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error <file>
```

## Successful targets

| Target | Pages | Purpose |
|---|---:|---|
| `main.tex` | 43 | Full seven-school visual and integration build |
| `qa/parttoc-regression.tex` | 13 | Depth, appendix, Part isolation, back-matter boundary, and Trinity no-gold test |
| `qa/parttoc-off-compatibility.tex` | 6 | Old v1.1-style source with the local directory option omitted |
| `qa/parttoc-long-break.tex` | 16 | Sixty Sections and a two-page local directory |
| `qa/parttoc-number-width.tex` | 6 | Two-digit Chapter/Section labels and appendix-label alignment |
| `examples/minimal-book.tex` | 4 | Minimal standalone build with local directories disabled by default |
| `examples/multi-theme-demo.tex` | 23 | Multi-theme collected-book example with automatic local directories |

## Structural assertions

- `parttoc=true` inserts a local contents page after each numbered Part gate;
  no manual `\startcontents` or `\printcontents` command is required.
- `parttoc=false` is the default and creates no `.ptc` file or local contents
  page in the compatibility build.
- The global contents shows Part, Chapter, and Section entries.
- Every local contents shows Chapter and Section entries for its own Part only.
- Numbered Subsections remain in the body but are absent from both contents
  systems, including the 60-Section stress build.
- A legacy `BAPartAppendices` optional title is accepted but produces neither a
  separate gate page nor a synthetic contents entry.
- Appendix chapters follow ordinary Part chapters directly and remain visible
  in both contents systems.
- `\backmatter` stops the last local collection: `Global Reading Guide` appears
  in the global contents but not in the final Trinity Part contents.
- Roman front-matter folios and Arabic main-matter folios converge correctly;
  the first numbered Part starts at Arabic page 1.
- The global and local entry styles use independent `titletoc` entry names, so
  local theme colours cannot be written into or leak through the global `.toc`.
- The compact entry styles affect only contents typography and spacing; body
  typography, numbering, page geometry, links, and source interfaces are
  unchanged.
- Global and local Section number boxes safely accommodate the stress-test
  labels through `1.60`, while their titles begin `1.6em` closer to the labels.
- Part-appendix chapters use the same numbered contents layout as ordinary
  chapters: the test appendix is shown as label `A` plus its short title, with
  no textual `Appendix A:` prefix.

## Log and visual inspection

- No LaTeX or package errors.
- No undefined controls or unresolved references.
- No multiply defined labels or duplicate Hyperref destinations.
- No overfull horizontal or vertical boxes in the seven release targets.
- The only package warnings are the intentional Hyperref `Draft mode on`
  notices in the four artwork-free QA sources. The full demo retains a few
  harmless underfull archive-card lines that are unrelated to the contents
  system; no contents entry is underfull or overfull.
- The full global contents, all seven school local contents, both pages of the
  long local contents, and the inline appendix transition were rendered to PNG
  and visually inspected.
- The 60-Section stress source remains cleanly breakable: the first global
  contents page carries 45 Sections and the first local contents page carries
  46 Sections without overlap, clipping, or a damaged page-number column.
- Trinity local contents uses blue-grey only; no gold appears in its title,
  entries, rules, motif, or folio.
- Local contents pages contain no frame, school logo, CG, or background image.

## Result

The v1.2.0 source, auxiliary-directory lifecycle, final PDFs, and migration path
are release-ready under XeLaTeX/`latexmk`.

## v1.2.1 revalidation - 2026-11-23

Build environment: XeTeX 3.141592653-2.6-0.999998, TeX Live 2026 (Windows),
`latexmk` 4.88.  All sixteen targets were rebuilt with the standard command.

| Target | Pages | Note |
|---|---:|---|
| `main.tex` | 43 | identical to the v1.2.0 validation |
| `examples/minimal-book.tex` | 4 | identical |
| `examples/multi-theme-demo.tex` | 23 | identical |
| `examples/solution-mode-demo.tex` | 2 | clean build |
| `examples/theorem-box-demo.tex` | 3 | clean build |
| `examples/assumption-observation-demo.tex` | 5 | clean build |
| `examples/ornament-boxes-demo.tex` | 3 | now uses the `BAOrnament*` names |
| `examples/reading-guide-demo.tex` | 2 | new v1.2.x reading-guide coverage |
| `qa/assumption-observation-breakable.tex` | 3 | clean build |
| `qa/ornament-boxes-metrics.tex` | 1 | exact 28 mm height assertions still pass |
| `qa/ornament-boxes-standalone.tex` | 1 | exercises the deprecated `tcolorbox1..7` aliases |
| `qa/ornament-boxes-stress.tex` | 7 | deprecated alias path, 56 boxes |
| `qa/parttoc-long-break.tex` | 16 | identical |
| `qa/parttoc-number-width.tex` | 6 | identical |
| `qa/parttoc-off-compatibility.tex` | 6 | identical |
| `qa/parttoc-regression.tex` | 13 | identical |

Refactor equivalence evidence:

- All 43 pages of `main.pdf` were rasterized at 100 dpi and compared page by
  page against the pre-refactor v1.2.x build.  Pages 3--43 are pixel-identical.
  Pages 1--2 differ only in the release string `v1.2.0` -> `v1.2.1`
  (53 and 57 pixels respectively).
- No LaTeX errors, no undefined references, and no overfull boxes beyond the
  pre-existing underfull archive-card notices in any of the sixteen targets.
