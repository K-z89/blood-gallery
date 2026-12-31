# ❓ FAQ

**Why PPM (P3)?** It is plain text, so Blood programs can read and write images with zero binary dependencies — perfect for a future Blood OS.

**How do I run it?** Build with bloodc (see README), then `./blood-gallery demo`, `view`, `edit`, `gallery` or `web`.

**Can I chain filters?** Yes: `edit in.ppm out.ppm sepia vignette frame` applies them left to right.

**Why is the HTML gallery large?** Thumbnails are inline SVG, so the file is self-contained and works offline.
