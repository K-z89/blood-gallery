# 🛠️ Troubleshooting

- **bloodc not found** — put `bloodc` on PATH or clone it next to this repo (`../bloodc`); `build.sh` checks both.
- **Image looks washed out** — PPM values must be 0–255 with maxval 255; re-export from your editor.
- **Gallery generation is slow** — string building in Blood is quadratic; use smaller images (≤128px) for HTML galleries.
- **Terminal view is blocky** — pass a column count: `view photo.ppm 100`, and use a truecolor terminal.
