# CG asset directory

The current template uses a canonical, future-ready CG naming scheme.  All page background CGs are kept as JPG files so LaTeX path handling stays predictable and later chapter additions can follow the same pattern without checking old descriptive names.

```text
assets/cg/cover/cover-main.jpg
assets/cg/<school>/part/<school>-part-default.jpg
assets/cg/<school>/chapter/<school>-chapter-default.jpg
assets/cg/<school>/background/<school>-background-<description>.jpg
```

Canonical seven-school defaults:

```text
assets/cg/schale/part/schale-part-default.jpg
assets/cg/schale/chapter/schale-chapter-default.jpg
assets/cg/millennium/part/millennium-part-default.jpg
assets/cg/millennium/chapter/millennium-chapter-default.jpg
assets/cg/gehenna/part/gehenna-part-default.jpg
assets/cg/gehenna/chapter/gehenna-chapter-default.jpg
assets/cg/trinity/part/trinity-part-default.jpg
assets/cg/trinity/chapter/trinity-chapter-default.jpg
assets/cg/shanhaijing/part/shanhaijing-part-default.jpg
assets/cg/shanhaijing/chapter/shanhaijing-chapter-default.jpg
assets/cg/hyakkiyako/part/hyakkiyako-part-default.jpg
assets/cg/hyakkiyako/chapter/hyakkiyako-chapter-default.jpg
assets/cg/abydos/part/abydos-part-default.jpg
assets/cg/abydos/chapter/abydos-chapter-default.jpg
```

Optional extra CG files may still use descriptive lowercase names, for example `schale-chapter-sobolev.jpg`, but the theme defaults should remain `part-default.jpg` and `chapter-default.jpg`.

Serika adds `serika/part/serika-part-p1.jpg` and nine chapter files from `serika/chapter/serika-chapter-01.png` through `serika/chapter/serika-chapter-09.png`.
