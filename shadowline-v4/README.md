# SHADOWLINE 4.0

Model-Aware Lunar South Pole Illumination & Decision-Sensitivity Navigator

[![NASA Space Apps Challenge 2026](https://img.shields.io/badge/NASA%20Space%20Apps-2026-orange.svg)](https://www.spaceappschallenge.org/2026/challenges/lunar-landing-site-navigator/)
[![Challenge](https://img.shields.io/badge/Challenge-Lunar%20Landing%20Site%20Navigator-blue.svg)](https://www.spaceappschallenge.org/2026/challenges/lunar-landing-site-navigator/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A browser-based engineering workbench for exploring how terrain representation changes lunar south-polar illumination and geometric Earth-visibility classifications.

## Overview

Lunar south-polar operations deal with rugged topography and grazing solar elevation angles (1.54 degree lunar obliquity). Small differences in local horizon geometry can alter whether the solar disc or Earth clears a nearby ridge. SHADOWLINE 4.0 compares paired terrain models, traces 360-degree geodesic horizons, and exposes model disagreements through three-state Kleene K3 classifications.

The methodology cross-checks two complementary NASA terrain products around Shackleton Connecting Ridge:

- **NASA GSFC PGDA Product 78 (LOLA South Pole Elevation Model):** https://pgda.gsfc.nasa.gov/products/78
- **NASA GSFC PGDA Product 104 (LROC NAC Shape-from-Shading Elevation Model):** https://pgda.gsfc.nasa.gov/products/104

Product 104 is geodetically tied to an a priori LOLA terrain model, so the two surfaces are treated as complementary representations rather than independent measurements.

### Provenance and data modes

By default, the standalone browser app loads a deterministic paired-terrain benchmark calibrated to PGDA 78 and PGDA 104 statistics. Users can also ingest local NASA GeoTIFF (`.tif`) rasters, empirical JSON bundles, or live NASA JPL Horizons topocentric queries (`CENTER='coord@301'`) directly from the right inspector panel.

## Core capabilities

### 1. Terrain and horizon modeling

- 720 azimuth bins across 360 degrees (0.5 degree spacing) with spherical lunar curvature drop.
- Side-by-side 360-degree horizon panorama and interactive Three.js WebGL 3D lunar terrain studio (with automatic 2D software fallback).
- Co-registered 5 m/pixel elevation residual maps (`z_SDEM - z_LDEM`) and radial cross-section profiles.

### 2. Solar illumination and mast solver

- Finite solar disc visibility (`R_sun = 0.2666 deg`) under both uniform disc (Mode A) and limb-darkened (Mode B) integration.
- Continuous observer mast height solver (`0.0 m` to `10.0 m`) showing where elevating the solar array clears a local ridge obstruction.

### 3. Geometric Earth visibility

- Topocentric Earth azimuth and elevation comparison against the local horizon profile for Direct-to-Earth (DTE) line-of-sight checks.

### 4. Three-state Kleene K3 decision engine

- **PASS:** Criteria satisfied across the evaluated terrain representation.
- **FAIL:** Criteria violated across the evaluated terrain representation.
- **UNKNOWN / DECISION_REVERSED:** Paired terrain models disagree or coverage is insufficient, flagging the site for reconnaissance rather than forcing a binary guess.

## Application workspaces

1. **01 Navigator:** Compare the 360-degree horizon panorama, 3D lunar terrain studio, 156-hour stay timeline scrubber, and candidate site sensitivity matrix.
2. **02 Ridge attribution:** Inspect co-registered 5 m hillshades, elevation residuals, radial cross-sections, and mast-height recovery curves.
3. **03 Verification:** Review the mathematical formulation, automated analytical test gates, 10-epoch NASA JPL Horizons benchmark, and planetary geodesy audit controls.

## Stack

| Layer | Implementation |
|---|---|
| Standalone client | HTML5, CSS3, Three.js r128 WebGL, Canvas 2D (`index.html`) |
| Modular web app | React 18, TypeScript 5, Vite 5 (`src/`) |
| Scientific pipeline | Python, NumPy, SciPy (`scripts/`) |
| Verification | Pytest analytical suite & Playwright DOM layout audit |

## Running locally

Open `index.html` directly in a browser (or serve locally) for the standalone WebGL workbench, or run the modular Vite dev server:

```bash
npm install
npm run dev
```

To run the Python scientific verification suite:

```bash
python -m pytest scripts/test_scientific_pipeline.py -v
```

## Research Paper & Reproducibility

- **Manuscript (PDF, 8 pages, AAS/PSJ two-column format):** [`SHADOWLINE_4.0_Paper.pdf`](SHADOWLINE_4.0_Paper.pdf) (Typst source: `artifacts/empirical_nasa/SHADOWLINE_4.0_Paper.typ`).
- **Canonical 450-DPI Figures & Live DE440 Ephemeris:** Regenerate Figures 3–6 directly from `public/data/shadowline_v4_bundle.json` and NASA JPL Horizons DE440 solstice tracks via:
  ```bash
  python scripts/generate_paper_figures.py
  ```
- **Automated Verification Suite (6/6 gates):** Validates spherical horizon dip, 50 m ridge ray-marching, 720 vs. 1,440 azimuth convergence, paired LDEM/SDEM bundle schema, 450-DPI figure & DE440 SHA-256 ephemeris provenance, and AAS/PSJ manuscript publishing gates (`pytest scripts/test_scientific_pipeline.py -v`).

## Scope and limitations

SHADOWLINE 4.0 is an exploratory research and mission-planning prototype. It does not certify landing-site safety or replace flight-project engineering analysis.
