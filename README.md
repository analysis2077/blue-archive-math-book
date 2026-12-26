# Blue Archive Mathematical Book Template

**v1.3.0** (2026-12-26)

> **Notice.** This is an unofficial fan work. Blue Archive game artwork,
> logos, and character assets under `assets/` remain the property of their
> rights holders (Nexon Games / Yostar) and are for personal, non-commercial
> use only; see `ASSETS_NOTICE.md`. The LaTeX template code itself is
> released under the MIT License; see `LICENSE`.

This is a reusable XeLaTeX `book` template with eight themes.
Schale, Millennium, Gehenna, Trinity, Shanhaijing, Hyakkiyako, Abydos, and Serika.

## 八主题书册快速上手

用 XeLaTeX 编译 `main.tex`。原有七个 Part 的顺序不变，第八部分是调和分析。只想看芹香主题时，可在项目根目录执行 `latexmk -xelatex examples/serika.tex`。

```latex
\clearpage
\BAPartSetup{theme=serika}
\part{Harmonic Analysis}
\BAChapterSetup{
  theme=serika, image={\SerikaBand{01}},
  mission={How do partial sums approximate a periodic function?}
}
\chapter{Fourier Series on the Circle}
```

- 在有内容的页面结束后切换主题，先用 `\clearpage` 输出上一页，确保页眉和页脚沿用原主题。
- 默认使用 P1 扉页和第一张横幅。`\SerikaBand{01}` 至 `\SerikaBand{09}` 对应已裁好的九张图。使用 `\BAChapterBriefing` 可显示芹香档案卡，完整示例见 `chapters/chapter08-harmonic-analysis.tex`。
- 整本书使用芹香封面时，在 `\documentclass` 和 `\BASetup` 都选 `theme=serika`，删除原封面路径，让主题自动选图。芹香封面和扉页使用方形图片，章首使用 210 × 88 mm 横幅。
- 需要短引文装饰框时可加载 `\usepackage{ba-ornament-boxes}` 并使用 `BAOrnamentSerika` 环境。八套主题仍共用原来的定理、证明、练习和解答环境。
- `SERIKA_ASSETS.md` 记录插画文件名、原始尺寸和裁切位置。`qa/serika-switch.tex` 演示芹香与阿拜多斯来回切换。

## Compile

Run from the project root:

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
```

Local Part contents use an auxiliary `.ptc` file and therefore need multiple
XeLaTeX passes. `latexmk` handles those passes automatically.

## Class options

```latex
\documentclass[
  lang=en,
  theme=schale,
  flavor=normal,
  solutions=true,
  draft=false,
  parttoc=false
]{ba-book}
```

- `theme`: `schale`, `millennium`, `gehenna`, `trinity`, `shanhaijing`,
  `hyakkiyako`, `abydos`, or `serika`.
- `flavor`: `light`, `normal`, or `heavy`. (`heavy` is currently a reserved
  placeholder and behaves exactly like `normal`; `lang` is likewise reserved
  for future localization and only English strings ship today.)
- `solutions=true` / `solutions=false`, or the shorthand `nosolutions`.
- `draft=true` disables artwork while preserving the mathematical layout.
- `parttoc=true` automatically prints a local contents list after every
  numbered Part page. The default is `false` for standalone Part notes.

## Collected and standalone builds

A collected book needs only one class-option change:

```latex
\documentclass[theme=schale,parttoc=true]{ba-book}
```

Existing Part source remains unchanged:

```latex
\BAPartSetup{
  theme=trinity,
  image={assets/cg/trinity/part/trinity-part-default.jpg}
}
\part{Advanced Complex Analysis}
\BAPartIntro{...}
\input{chapters/chapter01}
\input{chapters/chapter02}
```

The output order is automatic:

```text
Part CG gate
Part contents (Chapter + Section)
Part introduction
Chapter source
Part appendices
```

For a standalone one-Part note, omit `parttoc=true`; the same Part source then
compiles with no redundant local contents. Runtime switches are also available:

```latex
\BAPartTOCOn
\BAPartTOCOff
```

They take effect at Part boundaries.

## Contents depth and page numbering

Both the global and local contents show Part/Chapter/Section structure as
applicable. Subsections remain numbered in the body but never appear in a
contents list.

For Roman front matter and Arabic main matter:

```latex
\begin{document}
\frontmatter
\maketitle

\begin{BAPreface}
  ...
\end{BAPreface}

\tableofcontents
\mainmatter

% Parts and chapters
\end{document}
```

The first numbered Part begins at Arabic page 1.

## Part appendices

The v1.1.x interface remains valid:

```latex
\begin{BAPartAppendices}[Analysis Appendices]
  \BAChapterSetup{...}
  \chapter{Auxiliary Results}
  \section{Compactness lemmas}
\end{BAPartAppendices}
```

In v1.2.0 the optional title is accepted for source compatibility but does not
produce a gate page or a synthetic contents entry. The appendix chapter follows
the ordinary chapters directly and appears as `A  Auxiliary Results` in both
contents systems. The chapter-opening page still identifies it explicitly as an
appendix.

## Directory visual system

- The global contents is neutral ink with a fixed youthful-blue hairline.
- Local contents inherit the current Part theme.
- Part, Chapter, and Section rows use a compact book-style rhythm suited to
  long research notes; the hierarchy remains visible through weight, colour,
  and indentation rather than large vertical gaps.
- Section labels use a compact number column: `1.1`, `1.10`, and `A.1` sit close
  to their titles without changing the established Section indentation.
- Trinity uses blue-grey only, never gold.
- Local pages use white space, fine rules, and one tiny abstract TikZ motif.
- No local contents page uses a frame, school logo, CG, or background image.
- Long local contents break naturally and receive a continuation header.

## Mathematical environments

The public numbered interfaces are:

```text
definition, assumption, theorem, lemma, proposition, corollary,
observation, example, exercise, problem, remark
```

The unnumbered strategic interfaces are `proofidea` and `solution`; ordinary
`proof` remains close to the standard `amsthm` presentation. Environments use
the active semantic school palette and share the established theorem counter.

## Theme switching

Use `\BAPartSetup` before a Part or the public theme commands in a document:

```latex
\BAPartSetup{theme=gehenna}
\part{Modern PDE}

\BATheme{trinity}
```

Every visual module reads the semantic aliases defined in
`config/ba-themes.sty`. Directory-specific aliases are
`BAThemeTOCTitle`, `BAThemeTOCText`, `BAThemeTOCAccent`, and
`BAThemeTOCLine`.

## Document setup interface

`\BASetup{...}` before `\begin{document}` accepts:

| Key | Effect |
|---|---|
| `title`, `subtitle`, `author`, `affiliation`, `date` | cover text and PDF metadata |
| `coverimage` | full-bleed cover CG path |
| `theme` | applies a school theme immediately and refreshes the default cover image |

`coverstudent` and `coverquote` are still accepted but currently produce no
output; they are reserved for a future cover variant.

## Chapter authoring interface

A chapter file starts with metadata and then the chapter command:

```latex
\BAChapterSetup{
  theme   = trinity,           % optional; switches the school theme now
  image   = {assets/cg/trinity/chapter/trinity-chapter-default.jpg},
  student = {Mika},            % default dossier name if the briefing omits one
  mission = {State the goal of this chapter in one line.},  % banner text
  label   = {TRINITY MISSION}  % small tag above the chapter number
}
\chapter{Holomorphic Functions}

\BAChapterBriefing{ ...student keys... }{ ...mission keys... }
```

`\BAChapterBriefing{student}{mission}` is the compatibility name for
`\BAChapterDossier{student}{mission}`; both render one unified dossier card.
`\BAChapterSetup` deliberately resets chapter metadata to safe defaults first,
so one chapter's data cannot leak into the next.

Student keys (first argument):

| Key | Effect |
|---|---|
| `name`, `school`, `role`, `focus`, `advice`, `duty` | dossier text fields |
| `image` | avatar path; empty or missing files fall back to a built-in vector avatar |

Mission keys (second argument):

| Key | Effect |
|---|---|
| `dossier` (alias `dossier title`) | card title |
| `title` | mission-board heading |
| `objective`, `prerequisites` (alias `prereq`), `output` | dossier text fields |
| `route` | usually a chain of `\BACheckpoint{01}{...}` items |

Part metadata uses `\BAPartSetup{theme=..., image=...}` before `\part`.
For source-compatibility reasons the keys `quote` (`\BAChapterSetup`) and
`subtitle` / `label` (`\BAPartSetup`) are accepted but currently produce no
output.

## Archive UI elements

- `\BACheckpoint{01}{text}` — numbered route item (use inside `route`).
- `\BASuccessItem{text}` — check-mark line (use inside `BAMissionComplete`).
- `\begin{BAMission}[title]...\end{BAMission}` or
  `\BALocalMission[title]{text}` — small local mission card.
- `\begin{BAMissionComplete}[title]...\end{BAMissionComplete}` — summary card.
- `\BAArchiveNote[title]{text}` — neutral archive note.
- `\BAStudentCard[keys]{...}` and `\BAMissionBoardCard[keys]{...}` — standalone
  cards kept for compatibility; the unified `\BAChapterBriefing` dossier is
  preferred.

Copy-ready snippets live in `examples/student-archive-snippets.tex`.

## Annotated reading guide module

`config/ba-readingguide.sty` provides compact annotated-bibliography boxes;
a worked example is `examples/reading-guide-demo.tex`:

- `\begin{BAReadingGuideIntro}[title]` — module introduction card.
- `\begin{BAReadingRole}[title]` — role-of-this-area card.
- `\BABookEntry{author}{title}{level}{annotation}` — one annotated book entry.
- `\BAReadingLevelName{level}{name}` — level badge line.
- `\begin{BAReadingPath}[title]`, `\BAPath{name}`, `\BATargetLine{text}` —
  suggested-route card contents.

## Optional ornament-box package

`ba-ornament-boxes.sty` is an independent, theme-free package of eight
fixed-height quotation boxes `BAOrnamentSchale` ... `BAOrnamentSerika` plus
`\BASetOrnamentBoxHeight` / `\BAResetOrnamentBoxHeight`.  The older numeric
names `tcolorbox1` ... `tcolorbox7` remain as deprecated aliases. See
`ORNAMENT_BOXES_README.md` and `examples/ornament-boxes-demo.tex`.

## Module map

| File | Role |
|---|---|
| `ba-book.cls` | class options, version macros, module loading |
| `config/ba-colors.sty` | Schale base palette and neutral global-contents palette |
| `config/ba-themes.sty` | eight-theme semantic palettes, logos, theme dispatcher |
| `config/ba-assets.sty` | `\BASetup`/`\BAPartSetup`/`\BAChapterSetup` keys and image fallbacks |
| `config/ba-chapters.sty` | cover, Part gates, chapter banners, per-Part appendices, `\part` hooks |
| `config/ba-headerfooter.sty` | ordinary and contents page styles |
| `config/ba-parttoc.sty` | global and per-Part contents systems |
| `config/ba-archive.sty` | dossier, student, mission, preface, and Part-intro UI |
| `config/ba-readingguide.sty` | annotated reading-guide boxes |
| `config/ba-boxes.sty` | theorem box visual styles (loaded by `ba-theorems`) |
| `config/ba-theorems.sty` | theorem environments, counters, `cleveref` names |
| `ba-ornament-boxes.sty` | optional independent ornament package |

## Important files

- `ba-book.cls`: class options, version, depth, and module loading.
- `config/ba-parttoc.sty`: global/local contents collection, typography, and
  minimal motifs.
- `config/ba-themes.sty`: eight-theme palette registry and directory aliases.
- `config/ba-headerfooter.sty`: ordinary, global-ToC, and local-ToC page styles.
- `config/ba-chapters.sty`: cover, Part, chapter, automatic ToC hooks, and
  inline per-Part appendices.
- `qa/parttoc-regression.tex`: depth, appendix, and back-matter boundary test.
- `qa/parttoc-off-compatibility.tex`: unmodified v1.1-style source test.
- `qa/parttoc-long-break.tex`: multi-page local contents test.
- `qa/parttoc-number-width.tex`: `10.12` and `A.12` compact-label test.
- `examples/minimal-book.tex`: smallest standalone build.
- `examples/student-archive-snippets.tex`: copy-ready dossier snippets.
- `examples/reading-guide-demo.tex`: annotated reading-guide module demo.
- `MIGRATION_v1.2.0.md`: concise migration instructions.
- `COMPILE_TEST_REPORT.md`: validation record for this release.
- `ASSETS_NOTICE.md`: asset ownership and fan-use notice.

## Asset paths

The original seven themes use the following paths.

```text
assets/cg/<school>/part/<school>-part-default.jpg
assets/cg/<school>/chapter/<school>-chapter-default.jpg
assets/school-logos/<school>/<school>-logo-*.png
```

Keep new filenames lowercase and stable. Missing artwork falls back to the
active theme defaults and then to a pure TikZ placeholder.
