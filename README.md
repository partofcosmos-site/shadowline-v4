<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/partofcosmos-site/shadowline-v4/main/.github/banner-dark.svg?v=2">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/partofcosmos-site/shadowline-v4/main/.github/banner-light.svg?v=2">
  <img alt="shadowline-v4: Paired 5 m/px Lunar South Pole DEM illumination and line-of-sight tool." src="https://raw.githubusercontent.com/partofcosmos-site/shadowline-v4/main/.github/banner-light.svg?v=2" width="100%">
</picture>

# SHADOWLINE 4.0

A browser prototype for exploring how different terrain models change Lunar South Pole solar illumination and Earth line-of-sight results (NASA Space Apps 2026).

## Background
At the Lunar South Pole, the Sun sits very close to the horizon, so small differences in how terrain is modeled can flip whether a site sees the Sun or Earth. This prototype compares horizon profiles and decision classifications across paired terrain surfaces.

Reference NASA datasets for the methodology:
- NASA GSFC PGDA Product 78 (LOLA South Pole Elevation Model): https://pgda.gsfc.nasa.gov/products/78
- NASA GSFC PGDA Product 104 (LROC NAC Shape-from-Shading Elevation Model): https://pgda.gsfc.nasa.gov/products/104

Note: Product 104 is geodetically tied to LOLA, so they are treated as complementary models rather than independent measurements.

### Provenance note
The checked-in public prototype runs on a deterministic synthetic paired-terrain benchmark. It does not directly load the original NASA Product 78/104 GeoTIFF rasters, nor does it query live JPL Horizons or NAIF SPICE kernels at runtime. The generated numbers are synthetic demonstrations of the comparison method, not empirical raster outputs.

## What the prototype computes
1. **Horizon profiles**: Builds parameterized synthetic terrain surfaces and samples 720 azimuths (0.5-degree spacing) around an observer.
2. **Solar illumination**: Estimates the visible fraction of the solar disc above the local horizon and geometric illumination potential (geometric only, not a spacecraft power model).
3. **Earth visibility**: Compares apparent Earth direction against the local horizon to estimate line-of-sight windows.

## License
MIT ([LICENSE](LICENSE))
