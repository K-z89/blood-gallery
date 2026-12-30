# 🏗️ Architecture

blood-gallery is split into single-purpose Blood modules:

| Module | Responsibility |
| --- | --- |
| `src/platform.blood` | The only OS-facing code (5 functions) |
| `src/image.blood` | `Image` type, PPM (P3) load/save |
| `src/filters.blood` | 30 filters + `apply_filter` dispatch |
| `src/draw.blood` | Shapes and the 5×7 bitmap font |
| `src/gallery.blood` | Terminal rendering, Liquid Glass HTML gallery |
| `src/web.blood` | Liquid Glass web editor generation |
| `src/demo.blood` | Procedural demo artwork |
| `src/main.blood` | CLI commands |

Pixels are packed into one `i64` (`r * 65536 + g * 256 + b`), which keeps
the whole pipeline free of binary formats and OS-specific APIs. See
`PORTING.md` for running on a Blood-based operating system.
