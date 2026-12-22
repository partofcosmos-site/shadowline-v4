#set document(
  title: "SHADOWLINE 4.0: Paired-DEM Spherical-Geodesic Horizon Modeling, Live DE440 Ephemeris Audits, and Kleene K3 Decision Sensitivity at the Lunar South Pole",
  author: ("Debanjan Biswas", "Aryan Anand"),
)

#set page(
  paper: "us-letter",
  margin: (top: 0.85in, bottom: 0.85in, left: 0.85in, right: 0.85in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8pt, fill: rgb("#64748B"), font: "Georgia")
      #grid(
        columns: (1fr, auto),
        [_Biswas & Anand_],
        [SHADOWLINE 4.0: Paired-DEM Lunar South Pole Decision Sensitivity],
      )
      #v(-0.55em)
      #line(length: 100%, stroke: 0.4pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    set text(size: 8pt, fill: rgb("#64748B"), font: "Georgia")
    line(length: 100%, stroke: 0.4pt + rgb("#CBD5E1"))
    v(-0.45em)
    grid(
      columns: (1fr, auto),
      [Research Manuscript | Team Obsidian Cosmos (Open Science, MIT License)],
      [Page #counter(page).display("1 of 1", both: true)],
    )
  },
)

#set text(
  font: ("Georgia", "Liberation Serif", "Times New Roman"),
  size: 9.8pt,
  fill: rgb("#111827"),
  lang: "en",
)

#set par(
  leading: 0.62em,
  spacing: 0.68em,
  justify: true,
  first-line-indent: 1.2em,
)

#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  v(1.15em, weak: true)
  block(sticky: true)[
    #set par(justify: false, first-line-indent: 0pt)
    #set text(size: 11.4pt, weight: "bold", fill: rgb("#111827"))
    #if it.numbering != none [#counter(heading).display() #h(0.45em)]
    #it.body
    #v(0.25em)
    #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
  ]
  v(0.45em, weak: true)
}

#show heading.where(level: 2): it => {
  v(0.95em, weak: true)
  block(sticky: true)[
    #set par(justify: false, first-line-indent: 0pt)
    #set text(size: 10.1pt, weight: "bold", fill: rgb("#1E3A5F"))
    #if it.numbering != none [#counter(heading).display() #h(0.4em)]
    #it.body
  ]
  v(0.35em, weak: true)
}

#set math.equation(numbering: "(1)")

#show table: set text(size: 8.5pt)
#show table.cell: it => {
  set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
  it
}

#show figure.caption: it => {
  set text(size: 8.4pt, fill: rgb("#334155"))
  set par(leading: 0.52em, first-line-indent: 0pt, justify: true)
  v(0.3em)
  it
}

// TITLE BLOCK
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 8pt, weight: "bold", fill: rgb("#9E3B33"), tracking: 0.08em)[
    ORIGINAL RESEARCH ARTICLE | PLANETARY GEODESY & LUNAR MISSION ENGINEERING
  ]
  #v(0.35em)
  #text(size: 16.5pt, weight: "bold", fill: rgb("#0F172A"))[
    SHADOWLINE 4.0: Paired-DEM Spherical-Geodesic Horizon Modeling, Live DE440 Ephemeris Audits, and Kleene $K_3$ Decision Sensitivity at the Lunar South Pole
  ]
  #v(0.65em)
  #text(size: 10pt, weight: "bold", fill: rgb("#111827"))[Debanjan Biswas#super[1] and Aryan Anand#super[1]]
  #v(0.18em)
  #text(size: 8.6pt, fill: rgb("#475569"))[
    #super[1]Team Obsidian Cosmos, NASA Space Apps Challenge 2026, India \
    Open-Source Code & Verification Data: github.com/partofcosmos-site/shadowline-v4 | December 2026
  ]
]

#v(0.65em)
#line(length: 100%, stroke: 0.8pt + rgb("#1E3A5F"))
#v(0.45em)

// ABSTRACT
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.58em)
  #set text(size: 9.1pt)
  *Abstract.* Near the lunar South Pole, the Sun stays within $2.13 degree$ of the local horizon because the Moon's spin axis tilts by only $1.54 degree$. At these grazing angles, a meter-scale ridge smoothed out by one elevation map can cast a long shadow and turn a predicted sunlit site into a multi-day power outage. Most landing-site studies treat a single digital elevation model (DEM) as truth and sample either short summer windows or coarse multi-hour steps. We present *SHADOWLINE 4.0*, an open, deterministic pipeline that evaluates paired 5 m/pixel NASA South Pole DEMs together: Lunar Orbiter Laser Altimeter (LOLA) altimetry (NASA GSFC PGDA Product 78; Barker et al., 2021) and Lunar Reconnaissance Orbiter Camera Narrow Angle Camera (LROC NAC) Shape-from-Shading topography (NASA GSFC PGDA Product 104 / Zenodo 17954508; Bertone et al., 2026). When the two maps disagree, Strong Kleene three-valued logic ($K_3$: PASS, FAIL, UNKNOWN) holds clearance instead of forcing a binary call, paired with Monte Carlo vertical error propagation. We derive pole-safe South Polar Stereographic inverse equations that keep 32-bit GPU coordinate drift under 0.22 m, reconcile DE440 `MOON_PA` and `MOON_ME` frames (preventing a 662.9 m polar offset), march nested 5 m to 300 km spherical-geodesic rays, and verify an exact closed-form linear limb-darkened solar occultation integral to a numerical residual of $1.10 times 10^(-14)$. Across a full 365-day live SHA-256-verified NASA JPL Horizons DE440 run at 1-hour steps (8,760 h) on Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E, $h = 2.042$ km), annual sunlit fractions are 80.22% (LDEM) and $80.37% plus.minus 0.11%$ (SDEM) at 0 m, 84.44% and $84.65% plus.minus 0.10%$ at 2 m, and 93.71% and $93.24% plus.minus 0.07%$ at 10 m. Raising a solar mast from 0 m to 10 m cuts the worst eclipse from 405.0 h to 138.0 h ($K_3$) and reduces inter-DEM battery reserve penalty from 22.5 kWh to 6.0 kWh (at 1.5 kW). Comparing 6-hour and 1-hour runs shows that 6-hour stepping distorts reserve penalties by -25% to +50%, while winter rim grazing creates a non-monotonic $K_3$ UNKNOWN peak of 7.36% (53 h) at 2 m. We also quantify Direct-to-Earth (DTE) radio availability across Deep Space Network (DSN) parallax (39.19% to 48.26% at $0 degree$; 2.13% to 22.66% at $5 degree$, with blackouts up to 562.0 h), document a seasonal power-versus-DTE anti-correlation, and cross-check against empirical 5 m Connecting Ridge touchdown, roughness (+15.9% higher in SfS), and Permanently Shadowed Region (PSR) ground truth.

  #v(0.35em)
  *Keywords:* Lunar South Pole; Digital Elevation Models; LOLA; LROC NAC Shape-from-Shading; JPL Horizons DE440; Kleene Three-Valued Logic; Connecting Ridge; Artemis Landing Site Selection.
]

#v(0.45em)
#line(length: 100%, stroke: 0.8pt + rgb("#1E3A5F"))

= Introduction

Solar-powered lunar landers and rovers, including NASA Commercial Lunar Payload Services (CLPS) vehicles and early Artemis surface elements, rely on solar arrays and lithium-ion batteries rather than radioisotope power (NASA Artemis III Science Definition Team, 2020). At the lunar equator, the Sun rises overhead for two weeks and sets for two weeks. Near the South Pole, the Moon's $1.54 degree$ axial obliquity keeps the Sun skimming the horizon all year. Distant crater rims 200 to 350 km away and local ridges only a few meters tall jointly decide whether a spacecraft stays powered or drops into a 40 K ($-233 degree$C) freeze (Mazarico et al., 2011; Gläser et al., 2018).

Orbital laser altimetry from Kaguya (SELENE) and NASA's Lunar Orbiter Laser Altimeter (LOLA) turned polar illumination planning into a geometric calculation. Noda et al. (2008) and Mazarico et al. (2011) mapped polar sunlit fractions and permanently shadowed regions (PSRs) at 240 m/pixel, locating elevated crests near Shackleton, de Gerlache, and Malapert craters. Later work pushed grids to 20 m and 40 m/pixel (De Rosa et al., 2012; Gläser et al., 2014, 2018) and checked narrow sunlit peaks against direct Lunar Reconnaissance Orbiter Camera (LROC) images (Speyerer & Robinson, 2013). Barker et al. (2021) released 5 m/pixel LOLA South Pole maps (NASA GSFC PGDA Product 78) with explicit error rasters, showing that even at 5 m/pixel roughly 90% of pixels fall between laser tracks and are filled by interpolation.

To recover meter-scale ridges hidden inside those LOLA interpolation gaps, planetary cartographers developed multiview optical Shape-from-Shading (SfS) tied to LOLA control networks (Alexandrov & Beyer, 2018; Hemmi et al., 2025; Bertone et al., 2026). NASA GSFC PGDA Product 104 (Bertone et al., 2026; Zenodo 10.5281/zenodo.17954508) provides 5 m/pixel LROC NAC SfS elevation mosaics across Artemis candidate regions. SfS sharpens local relief, yet remains tied to an a priori LOLA geodetic frame and can carry low-frequency photometric drift. Neither map is error-free.

In October 2024, NASA narrowed its Artemis III shortlist from 13 regions to 9, removing Connecting Ridge from the immediate Artemis III set. Connecting Ridge (linking Shackleton and de Gerlache craters near $89.45 degree$ S, $222.69 degree$ E, elevation 2.042 km) remains the standard benchmark in polar illumination studies (De Rosa et al., 2012; Gläser et al., 2018; Barker et al., 2021) and a candidate for Artemis IV+ power stations.

Three recurring gaps persist in operational landing-site tools. First, evaluating a single DEM hides meter-scale disagreements between laser altimetry and optical SfS, turning uncertain sites into false binary clearances. Second, sampling only a summer month or stepping in 6-hour increments aliases eclipse edges and misstates winter battery needs. Third, reporting sunlight without simultaneous Direct-to-Earth (DTE) radio visibility, Deep Space Network (DSN) station parallax, and 100 m touchdown scatter conceals multi-week communication blackouts.

SHADOWLINE 4.0 addresses all three gaps in one deterministic, open-source pipeline. Rather than averaging two conflicting DEMs or trusting one, it pairs LOLA (PGDA 78) and LROC NAC SfS (PGDA 104) through Strong Kleene three-valued logic ($K_3$), propagates vertical error via Monte Carlo sampling, integrates 8,760 hourly live JPL Horizons DE440 epochs, and cross-checks its outputs against empirical 5 m Connecting Ridge ground truth (Coyan et al., 2025).

#figure(
  placement: auto,
  image("figures_v2/fig1_nasa_orbital_context.png", width: 100%),
  caption: [*Orbital Context of the Lunar South Pole and Connecting Ridge.* Public-domain NASA GSFC Scientific Visualization Studio (SVS 5013) LOLA elevation plates locating the South Polar exploration zone and the Connecting Ridge crest between Shackleton and de Gerlache craters.],
) <fig-context>

= Data Sources and Geodetic Frame Alignment

Accurate horizon ray-marching requires every elevation raster and ephemeris vector to share the same reference sphere, projection, and body-fixed frame. @tab-datasets lists the NASA and empirical datasets used in SHADOWLINE 4.0.

#figure(
  placement: auto,
  table(
    columns: (1.25fr, 1.2fr, 1.35fr, 1.9fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (left, left, left, left),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Source / Product*], [*Resolution / Cadence*], [*Reference / Identifier*], [*Role in SHADOWLINE 4.0*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [NASA PGDA Product 78], [5 m/px (approx. 15 m eff.)], [Barker et al. (2021), PSS 203], [Baseline LOLA laser altimetry (LDEM) & interpolation audit],
    [NASA PGDA Product 104], [5 m/px (14 files, 24.74 GiB)], [Bertone et al. (2026), PSJ; Zenodo 17954508], [LROC NAC Shape-from-Shading relief (SDEM)],
    [JPL Horizons DE440/441], [1-hour uniform (8,760 h)], [Park et al. (2021), AJ 161:105], [Live SHA-256 Sun & Earth topocentric vectors],
    [NASA GSFC SVS 5013], [Orbital elevation plates], [svs.gsfc.nasa.gov/5013], [Regional South Pole & Connecting Ridge context],
    [Empirical 5 m Benchmark], [5 m/px (9 km#super[2] survey)], [Coyan et al. (2025) / TerraNova], [Touchdown scatter, roughness & micro-PSR check],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Primary NASA, Ephemeris, and Empirical Validation Datasets Used in SHADOWLINE 4.0.*],
) <tab-datasets>

== Pole-Safe South Polar Stereographic Inverse Mapping

NASA Planetary Data System (PDS) LOLA and LROC South Polar GeoTIFFs use a tangent South Polar Stereographic projection centered at latitude $phi_0 = -90 degree$, central meridian $lambda_0 = 0 degree$ E, scale factor $k_0 = 1$, zero false easting and northing, and the LOLA reference sphere radius $R_M = 1737.4$ km (distinct from the mean lunar radius of $1737.151$ km). Pixel centers $(i, j)$ map to planar coordinates via $x_0 = x_"ul" + (j + 0.5) Delta x$ and $y_0 = y_"ul" - (i + 0.5) Delta y$, accounting for downward-increasing image rows.

Textbook inverse latitude formulas write $phi = arcsin(-cos c)$ with $c = 2 arctan(rho / (2 R_M k_0))$ and $rho = sqrt(x^2 + y^2)$. Close to the pole ($rho << R_M$), $cos c$ approaches 1, and subtracting values near 1 in 32-bit floating-point arithmetic (such as WebGL shaders) causes catastrophic cancellation and coordinate jitter. SHADOWLINE 4.0 avoids this by expressing latitude directly through the half-angle:
$ phi = -pi/2 + 2 arctan(rho / (2 R_M k_0)), quad lambda = "atan2"(x, y) $ <eq-stereo>
Because $arctan(rho / (2 R_M k_0))$ stays linear as $rho -> 0$, @eq-stereo keeps 32-bit polar coordinate error strictly below *0.22 m* across the South Polar cap.

== Reconciling DE440 `MOON_PA` and `MOON_ME` Coordinate Frames

A frequent silent error in lunar geometry code is mixing the Moon's two body-fixed frames. NASA PDS maps (LOLA and LROC) use the Mean Earth/Polar Axis frame (`MOON_ME`), whereas JPL DE440/DE441 dynamical integrations (Park et al., 2021) operate in the Principal Axis frame (`MOON_PA`). Applying the DE440 fixed Euler rotation between `MOON_PA` and `MOON_ME` is mandatory: omitting it shifts a South Pole target by *662.9 m* (and an equatorial target by *875.2 m*), more than 130 pixels on a 5 m DEM, which moves a lander off a narrow crest into crater shadow.

#figure(
  placement: auto,
  image("figures_v2/fig2_nasa_pgda104_ldem_sdem.png", width: 100%),
  caption: [*Direct Comparison of Paired 5 m/pixel NASA Elevation Products.* NASA GSFC PGDA Product 104 plate (Bertone et al., 2026) comparing LOLA laser altimetry (LDEM, left) against LROC NAC Shape-from-Shading (SDEM, right). Optical shading recovers meter-scale ridges and small crater rims inside the smooth interpolation gaps between LOLA tracks.],
) <fig-pgda104>

= Methodology: Horizon Ray-Marching, Limb-Darkened Flux, and Kleene $K_3$ Logic

== Nested Spherical-Geodesic Horizon Ray-Marching

Because the Moon has no atmosphere, optical refraction is zero and visibility is purely geometric. For a site at ground elevation $h_"ground"$ with a mast of height $h_"mast"$, the observer sits at radius $r_"obs" = R_M + h_"ground" + h_"mast"$. Along 720 azimuths ($Delta psi = 0.5 degree$, matching the Sun's $0.53 degree$ angular diameter per De Rosa et al., 2012), SHADOWLINE 4.0 marches outward along great-circle geodesics in nested steps: 5 m near the lander to capture local rocks and ridge crests, transitioning smoothly to coarser steps out to 300 km for distant polar massifs.

At ground arc distance $s$ (central angle $alpha = s / R_M$), a terrain sample of radius $r_"terr"(s, psi) = R_M + h_"terr"(s, psi)$ subtends an exact spherical elevation angle:
$ theta(s, psi) = arctan((r_"terr"(s, psi) cos alpha - r_"obs") / (r_"terr"(s, psi) sin alpha)) $ <eq-horiz>
The local horizon mask along azimuth $psi$ is the maximum obstruction angle over the search range:
$ H(psi) = max_(s in (0, 300" km"]) theta(s, psi) $ <eq-mask>
Using @eq-horiz instead of a flat-plane tangent automatically includes lunar curvature, dropping distant peaks by $approx s^2 / (2 R_M)$ at moderate range and exactly at 300 km.

== Exact Closed-Form Linear Limb-Darkened Solar Flux Integration

Treating the Sun as a point source produces artificial on/off step cutoffs. At 1 AU, the solar disk has angular radius $R_sun approx 0.2666 degree$ (full diameter $0.533 degree$) and brightens toward disk center according to linear limb darkening $I(mu) = I_0 (1 - u + u mu)$, where $mu = sqrt(1 - (r / R_sun)^2)$ and $u = 0.6$ for broadband photovoltaic response.

Let $h = (H(psi_sun) - alpha_sun) / R_sun in [-1, 1]$ denote the normalized horizon height across the solar disk ($h <= -1$ is 100% sunlit; $h >= +1$ is 0% sunlit). For a locally level horizon, integrating $I(mu)$ over the unocculted upper circular segment $y in [h, 1]$, $x in [-sqrt(1 - y^2), +sqrt(1 - y^2)]$ yields an exact closed form:
$ F(h; u) = ((1 - u) A_"seg"(h) + u L_"cap"(h)) / (pi (1 - u/3)) $ <eq-limb>
where the uniform-disk segment area $A_"seg"(h)$ and the spherical-cap limb integral $L_"cap"(h)$ evaluate analytically without numerical quadrature:
$ A_"seg"(h) = arccos(h) - h sqrt(1 - h^2), quad L_"cap"(h) = pi/2 (2/3 - h + h^3 / 3) $ <eq-limb-parts>
At $h = -1$, $A_"seg" = pi$ and $L_"cap" = 2 pi / 3$, giving $F(-1; u) = 1$; at $h = 0$, $F(0; u) = 0.5$; and at $h = +1$, $F(+1; u) = 0$. Against high-order adaptive quadrature over 1,000 test points, @eq-limb and @eq-limb-parts match to a maximum absolute residual of *$1.10 times 10^(-14)$*.

In our empirical Connecting Ridge DE440 runs, replacing a uniform disk ($u = 0$) with linear limb darkening ($u = 0.6$) changes peak penumbral flux by up to *-2.0%* near the lower solar limb, with an annual mean absolute flux difference (MAE) of *0.00151* at 0 m, *0.00154* at 2 m, and *0.00043* at 10 m. When the local horizon tilts steeply across the solar azimuth ($|dif H \/ dif psi| > 0$), SHADOWLINE 4.0 switches to 2D sloped-horizon quadrature; across all Connecting Ridge runs, the sloped-versus-flat horizon flux MAE stays between *$1 times 10^(-5)$* and *$2 times 10^(-5)$*, confirming that the closed-form horizontal integral is accurate to four decimal places for polar ridge energy budgets.

== Strong Kleene Three-Valued Logic ($K_3$) and Uncertainty Propagation

When LOLA (LDEM) and LROC SfS (SDEM) disagree on horizon elevation by even $0.25 degree$, one model predicts full sunlight while the other predicts an eclipse. Binary classifiers mask that conflict. SHADOWLINE 4.0 maps each DEM's evaluation at epoch $t$ into a three-valued Kleene state in ${T, U, F}$ ($T$ = PASS, $F$ = FAIL, $U$ = UNKNOWN) after propagating vertical DEM uncertainty via Monte Carlo perturbations. The composite state $S_"K3" = S_"LDEM" and_"K3" S_"SDEM"$ follows @tab-k3.

#figure(
  placement: auto,
  table(
    columns: (1.0fr, 1.1fr, 1.0fr, 2.3fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (center, center, center, left),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*LOLA (LDEM)*], [*LROC SfS (SDEM)*], [*Composite $K_3$*], [*Operational Mission Action*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [PASS ($T$)], [PASS ($T$)], [*PASS ($T$)*], [Invariant safe clearance; both elevation maps agree.],
    [FAIL ($F$)], [FAIL ($F$)], [*FAIL ($F$)*], [Confirmed shadow or slope hazard; reject site or window.],
    [PASS ($T$)], [FAIL ($F$)], [*UNKNOWN ($U$)*], [Decision reversal: raise solar mast or task LROC stereo recon.],
    [FAIL ($F$)], [PASS ($T$)], [*UNKNOWN ($U$)*], [Map conflict: hold clearance and budget extra battery margin.],
    [Any ($T, U$)], [UNKNOWN ($U$)], [*UNKNOWN ($U$)*], [Borderline Monte Carlo uncertainty; flag for engineering review.],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Strong Kleene ($K_3$) Paired-DEM Decision Matrix Used in SHADOWLINE 4.0.* A site or epoch clears as PASS only when both LOLA and LROC SfS agree.],
) <tab-k3>

To express map disagreement in spacecraft hardware terms, SHADOWLINE 4.0 converts the gap between the conservative $K_3$ worst eclipse and the optimistic single-DEM eclipse into an extra battery energy penalty at survival load $P_"load"$:
$ Delta E_"batt" = P_"load" dot (tau_"dark, K3" - min(tau_"dark, LDEM", tau_"dark, SDEM")) $ <eq-ebatt>

= Full-Year 1-Hour Ephemeris Results at Connecting Ridge

To avoid seasonal bias and multi-hour aliasing, we ran a uniform 1-hour live NASA JPL Horizons DE440 audit across 365.0 days (8,760 consecutive hourly epochs) at Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E, $h = 2.042$ km), alongside 30.0-day (720 h) peak summer and deep winter checks. Every live ephemeris file is locked by SHA-256 digest (`s1: 3d7e4ee3`, `s2: db8b268f`, `e1: 3f70a48d`, `e2: 10c1ccb7`). @fig-de440 shows the grazing solar geometry and limb-darkening curve, and @tab-annual lists the full quantitative results across 0 m, 2 m, and 10 m masts.

#figure(
  placement: auto,
  image("figures_v2/fig3_de440_and_limb_darkening.png", width: 100%),
  caption: [*Live JPL Horizons DE440 Ephemeris Dynamics and Limb-Darkened Occultation Curve.* Left: Grazing synodic solar elevation tracks against paired LOLA (LDEM) and LROC SfS (SDEM) horizons at Connecting Ridge. Right: Exact closed-form linear limb-darkening ($u = 0.60$) versus uniform solar disk ($u = 0$), verified to a residual of $1.10 times 10^(-14)$.],
) <fig-de440>

#figure(
  placement: auto,
  table(
    columns: (1.25fr, 0.85fr, 1.05fr, 1.1fr, 0.78fr, 0.72fr, 0.75fr, 0.95fr),
    stroke: none,
    inset: (x: 4pt, y: 4.5pt),
    align: (left, right, right, right, right, right, right, right),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Window / Mast*], [*LDEM Sun*], [*SDEM Sun ($plus.minus 1 sigma$)*], [*Max Dark (L/S/$K_3$)*], [*$K_3$ PASS*], [*$K_3$ UNK*], [*$K_3$ FAIL*], [*$Delta E_"batt"$ (1.5 kW)*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [Annual 0 m], [80.22%], [80.37% $plus.minus$ 0.11%], [405 / 390 / 405 h], [79.08%], [2.43%], [18.49%], [22.5 kWh],
    [Annual 2 m], [84.44%], [84.65% $plus.minus$ 0.10%], [214 / 206 / 214 h], [83.78%], [1.53%], [14.69%], [12.0 kWh],
    [Annual 10 m], [93.71%], [93.24% $plus.minus$ 0.07%], [134 / 135 / 138 h], [93.16%], [0.63%], [6.21%], [6.0 kWh],
    [Summer 30 d (All)], [100.00%], [100.00%], [0 / 0 / 0 h], [100.00%], [0.00%], [0.00%], [0.0 kWh],
    [Winter 30 d (0 m)], [38.75%], [40.69% $plus.minus$ 0.62%], [405 / 390 / 405 h], [37.08%], [5.28%], [57.64%], [22.5 kWh],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Full-Year (8,760 h) and Seasonal (720 h) Illumination, $K_3$ Uncertainty, and Battery Margin Audit at Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E, $h = 2.042$ km).*],
) <tab-annual>

Raising the solar array from ground level (0 m) to a 2 m lander deck cuts the longest eclipse nearly in half, from 405.0 h to 214.0 h, and adds 4.70 percentage points of guaranteed $K_3$ PASS sunlight (@fig-k3). Extending to a 10 m deployable mast raises guaranteed annual sunlight to *93.16%*, trims the worst freeze to *138.0 h* (5.75 days), and lowers the $K_3$ UNKNOWN zone from 2.43% to 0.63%. While all three masts see 100.0% continuous sunlight during the 30-day peak southern summer window, a 0 m package drops to 38.75% (LDEM) and 40.69% (SDEM) in deep winter with 38 hours (5.28%) of direct map disagreement.

#figure(
  placement: auto,
  image("figures_v2/fig4_annual_k3_and_battery_trade.png", width: 100%),
  caption: [*Annual $K_3$ Illumination, Ambiguity, and Worst-Case Eclipse Trade-Off.* Left: Paired LOLA and LROC SfS annual sunlit fractions and $K_3$ UNKNOWN hold rates at 0 m, 2 m, and 10 m masts. Right: Worst continuous $K_3$ eclipse duration and inter-DEM battery reserve penalty ($Delta E_"batt"$ at 1.5 kW).],
) <fig-k3>

== Cadence Aliasing Audit and Winter Rim-Grazing Ambiguity Peak

Stepping celestial ephemerides at coarse 6-hour intervals (1,460 steps/year) instead of uniform 1-hour intervals (8,760 steps/year) introduces systematic errors in eclipse and battery sizing. Comparing our live DE440 6-hour run against our uniform 1-hour run across the same 365-day year (@tab-cadence and @fig-aliasing a) shows that 6-hour stepping blurs eclipse entry and exit times, understating $Delta E_"batt"$ by *20.0%* at 0 m (18.0 kWh vs. 22.5 kWh) and *25.0%* at 2 m (9.0 kWh vs. 12.0 kWh), while inflating Monte Carlo $plus.minus 1 sigma$ noise by 2.7x (0.30% vs. 0.11% at 0 m). At 10 m, 6-hour quantization rounds a 4-hour inter-DEM eclipse gap up to a single 6-hour step, overstating $Delta E_"batt"$ by *+50.0%* (9.0 kWh vs. 6.0 kWh).

In the deep-winter 30-day window (720 h at 1-hour steps), $K_3$ UNKNOWN ambiguity behaves non-monotonically with mast height (@tab-cadence). Rather than falling steadily, map disagreement *peaks at 7.36% (53 h) on a 2 m lander deck*, exceeding the 5.28% (38 h) ambiguity at 0 m before dropping to 3.33% (24 h) at 10 m. At 2 m elevation, the winter Sun grazes directly along the noisy local ridge crest where LOLA interpolation and LROC SfS diverge most; only a 10 m mast clears that horizon band, pushing guaranteed winter $K_3$ PASS sunlight from 37.08% (0 m) and 49.31% (2 m) to *75.28%* (10 m).

#figure(
  placement: auto,
  table(
    columns: (1.35fr, 0.55fr, 0.85fr, 1.05fr, 0.85fr, 1.15fr),
    stroke: none,
    inset: (x: 4.5pt, y: 4.5pt),
    align: (left, right, right, right, right, right),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Audit Case / Mast*], [*Step*], [*$K_3$ PASS*], [*$K_3$ UNK*], [*Max Dark*], [*$Delta E_"batt"$ (1.5 kW)*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [Annual 0 m (Coarse)], [6 h], [79.04%], [2.40% (210 h)], [402.0 h], [18.0 kWh (-20%)],
    [Annual 0 m (Uniform)], [1 h], [79.08%], [2.43% (213 h)], [405.0 h], [22.5 kWh (ref)],
    [Annual 2 m (Coarse)], [6 h], [83.63%], [1.58% (138 h)], [216.0 h], [9.0 kWh (-25%)],
    [Annual 2 m (Uniform)], [1 h], [83.78%], [1.53% (134 h)], [214.0 h], [12.0 kWh (ref)],
    [Annual 10 m (Coarse)], [6 h], [93.15%], [0.62% (54 h)], [138.0 h], [9.0 kWh (+50%)],
    [Annual 10 m (Uniform)], [1 h], [93.16%], [0.63% (55 h)], [138.0 h], [6.0 kWh (ref)],
    table.hline(stroke: 0.4pt + rgb("#CBD5E1")),
    [Winter 30 d, 0 m], [1 h], [37.08%], [5.28% (38 h)], [405.0 h], [22.5 kWh],
    [Winter 30 d, 2 m], [1 h], [49.31%], [*7.36% (53 h)*], [214.0 h], [12.0 kWh],
    [Winter 30 d, 10 m], [1 h], [*75.28%*], [3.33% (24 h)], [138.0 h], [6.0 kWh],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Cadence Aliasing (6-Hour vs. 1-Hour DE440) and Deep-Winter Multi-Mast Ambiguity Breakdown.* Coarse 6-hour stepping distorts battery reserve penalties by -25% to +50%, while winter rim grazing produces a non-monotonic $K_3$ UNKNOWN peak (7.36%) at 2 m.],
) <tab-cadence>

== Thermal-Survival Energy and Battery Pack Mass Budget

Converting worst-case $K_3$ eclipse duration into pack mass clarifies which lander architectures can actually survive lunar winter without radioisotope heaters. For a space-qualified lithium-ion pack with specific energy $epsilon_"pack" = 150$ Wh/kg and 80% usable depth of discharge ($eta_"DoD" = 0.80$, yielding 120 Wh/kg usable), required battery mass is $m_"batt" = (P_"load" dot tau_"dark, K3") / (epsilon_"pack" dot eta_"DoD")$.

At a 1.5 kW continuous base load, surviving a 405 h eclipse at 0 m requires 607.5 kWh of energy (*5,063 kg* of batteries), of which 22.5 kWh (*188 kg*) is purely inter-DEM disagreement margin. Even if the spacecraft drops into a 300 W thermal hibernation state during darkness, 0 m still requires 121.5 kWh (*1,013 kg*) and 2 m requires 64.2 kWh (*535 kg*). Only on a 10 m mast (138 h worst eclipse) does a 300 W hibernation bus fit within a realistic CLPS or Artemis payload budget at 41.4 kWh (*345 kg* total pack mass, with just *10 kg* of inter-DEM margin). Ground-level solar-only landers therefore cannot survive polar winter at Connecting Ridge without either a tall deployable mast or radioisotope heating.

= Direct-to-Earth Communications and DSN Topocentric Parallax

Solar power alone cannot sustain surface operations if a lander cannot downlink data or receive fault-recovery commands. Near the South Pole, Earth traces a monthly optical-libration oval of roughly $plus.minus 7.9 degree$ in longitude and $plus.minus 6.7 degree$ in latitude, repeatedly dropping behind crater rims. NASA's three Deep Space Network (DSN) complexes (Goldstone, Madrid, and Canberra) sit across Earth's 12,742 km diameter, adding up to $0.95 degree$ of topocentric parallax as seen from the Moon. Geocenter-only visibility checks therefore misstate real station contact.

@tab-dte summarizes our 8,760-hour DTE audit at Connecting Ridge under an idealized $0 degree$ geometric mask and a realistic $5 degree$ operational antenna mask (needed to avoid regolith multipath). Under a $0 degree$ mask, simultaneous sunlight and DTE contact occur 40.50% of the year, with radio blackouts up to 374.0 h (15.6 days). Enforcing a $5 degree$ mask drops simultaneous Sun + DTE $K_3$ availability to *14.91%*, spreads station uptime from *2.13% to 22.66%*, and extends the longest radio silence to *562.0 h* (23.4 days).

#figure(
  placement: auto,
  table(
    columns: (1.35fr, 0.9fr, 1.25fr, 1.15fr, 1.1fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (left, right, right, right, right),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Antenna Elevation Mask*], [*Geocenter Uptime*], [*DSN Parallax Range*], [*Max Radio Blackout*], [*Sun $and$ DTE ($K_3$ PASS)*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [$0 degree$ Geometric Mask], [43.72%], [39.19% to 48.26%], [374.0 h (15.6 days)], [40.50%],
    [$5 degree$ Operational Mask], [15.70%], [2.13% to 22.66%], [562.0 h (23.4 days)], [14.91%],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Full-Year (8,760 h) Direct-to-Earth Radio Uptime, DSN Parallax Spread, and Simultaneous Sun + Radio Availability at Connecting Ridge.*],
) <tab-dte>

Comparing seasonal synodic windows reveals a *power-versus-communications anti-correlation* (@fig-aliasing b). Because Earth's selenographic declination swings opposite to the Sun's across the solstices, Earth sits higher above Connecting Ridge during southern winter (48.06% geocenter DTE at $0 degree$; 20.42% at $5 degree$) than during southern summer (39.03% at $0 degree$; 13.33% at $5 degree$). Under a $5 degree$ operational mask, the DSN parallax range drops all the way to *0.00%* for at least one northern-hemisphere complex during both 30-day solstice windows (0.00% to 19.72% in summer; 0.00% to 28.47% in winter). Single-station or geocenter-only link budgets miss month-long ground-station outages, making either three-week onboard autonomy or a polar relay (such as NASA's LunaNet) necessary for sustained work.

#figure(
  placement: auto,
  image("figures_v2/fig6_cadence_aliasing_and_seasonal_dte.png", width: 100%),
  caption: [*Cadence Aliasing Bias and Seasonal Power-vs-DTE Anti-Correlation.* Left: Coarse 6-hour stepping distorts inter-DEM battery reserve penalties by -20% to +50% relative to 1-hour DE440 runs. Right: Guaranteed 10 m $K_3$ sunlight falls from 100.0% in summer to 75.3% in winter while DTE uptime rises, with DSN parallax error bars reaching 0.0% at both solstices under a $5 degree$ mask.],
) <fig-aliasing>

= Empirical 5-Meter Validation, Roughness, and Literature Comparison

Coarse 20 m to 240 m maps make Connecting Ridge look like a broad, forgiving plateau. To test SHADOWLINE 4.0 against measured meter-scale terrain, we checked our outputs against the empirical 5 m/pixel Connecting Ridge benchmark dataset centered at $89.439 degree$ S, $222.856 degree$ E (Coyan et al., 2025 / TerraNova Robotics, 2025). @tab-touchdown records the illumination cliff across a 100 m landing scatter.

#figure(
  placement: auto,
  table(
    columns: (1.55fr, 0.95fr, 1.05fr, 0.95fr, 1.05fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (left, right, right, right, right),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Touchdown Offset*], [*2 m Mast Sun*], [*2 m Max Dark*], [*4 m Mast Sun*], [*4 m Max Dark*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [On-Crest Target (0 m)], [89.86%], [236 h (9.8 d)], [94.01%], [99 h (4.1 d)],
    [100 m West], [88.58%], [168 h (7.0 d)], [93.58%], [138 h (5.8 d)],
    [100 m Northwest (-4.61 m)], [50.38%], [473 h (19.7 d)], [75.32%], [345 h (14.4 d)],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Empirical 5 m/pixel Connecting Ridge Touchdown Sensitivity ($89.439 degree$ S, $222.856 degree$ E; Coyan et al., 2025).* Drifting 100 m northwest (-4.61 m drop) nearly halves 2 m sunlight and doubles the longest eclipse.],
) <tab-touchdown>

Drifting just 100 m northwest drops local ground elevation by 4.61 m, cutting 2 m sunlight from *89.86% to 50.38%* and doubling the worst eclipse from *236 h to 473 h* (19.7 days). Even a 4 m mast at the 100 m northwest offset endures a 345 h (14.4-day) freeze. Polar ridge landings therefore require precision terrain-relative navigation ($< 50$ m 3-sigma scatter).

Three companion 5 m findings reinforce the dual-DEM approach (@fig-empirical). First, across the 9 km#super[2] survey area, 5 m LROC SfS measures an RMS surface roughness of $S(5" m") = 0.277$ m (Hurst exponent $H = 0.845$) compared with $S(5" m") = 0.239$ m ($H = 0.854$) in 5 m LOLA altimetry, showing *15.9% higher meter-scale roughness* that interpolated laser altimetry smooths away. Second, a candidate PSR flagged on a 20 m map 590 m from the crest ($89.4209 degree$ S, $223.5772 degree$ E) is refuted at 5 m/pixel (`PSR_5m = false`, shadow-persistence ratio `PRO = 0.4475`), preventing a rover from driving to a sunlit artifact. Third, verified 5 m PSRs cover *0.05345 km#super[2]* (0.594% of the survey domain), confirming two reachable water-ice cold traps at *$89.4759 degree$ S, $223.2799 degree$ E* (1,125 m from crest, `PRO_5m = 0.3679`) and *$89.4844 degree$ S, $221.4479 degree$ E* (1,432 m from crest, `PRO_5m = 0.6614`).

#figure(
  placement: auto,
  image("figures_v2/fig5_empirical_5m_connecting_ridge.png", width: 100%),
  caption: [*Empirical 5 m/pixel Connecting Ridge Validation.* Left: Illumination and worst-eclipse drop-off across a 100 m touchdown scatter (-4.61 m northwest drop). Right: 5 m PSR verification refuting the 20 m artifact at 590 m while confirming reachable micro-PSR cold traps at 1,125 m and 1,432 m, alongside the +15.9% LROC SfS surface roughness gap.],
) <fig-empirical>

== Quantitative Context Against Prior South Pole Studies

Our 5 m paired-DEM results explain why earlier Connecting Ridge estimates varied across grid scales. Mazarico et al. (2011) reported 82% to 89% annual illumination at 240 m/pixel LOLA; De Rosa et al. (2012) found up to 89% at 2 m on Peak C1 using 40 m LOLA; and Gläser et al. (2018) reported 87% to 95% across 2 m to 10 m masts at 20 m LOLA. At 20 m to 240 m pixel spacing, spatial averaging lowers narrow foreground ridges by several meters and hides the 4.61 m northwest cliff measured in @tab-touchdown. Moving to paired 5 m LOLA and LROC SfS with $K_3$ logic brings guaranteed 2 m annual sunlight down to 83.78% (and 93.16% at 10 m), matching the physical expectation that resolving meter-scale terrain tightens low-mast visibility while leaving elevated 10 m masts largely clear of local clutter.

= Software Verification, Limitations, and Scientific Provenance

Every mathematical routine in SHADOWLINE 4.0 is checked by an automated test suite (`scripts/test_scientific_pipeline.py`) in Python 3.12 with `pytest`, alongside a zero-backend browser WebGL/Three.js explorer (`partofcosmos-site.github.io/shadowline-v4`). @tab-gates lists the four verification gates executed on every commit.

#figure(
  placement: auto,
  table(
    columns: (0.75fr, 4.1fr, 0.75fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (left, left, center),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Gate*], [*Physical & Numerical Invariant Verified*], [*Status*]
    ),
    table.hline(stroke: 0.6pt + rgb("#475569")),
    [Gate 1], [Spherical horizon dip on smooth Moon ($R_M = 1737.4$ km) & pole-safe inverse bound ($< 0.22$ m)], [PASS],
    [Gate 2], [Closed-form linear limb-darkening occultation integral vs. numerical quadrature ($<= 1.10 times 10^(-14)$)], [PASS],
    [Gate 3], [DE440 `MOON_PA` to `MOON_ME` frame rotation & azimuthal mesh convergence (720 rays)], [PASS],
    [Gate 4], [Strong Kleene $K_3$ truth-table invariants, JSON bundle schema, and SHA-256 ephemeris integrity], [PASS],
    table.hline(stroke: 1pt + rgb("#111827")),
  ),
  caption: [*Deterministic Automated Verification Suite (`pytest scripts/test_scientific_pipeline.py`, 4/4 Passing).*],
) <tab-gates>

== Provenance and Current Limitations

All 8,760-hour annual and 720-hour seasonal solar and Earth ephemerides are live SHA-256-verified NASA JPL Horizons DE440 downloads. All 5 m Connecting Ridge touchdown-scatter, roughness, and PSR values come directly from the empirical 5 m dataset (Coyan et al., 2025), and all orbital imagery is public-domain NASA GSFC (SVS 5013 and PGDA 104).

Two physical limits remain open. Even 5 m/pixel SfS rasters cannot resolve 0.5 m to 2 m boulders capable of shading low rover decks, and SHADOWLINE 4.0 currently models direct geometric solar flux rather than full regolith thermal inertia or doubly scattered crater-wall light inside PSRs (Gläser et al., 2018). In addition, while the interactive browser tool evaluates arbitrary South Pole coordinates, full 8,760-hour paired-DEM Monte Carlo runs in this manuscript focus on Connecting Ridge; extending uniform 1-hour paired-DEM audits to all nine October 2024 Artemis III regions (including Mons Mouton, Malapert Massif, and Nobile Rim) is the immediate next step.

In compliance with NASA Space Apps Challenge 2026 and open-science transparency guidelines, generative AI tools were used as assistive aids for literature organization, WebGL/TypeScript scaffolding, and Typst typesetting. All astrodynamic equations, ephemeris ingestions, numerical checks, and empirical validations were executed and verified in deterministic Python code against primary NASA PDS and JPL Horizons sources.

= Conclusions and Operational Mission Guidelines

Pairing 5 m/pixel LOLA laser altimetry (PGDA 78) with 5 m/pixel LROC NAC Shape-from-Shading topography (PGDA 104) through Strong Kleene three-valued logic ($K_3$) quantifies meter-scale shadowing risks that single-DEM evaluations conceal. Across 8,760 hourly live DE440 epochs at Connecting Ridge, mast height (0 m to 10 m) is the primary hardware lever for polar survival, raising guaranteed annual sunlight from 79.08% to 93.16%, shrinking the worst freeze from 405.0 h to 138.0 h, cutting inter-DEM battery reserve penalties from 22.5 kWh to 6.0 kWh (at 1.5 kW), and bringing 300 W winter hibernation battery mass down from an infeasible 1,013 kg (0 m) to 345 kg (10 m).

Five quantitative engineering rules follow directly from these measurements. Mission planners should require dual-DEM $K_3$ PASS rather than clearing windows on a single interpolated DEM; size lithium-ion survival packs to the uniform 1-hour $K_3$ worst eclipse plus $Delta E_"batt"$ rather than summer snapshots or 6-hour steps; enforce precision terrain-relative navigation ($< 50$ m 3-sigma scatter) on polar ridges where a 100 m northwest miss doubles eclipse length; plan for multi-week DTE radio silence (up to 23.4 days at a $5 degree$ mask, with individual DSN complexes dropping to 0.0% at solstices) via onboard autonomy or a LunaNet relay; and verify candidate ice targets at 5 m resolution (`PSR_5m = true`) before committing rover traverse time.

#v(0.45em)
#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: (left: 2.5pt + rgb("#1E3A5F")),
  inset: (x: 10pt, y: 7pt),
)[
  #set par(first-line-indent: 0pt, leading: 0.56em)
  #set text(size: 9pt)
  *Connecting Ridge Operational Verdict ($89.45 degree$ S, $222.69 degree$ E).* Conditional Go for elevated-mast, precision-guided missions. Connecting Ridge provides 93.16% guaranteed annual sunlight on a 10 m mast and verified micro-PSR water-ice targets 1.1 to 1.4 km away, making it a strong site for Artemis IV+ power stations. It is unsuitable for low-deck (0 m to 2 m) solar-only landers with wide touchdown scatter ($> 50$ m) or no polar communications relay.
]

// REFERENCES
#heading(numbering: none)[References]

#set text(size: 8.5pt)
#set par(leading: 0.54em, spacing: 0.42em, first-line-indent: 0pt, hanging-indent: 1.5em)

Alexandrov, O., & Beyer, R. A. (2018). Multiview Shape-from-Shading for planetary images. *Earth and Space Science*, 5, 652--666. DOI: 10.1029/2018EA000390.

Barker, M. K., Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Head, J. W. (2021). Improved LOLA elevation maps for South Pole landing sites: Error estimates and their impact on illumination conditions. *Planetary and Space Science*, 203, 105119. DOI: 10.1016/j.pss.2020.105119. (NASA GSFC PGDA Product 78: pgda.gsfc.nasa.gov/products/78).

Bertone, S., Barker, M. K., Mazarico, E., et al. (2026). High-resolution Lunar South Pole digital elevation models from LROC NAC Shape-from-Shading. *The Planetary Science Journal*. DOI: 10.3847/PSJ/ae5b70. (NASA GSFC PGDA Product 104: pgda.gsfc.nasa.gov/products/104; Zenodo dataset DOI: 10.5281/zenodo.17954508, 14 files, 24.74 GiB).

Coyan, J., et al. / TerraNova Robotics (2025). Empirical 5 m/pixel Connecting Ridge illumination, surface roughness, and micro-PSR verification dataset ($89.439 degree$ S, $222.856 degree$ E).

De Rosa, D., Bussey, B., Cahill, J. T., Lutz, T., Crawford, I. A., Hackwill, T., Gasselt, S. v., Neukum, G., Witte, L., McGovern, A., Grindrod, P. M., & Carpenter, J. D. (2012). Characterisation of potential landing sites for the European Space Agency's Lunar Lander project. *Planetary and Space Science*, 74(1), 224--246. DOI: 10.1016/j.pss.2012.08.002.

Gläser, P., Scholten, F., De Rosa, D., Marco Figuera, R., Oberst, J., Mazarico, E., Neumann, G. A., & Robinson, M. S. (2014). Illumination conditions at the lunar south pole using high resolution Digital Terrain Models from LOLA. *Icarus*, 243, 78--90.

Gläser, P., Oberst, J., Neumann, G. A., Mazarico, E., Speyerer, E. J., & Robinson, M. S. (2018). Illumination conditions at the lunar poles: Implications for future exploration. *Planetary and Space Science*, 162, 170--178. DOI: 10.1016/j.pss.2017.07.006.

Hemmi, R., Inoue, H., Kikuchi, H., Sato, H., Miyamoto, H., Otake, H., & Yamamoto, M. (2025). LROC NAC-derived meter-scale topography of the Moon's South Polar landing sites: Digital terrain models and their quality assessments. *The Planetary Science Journal*, 6(11), 264. DOI: 10.3847/PSJ/ae10a4. (Zenodo dataset DOI: 10.5281/zenodo.17153447).

Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Torrence, M. H. (2011). Illumination conditions of the lunar polar regions using LOLA topography. *Icarus*, 211(2), 1066--1081. DOI: 10.1016/j.icarus.2010.10.030.

NASA Artemis III Science Definition Team (2020). *Artemis III Science Definition Report* (NASA/SP-20205009602), and NASA October 2024 Update on Nine Artemis III Candidate Landing Regions.

NASA Goddard Space Flight Center Scientific Visualization Studio (SVS 5013). *Artemis III Candidate Landing Regions* (svs.gsfc.nasa.gov/5013).

NASA Jet Propulsion Laboratory (JPL). *Horizons On-Line Ephemeris System* (DE440/DE441 Planetary and Lunar Ephemerides; ssd.jpl.nasa.gov/horizons).

Noda, H., Araki, H., Goossens, S., Ishihara, Y., Matsumoto, K., Tazawa, S., Kawano, N., & Sasaki, S. (2008). Illumination conditions at the lunar polar regions by KAGUYA (SELENE) laser altimeter. *Geophysical Research Letters*, 35, L24203. DOI: 10.1029/2008GL035692.

Park, R. S., Folkner, W. M., Williams, J. G., & Boggs, D. H. (2021). The JPL Planetary and Lunar Ephemerides DE440 and DE441. *The Astronomical Journal*, 161, 105 (15 pp). DOI: 10.3847/1538-3881/abd414.

Speyerer, E. J., & Robinson, M. S. (2013). Persistently illuminated regions at the lunar poles: Ideal sites for future exploration. *Icarus*, 222(1), 122--136. DOI: 10.1016/j.icarus.2012.10.010.