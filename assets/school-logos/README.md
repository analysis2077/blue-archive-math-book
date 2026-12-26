# School logo directory

The theme system first tries to load the logo image configured by the active theme.  If a logo is missing, `config/ba-themes.sty` draws a vector fallback badge, so compilation should not stop.

Expected v1.1 paths:

```text
assets/school-logos/schale/schale-logo-primary-transparent.png
assets/school-logos/millennium/millennium-logo-primary-transparent.png
assets/school-logos/gehenna/gehenna-logo-primary-transparent.png
assets/school-logos/trinity/trinity-logo-primary-transparent.png
assets/school-logos/shanhaijing/shanhaijing-logo-primary-transparent.png
assets/school-logos/hyakkiyako/hyakkiyako-logo-primary-transparent.png
assets/school-logos/abydos/abydos-logo-primary-transparent.png
```

White/light variants are used on dark visual panels when available:

```text
assets/school-logos/<school>/<school>-logo-white-transparent.png
```

The v1.1 Shanhaijing, Hyakkiyako, and Abydos logo files are generated neutral badges, not official logos.  They exist to make the seven-theme demo compile and to provide a clear replacement path.

Serika uses the existing Abydos emblem. No duplicate logo file is needed.
