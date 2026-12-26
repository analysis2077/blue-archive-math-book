# BA Ornament Boxes v1.2.0

`ba-ornament-boxes.sty` is an optional, independent ornament-box package for
short quotations, reflections, mottos, and otherwise unclassified short text.
It does not use the active BA school theme, theorem styles, counters, logos, or
external image files.

## Installation

Place `ba-ornament-boxes.sty` beside `ba-book.cls` and add this line after the
document class declaration:

```latex
\usepackage{ba-ornament-boxes}
```

Removing that line disables the entire ornament system. No change to
`ba-book.cls` or any file under `config/` is required.

## Environment map

| Environment | School design | Main ornament language |
| --- | --- | --- |
| `BAOrnamentSchale` | Schale | Archive HUD, halo, scan ticks |
| `BAOrnamentMillennium` | Millennium | Circuits, nodes, hexagonal cores |
| `BAOrnamentTrinity` | Trinity | Pointed arches, rose window, wing lines |
| `BAOrnamentGehenna` | Gehenna | Broken inner rules, armour corners, horns, flames |
| `BAOrnamentShanhaijing` | Shanhaijing | Meanders, jade bi discs, seals, cloud lines |
| `BAOrnamentHyakkiyako` | Hyakkiyako | Seigaiha waves, blossom, geometric knot |
| `BAOrnamentAbydos` | Abydos | Sun, dunes, ruin triangles, sand points |
| `BAOrnamentSerika` | Serika | Tilted halo and twin ribbon marks |

The v1.0.0 numeric names `tcolorbox1` ... `tcolorbox7` remain available as
deprecated aliases bound to identical styles; existing sources keep working,
and new sources should use the named environments.

## Basic use

```latex
\begin{BAOrnamentTrinity}[fontupper=\normalfont\normalsize\itshape]
Be still, and know that I am God.
\end{BAOrnamentTrinity}
```

Every environment has these defaults:

- total box height `28mm`;
- width `\linewidth`;
- centered horizontal and vertical alignment;
- no title, number, counter, or cross-reference type;
- standard rectangular outer frame;
- unbreakable tcolorbox behaviour;
- `6pt` flexible space before and after the box.

The optional argument is passed to `tcolorbox` after the package defaults, so a
local override wins:

```latex
\begin{BAOrnamentShanhaijing}[height=34mm,fontupper=\small]
A slightly longer reflection may occupy two short lines.
\end{BAOrnamentShanhaijing}
```

The package also exposes two global height commands:

```latex
\BASetOrnamentBoxHeight{30mm}
\BAResetOrnamentBoxHeight % returns to 28mm
```

## Content limits

The fixed-height environments are intended for one short line or two compact
lines. Use a local height override for longer text. They are not paragraph,
theorem, proof, or exercise containers.

## Dependencies and isolation

The package loads only `xcolor`, `tikz` with the `calc` library, and
`tcolorbox` with the `skins` library. All owned colours and macros use the
`BAOB` prefix; TikZ and tcolorbox styles use the `ba ornament/` namespace. The
eight environments can therefore be used under any active BA school theme.

See `examples/ornament-boxes-demo.tex` and `examples/ornament-boxes-demo.pdf`
for the BA v1.2.0 integration example.
