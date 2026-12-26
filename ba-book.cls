% ba-book.cls -- Blue Archive Mathematical Book Class, v1.3.0
% Reusable multi-school mathematical book template: eight themes,
% automatic per-Part contents (parttoc), local per-part appendices, cover/Part/
% chapter artwork with fallbacks, theorem-like environments, solution toggles,
% draft mode, documentation, examples, and QA sources.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ba-book}[2026/12/26 v1.3.0 Blue Archive Mathematical Book Template]

% -----------------------------------------------------------------------------
% Version and class options
% -----------------------------------------------------------------------------
\RequirePackage{kvoptions}
\RequirePackage{etoolbox}

\newcommand{\BAVersion}{v1.3.0}
\newcommand{\BAReleaseDate}{2026/12/26}

\SetupKeyvalOptions{family=BABook,prefix=BA@opt@}
\DeclareStringOption[en]{lang}
\DeclareStringOption[schale]{theme}
\DeclareStringOption[normal]{flavor}
\DeclareBoolOption[true]{solutions}
\DeclareComplementaryOption{nosolutions}{solutions}
\DeclareBoolOption[false]{draft}
\DeclareBoolOption[false]{parttoc}
\ProcessKeyvalOptions*\relax

\newif\ifBASolutions
\ifBA@opt@solutions\BASolutionstrue\else\BASolutionsfalse\fi

\newif\ifBADraftMode
\ifBA@opt@draft\BADraftModetrue\else\BADraftModefalse\fi

\newif\ifBAPartTOC
\ifBA@opt@parttoc\BAPartTOCtrue\else\BAPartTOCfalse\fi

\newcommand{\BAFlavorMode}{\BA@opt@flavor}
\newcommand{\BALanguageMode}{\BA@opt@lang}
\newcommand{\BADefaultTheme}{\BA@opt@theme}

% Artwork is active in normal/heavy flavor and disabled in draft/light mode.
% The visual modules call this small hook instead of testing files directly.
\newcommand{\BAIfArtworkTF}[2]{%
  \ifBADraftMode
    #2%
  \else
    \ifdefstring{\BA@opt@flavor}{light}{#2}{#1}%
  \fi
}

% -----------------------------------------------------------------------------
% Base class
% -----------------------------------------------------------------------------
\LoadClass[11pt,openany]{book}

% The class is intentionally open-any.  Match the front/main/back-matter
% transitions to that policy so switching from Roman to Arabic numbering does
% not create a decorated blank verso page.
\renewcommand{\frontmatter}{\clearpage\@mainmatterfalse\pagenumbering{roman}}
\renewcommand{\mainmatter}{\clearpage\@mainmattertrue\pagenumbering{arabic}}
\renewcommand{\backmatter}{\clearpage\@mainmatterfalse}

% -----------------------------------------------------------------------------
% Required core packages
% -----------------------------------------------------------------------------
\RequirePackage[a4paper,left=28mm,right=28mm,top=28mm,bottom=30mm]{geometry}
\RequirePackage{xcolor}
\RequirePackage{amsmath,amssymb,amsthm,mathtools}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage[most]{tcolorbox}
\RequirePackage{enumitem}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage{array,tabularx,booktabs,colortbl}

% -----------------------------------------------------------------------------
% Colour layer and v1.1 semantic eight-theme theme foundation
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-colors}
\RequirePackage{config/ba-themes}
\edef\BA@DefaultThemeName{\BA@opt@theme}
\expandafter\BATheme\expandafter{\BA@DefaultThemeName}

% -----------------------------------------------------------------------------
% Basic book behaviour
% -----------------------------------------------------------------------------
\setcounter{secnumdepth}{3}
% Both the global and the optional per-Part contents stop at Section.
% Subsections remain numbered in the body but never enter either contents list.
\setcounter{tocdepth}{1}
\numberwithin{equation}{chapter}
\raggedbottom

\renewcommand{\chaptermark}[1]{\markboth{\thechapter\quad #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\quad #1}}

% -----------------------------------------------------------------------------
% Title colour system: simple themed titles for ordinary body pages.
% -----------------------------------------------------------------------------
\titleformat{\part}[display]
  {\normalfont\centering\Huge\bfseries\color{BAThemeDark}}
  {\color{BAThemePrimary}\Large Part~\thepart}
  {1ex}
  {\titlerule[0.8pt]\vspace{1.5ex}}
  [\vspace{1.5ex}{\color{BAThemeLine}\titlerule[0.6pt]}]

\titleformat{\chapter}[display]
  {\normalfont\huge\bfseries\color{BAThemeDark}}
  {\color{BAThemePrimary}\Large\chaptertitlename\ \thechapter}
  {0.8ex}
  {{\color{BAThemeLine}\titlerule[0.7pt]}\vspace{1.2ex}}
  [\vspace{1.2ex}{\color{BAThemeLine}\titlerule[0.45pt]}]

\titleformat{name=\chapter,numberless}[display]
  {\normalfont\huge\bfseries\color{BAThemeDark}}
  {}
  {0pt}
  {{\color{BAThemeLine}\titlerule[0.7pt]}\vspace{1.2ex}}
  [\vspace{1.2ex}{\color{BAThemeLine}\titlerule[0.45pt]}]

\titleformat{\section}
  {\normalfont\Large\bfseries\color{BAThemeSecondary}}
  {\textcolor{BAThemePrimary}{\thesection}}
  {0.75em}
  {}

\titleformat{\subsection}
  {\normalfont\large\bfseries\color{BAThemeSecondary!85!black}}
  {\textcolor{BAThemePrimary}{\thesubsection}}
  {0.75em}
  {}

\titlespacing*{\chapter}{0pt}{-0.5ex}{2.2ex}
\titlespacing*{\section}{0pt}{2.0ex plus 0.5ex minus 0.2ex}{0.9ex}
\titlespacing*{\subsection}{0pt}{1.6ex plus 0.4ex minus 0.2ex}{0.7ex}

% -----------------------------------------------------------------------------
% Lists: blue bullets, compact spacing, no oversized decoration.
% -----------------------------------------------------------------------------
\setlist[itemize]{leftmargin=*,topsep=0.35em,itemsep=0.15em}
\setlist[itemize,1]{label=\textcolor{BAThemePrimary}{\scriptsize$\blacktriangleright$}}
\setlist[itemize,2]{label=\textcolor{BAThemeSecondary}{\scriptsize$\circ$}}
\setlist[enumerate]{leftmargin=*,topsep=0.35em,itemsep=0.15em,label=\textcolor{BAThemePrimary}{\arabic*.}}

% -----------------------------------------------------------------------------
% Tables: subtle blue fine rules for ordinary tables and booktabs.
% -----------------------------------------------------------------------------
\arrayrulecolor{BAThemeLine}
\setlength{\arrayrulewidth}{0.45pt}
\setlength{\heavyrulewidth}{0.08em}
\setlength{\lightrulewidth}{0.045em}
\setlength{\cmidrulewidth}{0.035em}
\newcommand{\BATableRuleColor}{\arrayrulecolor{BAThemeLine}}
\newcolumntype{Y}{>{\raggedright\arraybackslash}X}

% -----------------------------------------------------------------------------
% Hyperlinks: must be loaded before cleveref/theorem names.
% -----------------------------------------------------------------------------
\RequirePackage{hyperref}
% Keep the target on the heading's first line across automatic page breaks.
\ifdefined\MakeLinkTarget
  \renewcommand*{\ttl@Hy@refstepcounter}[1]{%
    \LinkTargetOff\refstepcounter{#1}\LinkTargetOn
    \def\ttl@Hy@saveanchor{\AddToHookNext{para/begin}{\MakeLinkTarget{#1}}}%
  }
\fi
\hypersetup{
  colorlinks=true,
  linkcolor=BAThemeSecondary,
  citecolor=BAThemeSecondary,
  urlcolor=BAThemePrimary!75!black,
  filecolor=BAThemeSecondary,
  pdfcreator={LaTeX with ba-book.cls v1.3.0},
  pdfproducer={XeLaTeX}
}

% -----------------------------------------------------------------------------
% v1.1 Cover, Part, and Chapter Layout
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-chapters}

% -----------------------------------------------------------------------------
% v1.1 Header/Footer System
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-headerfooter}

% -----------------------------------------------------------------------------
% v1.2 Global and per-Part contents system
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-parttoc}

% -----------------------------------------------------------------------------
% v1.1 Student Archive UI: unified chapter dossier, student cards, mission cards.
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-archive}


% -----------------------------------------------------------------------------
% v1.1 Annotated Bibliography and Reading Guide
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-readingguide}

% -----------------------------------------------------------------------------
% v1.1 Theorem Box System retained as the mathematical core
% -----------------------------------------------------------------------------
\RequirePackage{config/ba-theorems}

\endinput
