# BA Ornament Boxes v1.0.0 - Test Report

Test date: 2026-08-08  
Target template: Blue Archive Mathematical Book v1.1.3 (2026-07-13)  
Engine: XeLaTeX, TeX Live 2023  
Detected `tcolorbox`: 6.2.0

## Result

`ba-ornament-boxes.sty` passes standalone, metric, stress, BA integration,
visual, and baseline-regression tests. No package-owned error, warning,
overfull box, underfull box, undefined control sequence, or duplicate
definition remains in the final test logs.

## Test matrix

| Test | Scope | Result |
| --- | --- | --- |
| Standalone package | `article` class, all seven environments | Pass; 1 A4 page; clean log |
| Exact height | Seven isolated default boxes | Pass; every measured height is `79.66771pt`, exactly `28mm` |
| Height API | Global `30mm`, reset to `28mm`, local `height=34mm` | Pass |
| Stress | 8 cycles x 7 designs = 56 boxes | Pass; 7 pages; clean log |
| BA v1.1.3 chapter page | Ornament between chapter card and dossier | Pass; both remain on one page without collision |
| Cross-theme use | Trinity ornament inside active Gehenna chapter | Pass; ornament retains independent gold-blue palette |
| Seven-style gallery | All seven designs under one active BA theme | Pass; no theme leakage |
| Existing theorem system | Ornament between `theorem` and `observation` | Pass; theorem counter unchanged by the ornament |
| Local content | Italic quotation, inline math, two-line text | Pass |
| Local width | Ornament inside a `0.74\linewidth` minipage | Pass; width follows local `\linewidth` |
| Original BA main file | Unmodified `main.tex` from v1.1.3 | Pass; 38 pages; original underfull text notices only |

## Visual inspection

The final three-page BA demo was rendered to PNG at 150 dpi and inspected page
by page. The following points were confirmed:

- all text is horizontally and vertically centered;
- all seven ornaments remain inside their frame bounding boxes;
- the Hyakkiyako wave loops are clipped correctly;
- the Trinity arches, rose window, and lower wing lines do not enter the text
  safety zone;
- the Gehenna corner fills and flame paths do not cover body text;
- the Shanhaijing meanders and jade discs remain legible at normal page scale;
- the Abydos sun and dunes remain distinct from the Schale halo;
- the 34 mm override scales the frame-relative ornaments correctly;
- no text, frame, dossier, theorem box, header, or footer is clipped.

## Compatibility audit

The final package:

- does not read or assign any `BATheme*` colour;
- does not modify `ba-book.cls` or any existing `config/*.sty` file;
- does not define or touch a counter;
- does not redefine `theorem`, `assumption`, `observation`, or proof behaviour;
- does not require a logo, icon font, ornament font, raster image, or PDF asset;
- uses `BAOB*` for owned colours, lengths, and internal drawing commands;
- uses `ba ornament/` for owned TikZ and tcolorbox styles;
- introduces only the requested public environments `tcolorbox1` through
  `tcolorbox7` and the two documented height commands.

## Unbreakable behaviour

Ordinary `tcolorbox` instances are unbreakable by default. The package does not
load or enable the breakable library in standalone use, and every environment
has a fixed total height. The stress PDF confirms that each complete box moves
as one unit at page boundaries.

## Files used for regression

- `examples/ornament-boxes-demo.tex`: complete BA v1.1.3 integration and visual
  demonstration;
- `qa/ornament-boxes-standalone.tex`: class-independent smoke test;
- `qa/ornament-boxes-metrics.tex`: exact-height assertions and height API;
- `qa/ornament-boxes-stress.tex`: 56-box stress test.
