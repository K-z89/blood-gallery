# 🎨 Filter reference

Filters are applied left to right:

```sh
./blood-gallery edit in.ppm out.ppm sepia blur brightness:10
```

## Color

| Filter | Notes |
| --- | --- |
| `grayscale` | Luminance-weighted |
| `invert` | Negative |
| `sepia` | Vintage brown matrix |
| `saturation:<n>` | 100 = unchanged |
| `hue:<deg>` | Hue rotation matrix |
| `gamma:<n>` | 100 = unchanged |
| `solarize:<n>` | Invert channels above a level |
| `duotone:<r>,<g>,<b>,<r>,<g>,<b>` | Map shadows/highlights |
| `tint:<r>,<g>,<b>` | Per-channel scale |
| `equalize` | Histogram equalization |

## Effects

| Filter | Notes |
| --- | --- |
| `blur` / `sharpen` | 3×3 convolution |
| `edge` | Sobel edge detection |
| `emboss` | Relief effect |
| `pixelate:<n>` | Block size |
| `noise:<n>` | Deterministic film grain |
| `swirl:<n>` | Rotational distortion |
| `wave:<n>` | Sine-wave displacement |
| `kaleidoscope` | Four-way mirror |
| `vignette:<n>` | Darkened corners |
| `threshold:<n>` | Pure black & white |
| `posterize:<levels>` | Reduced color levels |

## Geometry & drawing

| Filter | Notes |
| --- | --- |
| `flip-h` / `flip-v` / `rotate90` | Orientation |
| `resize:<w>x<h>` | Nearest neighbor |
| `crop:<x>,<y>,<w>,<h>` | Crop rectangle |
| `frame:<w>,<r>,<g>,<b>` | Solid frame |
| `text:<x>,<y>,<scale>,<r>,<g>,<b>,<LABEL>` | 5×7 bitmap font |
