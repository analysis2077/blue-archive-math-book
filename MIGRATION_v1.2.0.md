# Migrating existing Part notes to v1.2.0

## Single-Part note

No source change is required.  `parttoc` defaults to `false`, so an existing
single-Part document keeps its previous structure.

## Collected multi-Part book

Add one class option:

```latex
\documentclass[...,parttoc=true]{ba-book}
```

Then copy the existing Part blocks in their original order.  Do not insert
`\startcontents`, `\printcontents`, or a manual local-directory command.

## Roman front matter and Arabic body

Add at most two structural lines around the existing front matter:

```latex
\frontmatter
% title, preface, global contents
\mainmatter
% first Part
```

## Existing Part appendix source

Keep `BAPartAppendices` unchanged.  Its optional title is harmless but no longer
creates a separate page.  It may be removed later for cleanliness:

```latex
\begin{BAPartAppendices}
  ...
\end{BAPartAppendices}
```

## Expected compile sequence

Use `latexmk -xelatex`.  A manual XeLaTeX workflow normally needs three passes
after enabling Part contents because the global `.toc`, partial `.ptc`, page
numbers, and hyperlinks must converge.
