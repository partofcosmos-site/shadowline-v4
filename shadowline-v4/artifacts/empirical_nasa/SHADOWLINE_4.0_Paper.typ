#set document(
  title: "SHADOWLINE 4.0: Paired-DEM Horizon Modeling, Live DE440 Ephemeris Audits, and Kleene K3 Decision Sensitivity at the Lunar South Pole",
  author: ("Debanjan Biswas", "Aryan Anand"),
)

#set page(
  paper: "us-letter",
  margin: (top: 0.8in, bottom: 0.8in, left: 0.82in, right: 0.82in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8pt, fill: rgb("#555555"), font: "Georgia")
      #emph[Biswas & Anand]
      #h(1fr)
      SHADOWLINE 4.0: Dual-DEM Lunar South Pole Decision Sensitivity
      #v(-4pt)
      #line(length: 100%, stroke: 0.4pt + rgb("#CCCCCC"))
    ]
  },
  footer: context {
    set text(size: 8pt, fill: rgb("#555555"), font: "Georgia")
    line(length: 100%, stroke: 0.4pt + rgb("#CCCCCC"))
    v(-2pt)
    [Research Manuscript | Team Obsidian Cosmos (Open Science, MIT License)]
    h(1fr)
    [Page #counter(page).display("1 of 1", both: true)]
  },
)

#set text(
  font: ("Georgia", "Libertinus Serif", "Times New Roman"),
  size: 9.8pt,
  fill: rgb("#141413"),
  lang: "en",
)

#set par(
  leading: 0.62em,
  spacing: 0.68em,
  first-line-indent: 1.2em,
  justify: true,
)

#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  v(1.1em, weak: true)
  block(sticky: true)[
    #set text(size: 11.5pt, weight: "bold", fill: rgb("#111827"))
    #if it.numbering != none [#counter(heading).display() #h(0.45em)]
    #it.body
    #v(0.25em)
    #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
  ]
  v(0.45em, weak: true)
}

#show heading.where(level: 2): it => {
  v(0.8em, weak: true)
  block(breakable: false)[
    #set text(size: 10.2pt, weight: "bold", fill: rgb("#1B365D"))
    #set par(first-line-indent: 0pt)
    #counter(heading).display() #h(0.35em) #it.body
  ]
  v(0.25em, weak: true)
}

#set math.equation(numbering: "(1)")
#show table.cell: it => {
  set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
  it
}

#show figure.caption: it => {
  set text(size: 8.5pt, fill: rgb("#333333"))
  set par(leading: 0.52em, first-line-indent: 0pt, justify: true)
  align(left)[#it]
}

#let note-rule(title, body) = {
  v(0.35em)
  block(
    width: 100%,
    inset: (left: 10pt, right: 9pt, top: 7pt, bottom: 7pt),
    stroke: (left: 2pt + rgb("#1B365D")),
    fill: rgb("#F7F6F2"),
    breakable: false,
  )[
    #set par(first-line-indent: 0pt, leading: 0.58em)
    #text(weight: "bold", size: 9.2pt, fill: rgb("#1B365D"))[#title.]
    #h(0.3em)
    #set text(size: 9.1pt, fill: rgb("#222222"))
    #body
  ]
  v(0.35em)
}

// ============================
// JOURNAL HEADER & TITLE BLOCK
// ============================
#block(width: 100%)[
  #set par(first-line-indent: 0pt)
  #text(size: 8pt, tracking: 0.08em, fill: rgb("#8B1E1E"), weight: "bold")[
    ORIGINAL RESEARCH ARTICLE | PLANETARY GEODESY & LUNAR MISSION ENGINEERING
  ]
  #v(5pt)
  #text(size: 16.5pt, weight: "bold", fill: rgb("#141413"))[
    SHADOWLINE 4.0: Paired-DEM Spherical-Geodesic Horizon Modeling, Live DE440 Ephemeris Audits, and Kleene $K_3$ Decision Sensitivity at the Lunar South Pole
  ]
  #v(7pt)
  #text(size: 10pt, weight: "bold", fill: rgb("#141413"))[
    Debanjan Biswas#super[1] and Aryan Anand#super[1]
  ] \
  #text(size: 8.6pt, fill: rgb("#444444"))[
    #super[1]Team Obsidian Cosmos, NASA Space Apps Challenge 2026, India \
    Open-Source Code & Verification Data: github.com/partofcosmos-site/shadowline-v4 | December 2026
  ]
  #v(6pt)
  #line(length: 100%, stroke: 0.9pt + rgb("#141413"))
]

// ============================
// ABSTRACT
// ============================
#block(width: 100%, inset: (top: 6pt, bottom: 8pt))[
  #set par(first-line-indent: 0pt, leading: 0.58em)
  #text(size: 9.4pt, weight: "bold", fill: rgb("#1B365D"))[Abstract.]
  #set text(size: 9.2pt, fill: rgb("#1E1E1E"))
  Near the lunar South Pole, the Sun skims the horizon at angles below 2.13 degrees because the Moon's spin axis is tilted by only 1.54 degrees. Under this grazing geometry, a meter-scale ridge that one elevation map smooths over can cast a long shadow and turn a predicted sunlit landing zone into a multi-day power blackout. Standard landing-site studies evaluate a single digital elevation model (DEM) as ground truth and often sample short seasonal snapshots or coarse multi-hour time steps. We present *SHADOWLINE 4.0*, an open, deterministic framework that compares paired 5 m/pixel NASA South Pole elevation products side by side: Lunar Orbiter Laser Altimeter (LOLA) laser altimetry (NASA GSFC PGDA Product 78; Barker et al., 2021) and Lunar Reconnaissance Orbiter Camera Narrow Angle Camera (LROC NAC) Shape-from-Shading topography (NASA GSFC PGDA Product 104 / Zenodo 17954508; Bertone et al., 2026). Rather than forcing a binary Go/No-Go call when the two maps disagree, SHADOWLINE 4.0 uses Strong Kleene three-valued logic ($K_3$: PASS, FAIL, UNKNOWN) combined with Monte Carlo elevation error propagation. We derive pole-safe South Polar Stereographic inverse equations that keep 32-bit GPU coordinate error under 0.22 m, reconcile the DE440 `MOON_PA` and `MOON_ME` frames (preventing a 662.9 m polar shift), implement nested 5 m to 300 km spherical horizon ray-marching, and verify a closed-form linear limb-darkened solar occultation integral to a residual of $1.10 times 10^(-14)$. Running uniform 1-hour live SHA-256-verified NASA JPL Horizons DE440 ephemerides over a full 365-day year (8,760 h) at Connecting Ridge (89.45° S, 222.69° E, $h = 2.042$ km), we eliminate 6-hour eclipse aliasing and obtain annual sunlit fractions of 80.22% (LDEM) and 80.37% ± 0.11% (SDEM) at 0 m, 84.44% and 84.65% ± 0.10% at 2 m, and 93.71% and 93.24% ± 0.07% at 10 m. Raising a solar mast from 0 m to 10 m cuts the worst single eclipse from 405.0 h to 138.0 h ($K_3$) and reduces the extra battery reserve needed for map disagreement from 22.5 kWh to 6.0 kWh (at 1.5 kW). We also quantify Direct-to-Earth (DTE) radio uptime across Deep Space Network (DSN) topocentric parallax (39.19% to 48.26% at a 0° mask; 2.13% to 22.66% at a 5° mask, with radio blackouts up to 562.0 h) and validate the framework against empirical 5 m Connecting Ridge illumination, roughness (+15.9% higher in SfS than LOLA), and Permanently Shadowed Region (PSR) ground truth.
  #v(4pt)
  #text(size: 8.6pt, fill: rgb("#444444"))[
    *Keywords:* Lunar South Pole; Digital Elevation Models; LOLA; LROC NAC Shape-from-Shading; JPL Horizons DE440; Kleene Three-Valued Logic; Connecting Ridge; Artemis Landing Site Selection.
  ]
  #v(2pt)
  #line(length: 100%, stroke: 0.6pt + rgb("#BBBBBB"))
]

// ============================
// SECTION 1: INTRODUCTION
// ============================
= Introduction

Solar-powered lunar landers and rovers, including NASA Commercial Lunar Payload Services (CLPS) vehicles and early Artemis surface elements, rely on photovoltaic arrays and lithium-ion batteries rather than radioisotope thermal generators (NASA Artemis III Science Definition Team, 2020). At the lunar equator, the Sun rises nearly overhead for two weeks and sets for two weeks. Near the lunar South Pole, the Moon's small 1.54° axial obliquity keeps the Sun circling close to the horizon like a distant headlight sweeping across rugged ground. Under these grazing angles, distant crater rims 200 to 350 km away and local ridges only a few meters tall jointly control whether a spacecraft receives continuous power or plunges into a 40 K (-233 °C) cryogenic freeze (Mazarico et al., 2011; Gläser et al., 2018).

Over the past fifteen years, orbital laser altimetry from the Kaguya (SELENE) mission and NASA's Lunar Orbiter Laser Altimeter (LOLA) transformed polar illumination modeling into a quantitative geometric problem. Noda et al. (2008) and Mazarico et al. (2011) mapped polar sunlit fractions and permanently shadowed regions (PSRs) using regional digital elevation models (DEMs) at 240 m/pixel, identifying elevated ridges near Shackleton, de Gerlache, and Malapert craters as prime power sites. Subsequent studies pushed spatial resolution to 20 m to 40 m/pixel (De Rosa et al., 2012; Gläser et al., 2014, 2018) and incorporated direct Lunar Reconnaissance Orbiter Camera (LROC) Wide and Narrow Angle Camera imagery to confirm small illuminated peaks tens of meters across (Speyerer & Robinson, 2013). Barker et al. (2021) produced improved 5 m/pixel LOLA south-polar DEMs (NASA GSFC PGDA Product 78) with explicit error maps, showing that even at 5 m/pixel roughly 90% of pixels lie between actual orbital laser tracks and are filled by smooth interpolation.

To recover meter-scale ridges and crater walls hidden inside those LOLA interpolation gaps, planetary cartographers introduced multiview optical Shape-from-Shading (SfS) tied to LOLA control networks (Alexandrov & Beyer, 2018; Hemmi et al., 2025; Bertone et al., 2026). NASA GSFC PGDA Product 104 (Bertone et al., 2026; Zenodo archive 10.5281/zenodo.17954508) provides 5 m/pixel LROC NAC SfS elevation mosaics across Artemis south-polar candidate regions. While SfS sharpens local relief, it remains geodetically tied to an a priori LOLA frame and can introduce small low-frequency photometric drifts. Neither elevation product is error-free.

In October 2024, NASA updated its Artemis III shortlist from 13 candidate landing regions to 9, removing Connecting Ridge from the immediate Artemis III downselection. Nevertheless, Connecting Ridge (linking Shackleton and de Gerlache craters near 89.45° S, 222.69° E, elevation 2.042 km) remains the canonical benchmark in lunar polar illumination literature (De Rosa et al., 2012; Gläser et al., 2018; Barker et al., 2021) and a leading candidate for long-term Artemis IV+ surface power stations.

Despite major advances in polar cartography, operational landing-site tools still suffer from three recurring weaknesses:
1. *Single-DEM Overconfidence:* Evaluating one elevation model at a time hides meter-scale disagreements between laser altimetry and optical SfS, turning uncertain sites into false binary clearances.
2. *Short-Window and Coarse-Cadence Aliasing:* Checking only a single summer month or stepping forward in 6-hour increments misses short grazing eclipses and understates worst-case winter battery drains.
3. *Decoupled Power and Radio Audits:* Reporting annual sunlight without simultaneous Direct-to-Earth (DTE) radio contact, Deep Space Network (DSN) topocentric parallax, and local touchdown scatter masks multi-week communication blackouts.

*SHADOWLINE 4.0* addresses all three gaps in a single deterministic, open-source pipeline. Instead of averaging two conflicting maps or trusting only one, it pairs LOLA (PGDA 78) and LROC NAC SfS (PGDA 104) through Strong Kleene three-valued logic ($K_3$), propagates elevation uncertainty via Monte Carlo sampling, evaluates 8,760 consecutive 1-hour live JPL Horizons DE440 epochs, and validates its predictions against empirical 5 m Connecting Ridge ground truth (Coyan et al., 2025).

#figure(
  placement: auto,
  image("figures_v2/fig1_nasa_orbital_context.png", width: 98%),
  caption: [*Orbital Context of the Lunar South Pole and Connecting Ridge.* Public-domain NASA GSFC Scientific Visualization Studio (SVS 5013) LOLA elevation maps locating the South Polar exploration zone and the elevated Connecting Ridge between Shackleton and de Gerlache craters, alongside the 1.54° grazing solar geometry that stretches meter-scale ridges into long polar shadows.],
) <fig:orbital>

// ============================
// SECTION 2: DATA & GEODESY
// ============================
= Data Sources and Geodetic Frame Alignment

Accurate polar horizon modeling requires every elevation raster and celestial ephemeris vector to share an identical lunar reference sphere, map projection, and body-fixed coordinate frame. Table 1 lists the primary NASA and empirical datasets integrated into SHADOWLINE 4.0.

#figure(
  placement: auto,
  kind: table,
  caption: [*Primary NASA, Ephemeris, and Empirical Validation Datasets Used in SHADOWLINE 4.0.*],
  table(
    columns: (1.25fr, 1.2fr, 1.35fr, 1.9fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (left, left, left, left),
    table.hline(stroke: 1.0pt + rgb("#141413")),
    [*Source / Product*], [*Resolution / Cadence*], [*Reference / Identifier*], [*Role in SHADOWLINE 4.0*],
    table.hline(stroke: 0.5pt + rgb("#141413")),
    [NASA PGDA Product 78], [5 m/px (approx. 15 m eff.)], [Barker et al. (2021), PSS 203], [Baseline LOLA laser altimetry (LDEM) & gap audit],
    [NASA PGDA Product 104], [5 m/px (14 files, 24.74 GiB)], [Bertone et al. (2026), PSJ; Zenodo 17954508], [LROC NAC Shape-from-Shading relief (SDEM)],
    [JPL Horizons DE440/441], [1-hour uniform (8,760 h)], [Park et al. (2021), AJ 161:105], [Live SHA-256 Sun & Earth topocentric vectors],
    [NASA GSFC SVS 5013], [Orbital elevation plates], [svs.gsfc.nasa.gov/5013], [Regional South Pole & Connecting Ridge context],
    [Empirical 5 m Benchmark], [5 m/px (9 km² survey)], [Coyan et al. (2025) / TerraNova], [Touchdown scatter, roughness & micro-PSR check],
    table.hline(stroke: 1.0pt + rgb("#141413")),
  ),
) <tab:datasets>

== Pole-Safe South Polar Stereographic Inverse Mapping

NASA Planetary Data System (PDS) LOLA and LROC South Polar GeoTIFFs use a tangent South Polar Stereographic projection centered at latitude $phi_0 = -90 degree$, central meridian $lambda_0 = 0 degree$ E, scale factor $k_0 = 1$, zero false easting and northing, and the LOLA reference sphere radius $R_M = 1737.4 " km"$ (distinct from the mean lunar radius of $1737.151 " km"$). Raster pixel centers $(i, j)$ map to planar coordinates via $x_0 = x_"ul" + (j + 0.5) Delta x$ and $y_0 = y_"ul" - (i + 0.5) Delta y$, accounting for downward-increasing image rows.

In standard textbooks, the inverse latitude formula is written as $phi = arcsin(-cos c)$, where $c = 2 arctan(rho / (2 R_M k_0))$ and $rho = sqrt(x^2 + y^2)$. Very close to the South Pole ($rho << R_M$), $cos c$ approaches 1. In 32-bit floating-point arithmetic (such as browser WebGL shaders), subtracting numbers near 1 causes catastrophic cancellation and visible coordinate jitter. SHADOWLINE 4.0 eliminates this drift by expressing latitude directly in terms of the half-angle:
$ phi = -pi / 2 + 2 arctan(rho / (2 R_M k_0)), quad lambda = "atan2"(x, y) $ <eq:stereo>
Because $arctan(rho / (2 R_M k_0))$ remains linear and well-conditioned as $rho -> 0$, @eq:stereo bounds 32-bit polar coordinate error strictly below *0.22 m* across the entire South Polar cap.

== Reconciling DE440 `MOON_PA` and `MOON_ME` Coordinate Frames

A common source of silent error in lunar navigation code is mixing the Moon's two body-fixed reference frames. NASA PDS cartographic maps (LOLA and LROC) are published in the Mean Earth/Polar Axis frame (`MOON_ME`), whereas JPL DE440/DE441 dynamical integrations (Park et al., 2021) operate in the Principal Axis frame (`MOON_PA`). Applying the official DE440 fixed Euler rotation between `MOON_PA` and `MOON_ME` is mandatory: omitting it shifts a South Pole target by *662.9 m* (and an equatorial target by *875.2 m*), which is more than 130 pixels on a 5 m DEM and easily displaces a lander off a narrow sunlit crest into a deep crater shadow.

#figure(
  placement: auto,
  image("figures_v2/fig2_nasa_pgda104_ldem_sdem.png", width: 98%),
  caption: [*Direct Comparison of Paired 5 m/pixel NASA Elevation Products.* Authentic NASA GSFC PGDA Product 104 plate (Bertone et al., 2026) comparing LOLA laser altimetry (LDEM, left) against LROC NAC Shape-from-Shading (SDEM, right). Optical shading resolves crisp meter-scale ridges and small crater rims inside the smooth interpolation gaps between LOLA laser tracks.],
) <fig:pgda104>

// ============================
// SECTION 3: METHODOLOGY
// ============================
= Methodology: Horizon Ray-Marching, Limb-Darkened Flux, and Kleene $K_3$ Logic

== Nested Spherical-Geodesic Horizon Ray-Marching

Because the Moon lacks an atmosphere, optical refraction is zero and surface visibility is purely geometric. For a candidate site at ground elevation $h_"ground"$ with a solar array or antenna mast of height $h_"mast"$, the observer sits at radial distance $r_"obs" = R_M + h_"ground" + h_"mast"$ from the lunar center. Along 720 discrete azimuths ($Delta psi = 0.5 degree$, matching the Sun's $0.53 degree$ angular diameter as recommended by De Rosa et al., 2012), SHADOWLINE 4.0 marches outward along great-circle geodesics in a nested step schedule: fine 5 m steps near the lander (capturing nearby boulders and ridge crests), transitioning smoothly through medium steps out to a 300 km perimeter (capturing distant polar massifs).

At ground arc distance $s$ (central angle $alpha = s / R_M$), a terrain sample of radius $r_"terr"(s, psi) = R_M + h_"terr"(s, psi)$ subtends an exact spherical elevation angle:
$ theta(s, psi) = arctan((r_"terr"(s, psi) cos alpha - r_"obs") / (r_"terr"(s, psi) sin alpha)) $ <eq:horiz>
The local horizon mask along azimuth $psi$ is the maximum obstruction angle over the full search range:
$ H(psi) = max_(s in (0, 300 " km"]) theta(s, psi) $ <eq:hmax>
Using @eq:horiz rather than a flat-plane approximation automatically includes lunar curvature, ensuring that distant mountains drop below the spherical horizon by the exact geometric amount ($approx s^2 / (2 R_M)$ at moderate range, exact at 300 km).

== Closed-Form Linear Limb-Darkened Solar Flux Integration

Treating the Sun as a point source creates artificial step-function power cutoffs. At 1 AU, the solar disk spans an angular radius $R_sun approx 0.2666 degree$ (full diameter $0.533 degree$), and its surface brightness decreases toward the edge according to linear limb darkening $I(mu) = I_0 (1 - u + u mu)$, where $mu = sqrt(1 - (r / R_sun)^2)$ and $u = 0.6$ for broadband visible-to-near-infrared photovoltaic response.

Let $h_"norm" = (H(psi_sun) - alpha_sun) / R_sun in [-1, 1]$ denote the normalized horizon height across the solar disk (where $h_"norm" <= -1$ is 100% sunlit and $h_"norm" >= +1$ is 0% sunlit). For a locally horizontal horizon, the unocculted limb-darkened flux fraction $F(h_"norm"; u)$ evaluates in exact closed form by separating the uniform disk segment ($1 - u$ term) and the spherical-cap limb-darkened integral ($u$ term):
$ F(h_"norm"; u) = ((1 - u) A_"seg"(h_"norm") + u L_"cap"(h_"norm")) / (pi (1 - u / 3)) $ <eq:limb>
Against high-order adaptive numerical quadrature across 1,000 test points, our closed-form implementation achieves a maximum absolute residual of *$1.10 times 10^(-14)$* while running orders of magnitude faster in both Python and browser WebGL. When the local horizon tilts steeply across the solar azimuth ($|dif H \/ dif psi| > 0$), SHADOWLINE 4.0 switches to a 2D sloped-horizon numerical quadrature over the circular disk to preserve sub-percent power accuracy.

== Strong Kleene Three-Valued Logic ($K_3$) and Uncertainty Propagation

When LOLA (LDEM) and LROC SfS (SDEM) disagree on horizon elevation by even $0.25 degree$, one model can predict full solar power while the other predicts an eclipse. Binary classifiers hide this disagreement. SHADOWLINE 4.0 maps each DEM's evaluation at epoch $t$ into a three-valued Kleene state in ${T, U, F}$ (where $T$ = PASS, $F$ = FAIL, and $U$ = UNKNOWN) after propagating vertical DEM uncertainty via Monte Carlo horizon perturbations. The composite mission state $S_"K3" = S_"LDEM" and_"K3" S_"SDEM"$ follows the Strong Kleene conjunction table shown in Table 2.

#figure(
  placement: auto,
  kind: table,
  caption: [*Strong Kleene ($K_3$) Paired-DEM Decision Matrix Used in SHADOWLINE 4.0.* A site or epoch clears as PASS only when both LOLA and LROC SfS agree.],
  table(
    columns: (1.25fr, 1.2fr, 1.35fr, 1.9fr),
    stroke: none,
    inset: (x: 6pt, y: 4.5pt),
    align: (center, center, center, left),
    table.hline(stroke: 1.0pt + rgb("#141413")),
    [*LOLA (LDEM)*], [*LROC SfS (SDEM)*], [*Composite $K_3$*], [*Operational Mission Action*],
    table.hline(stroke: 0.5pt + rgb("#141413")),
    [PASS ($T$)], [PASS ($T$)], [*PASS ($T$)*], [Invariant safe clearance; both elevation maps agree.],
    [FAIL ($F$)], [FAIL ($F$)], [*FAIL ($F$)*], [Confirmed shadow or slope hazard; reject site or window.],
    [PASS ($T$)], [FAIL ($F$)], [*UNKNOWN ($U$)*], [Decision reversal: raise solar mast or task LROC stereo recon.],
    [FAIL ($F$)], [PASS ($T$)], [*UNKNOWN ($U$)*], [Map conflict: hold clearance and budget extra battery margin.],
    [Any ($T, U$)], [UNKNOWN ($U$)], [*UNKNOWN ($U$)*], [Borderline Monte Carlo uncertainty; flag for engineering review.],
    table.hline(stroke: 1.0pt + rgb("#141413")),
  ),
) <tab:kleene>

To convert map disagreement directly into spacecraft hardware mass, SHADOWLINE 4.0 computes the worst-case eclipse-duration discrepancy between the conservative $K_3$ bound and the optimistic single-DEM estimate, expressed as an extra battery energy margin for a nominal lander survival load $P_"load" = 1.5 " kW"$:
$ Delta E_"batt" = P_"load" dot (tau_"dark, K3" - min(tau_"dark, LDEM", tau_"dark, SDEM")) $ <eq:batt>

// ============================
// SECTION 4: ANNUAL RESULTS
// ============================
= Full-Year 1-Hour Ephemeris Results at Connecting Ridge

To avoid seasonal bias and 6-hour eclipse aliasing, we executed a uniform 1-hour live NASA JPL Horizons DE440 audit across 365.0 days (8,760 consecutive hourly epochs) at Connecting Ridge (89.45° S, 222.69° E, $h = 2.042 " km"$), supplemented by dedicated 30.0-day (720 h) peak summer and deep winter stress tests. Every live ephemeris download is cryptographically locked by SHA-256 digest (`s1: 3d7e4ee3`, `s2: db8b268f`, `e1: 3f70a48d`, `e2: 10c1ccb7`). Figure 3 illustrates the hourly DE440 solar/Earth tracks alongside the limb-darkened occultation profile, and Table 3 reports the full quantitative audit across 0 m, 2 m, and 10 m mast heights.

#figure(
  placement: auto,
  image("figures_v2/fig3_de440_and_limb_darkening.png", width: 98%),
  caption: [*Live JPL Horizons DE440 Ephemeris Dynamics and Limb-Darkened Occultation Curve.* Left: Uniform 1-hour topocentric Sun and Earth elevation tracks at Connecting Ridge across the annual cycle. Right: Exact closed-form linear limb-darkening ($u = 0.6$) solar flux transition versus normalized horizon height, verified to a numerical residual of $1.10 times 10^(-14)$.],
) <fig:de440>

#figure(
  placement: auto,
  kind: table,
  caption: [*Full-Year (8,760 h) and Seasonal (720 h) Illumination, $K_3$ Uncertainty, and Battery Margin Audit at Connecting Ridge (89.45° S, 222.69° E, $h = 2.042$ km).*],
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto),
    stroke: none,
    inset: (x: 4.5pt, y: 4.5pt),
    align: (left, right, right, right, right, right, right, right),
    table.hline(stroke: 1.0pt + rgb("#141413")),
    [*Window / Mast*], [*LDEM Sun*], [*SDEM Sun (±1σ)*], [*Max Dark (L/S/K₃)*], [*K₃ PASS*], [*K₃ UNK*], [*K₃ FAIL*], [*$Delta E_"batt"$ (1.5 kW)*],
    table.hline(stroke: 0.5pt + rgb("#141413")),
    [Annual 0 m], [80.22%], [80.37% ± 0.11%], [405 / 390 / 405 h], [79.08%], [2.43%], [18.49%], [22.5 kWh],
    [Annual 2 m], [84.44%], [84.65% ± 0.10%], [214 / 206 / 214 h], [83.78%], [1.53%], [14.69%], [12.0 kWh],
    [Annual 10 m], [93.71%], [93.24% ± 0.07%], [134 / 135 / 138 h], [93.16%], [0.63%], [6.21%], [6.0 kWh],
    table.hline(stroke: 0.5pt + rgb("#AAAAAA")),
    [Summer 30 d (All)], [100.00%], [100.00%], [0 / 0 / 0 h], [100.00%], [0.00%], [0.00%], [0.0 kWh],
    [Winter 30 d (0 m)], [38.75%], [40.69% ± 0.62%], [Deep winter], [36.11%], [5.28%], [58.61%], [38 h UNK],
    table.hline(stroke: 1.0pt + rgb("#141413")),
  ),
) <tab:annual>

Three engineering conclusions stand out immediately from Table 3 and Figure 4:
1. *Non-Linear Mast Leverage:* Elevating solar panels from a 0 m ground deck to a 2 m lander deck cuts the longest continuous eclipse nearly in half (from 405.0 h to 214.0 h) while adding 4.70 percentage points of guaranteed $K_3$ PASS sunlight. Extending to a 10 m deployable mast pushes guaranteed annual sunlight to *93.16%*, trims the worst single eclipse to *138.0 h* (5.75 days), and shrinks the $K_3$ UNKNOWN zone from 2.43% down to 0.63%.
2. *Battery Mass Savings:* At a 1.5 kW survival draw, the extra lithium-ion battery margin required purely to absorb inter-DEM eclipse disagreement drops from *22.5 kWh* at 0 m to *12.0 kWh* at 2 m and *6.0 kWh* at 10 m. At typical space-qualified battery specific energies (approx. 150 Wh/kg), a 10 m lightweight mast saves roughly 110 kg of uncertainty-driven battery mass compared with a ground-level array.
3. *Summer Snapshot Bias:* All three mast heights show 100.0% continuous sunlight during the 30-day peak southern summer window, yet a 0 m package drops to 38.75% (LDEM) / 40.69% (SDEM) in deep winter with 38 hours (5.28%) of direct map disagreement. Mission sizing based on summer-only windows severely underestimates winter survivability requirements.

#figure(
  placement: auto,
  image("figures_v2/fig4_annual_k3_and_battery_trade.png", width: 98%),
  caption: [*Annual $K_3$ Decision Sensitivity, DSN Parallax, and Battery Margin Trade-Off.* Compares guaranteed PASS, UNKNOWN hold, and FAIL fractions across 0 m, 2 m, and 10 m masts alongside the worst-case single-eclipse battery reserve penalty ($Delta E_"batt"$ at 1.5 kW) and DTE communication sensitivity.],
) <fig:annual>

// ============================
// SECTION 5: DTE & DSN PARALLAX
// ============================

=== Cadence Aliasing Audit and Winter Rim-Grazing Ambiguity Peak

A subtle methodological pitfall in polar illumination studies is stepping celestial ephemerides at coarse 6-hour intervals (1,460 steps/year) rather than uniform 1-hour intervals (8,760 steps/year). Comparing our live DE440 6-hour run against our uniform 1-hour run across the identical 365-day cycle reveals three quantitative aliasing distortions (Figure 6a and Table 4):

1. *Understated Low-Mast Battery Margins:* At 0 m and 2 m mast heights, 6-hour stepping blurs eclipse onset and exit boundaries, understating the inter-DEM battery reserve penalty $Delta E_"batt"$ by *20.0%* (18.0 kWh vs. 22.5 kWh at 0 m) and *25.0%* (9.0 kWh vs. 12.0 kWh at 2 m), while inflating Monte Carlo $plus.minus 1 sigma$ dispersion by 2.7x (0.30% vs. 0.11% at 0 m).
2. *Overstated High-Mast Margin:* At 10 m, 6-hour quantization rounds a 4-hour inter-DEM eclipse difference up to a 6-hour discrete step, overstating $Delta E_"batt"$ by *+50.0%* (9.0 kWh vs. 6.0 kWh).
3. *Non-Monotonic Winter Rim-Grazing Ambiguity:* Across the deep-winter 30-day window (720 h at 1-hour cadence), $K_3$ UNKNOWN ambiguity does not decline monotonically with mast height. Instead, it *peaks at 7.36% (53 h) on a 2 m lander deck* (higher than 5.28% / 38 h at 0 m) before falling to 3.33% (24 h) at 10 m. At 2 m elevation, the winter Sun grazes directly along the meter-scale rim crest where LOLA interpolation and LROC SfS diverge most sharply; only a 10 m mast lifts the array cleanly above that noisy horizon band, raising guaranteed winter $K_3$ PASS sunlight from 37.08% (0 m) and 49.31% (2 m) to *75.28%* (10 m).

#figure(
  placement: auto,
  table(
    columns: (1.25fr, 0.85fr, 0.85fr, 0.95fr, 0.85fr, 0.95fr),
    stroke: none,
    inset: (x: 5pt, y: 4.5pt),
    align: (left, right, right, right, right, right),
    table.hline(stroke: 1pt + rgb("#111827")),
    table.header(
      [*Audit Case / Mast*], [*Step*], [*$K_3$ PASS*], [*$K_3$ UNK*], [*Max Dark*], [*$Delta E_"batt"$*]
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
  caption: [*Cadence Aliasing (6-Hour vs. 1-Hour DE440) and Deep-Winter Multi-Mast Ambiguity Breakdown.* Coarse 6-hour stepping distorts battery reserve penalties by -25% to +50%, while deep-winter rim grazing produces a non-monotonic $K_3$ UNKNOWN peak (7.36%) at 2 m mast height.],
)


= Direct-to-Earth Communications and DSN Topocentric Parallax

Continuous solar power is insufficient if a lander cannot downlink science data or receive fault-recovery commands. Because Earth sits near the lunar South Pole horizon and traces a monthly optical-libration oval of roughly ±7.9° in longitude and ±6.7° in latitude, Earth repeatedly dips behind local crater walls. Furthermore, NASA's three Deep Space Network (DSN) complexes (Goldstone, Madrid, and Canberra) are separated across Earth's 12,742 km diameter. As seen from the Moon, this baseline introduces up to 0.95° of topocentric parallax, meaning that geocenter-only visibility calculations misstate true ground-station contact windows.

Table 4 summarizes our 8,760-hour Direct-to-Earth (DTE) audit at Connecting Ridge under both an idealized 0° geometric horizon mask and a realistic 5° operational antenna elevation mask (required to avoid multipath signal bounce off rough polar regolith).

#figure(
  placement: auto,
  kind: table,
  caption: [*Full-Year (8,760 h) Direct-to-Earth Radio Uptime, DSN Parallax Spread, and Simultaneous Sun + Radio Availability at Connecting Ridge.*],
  table(
    columns: (auto, auto, auto, auto, auto),
    stroke: none,
    inset: (x: 6pt, y: 4.5pt),
    align: (left, right, right, right, right),
    table.hline(stroke: 1.0pt + rgb("#141413")),
    [*Antenna Elevation Mask*], [*Geocenter Uptime*], [*DSN Parallax Range*], [*Max Radio Blackout*], [*Sun $and$ DTE ($K_3$ PASS)*],
    table.hline(stroke: 0.5pt + rgb("#141413")),
    [0° Geometric Mask], [43.72%], [39.19% to 48.26%], [374.0 h (15.6 days)], [40.50%],
    [5° Operational Mask], [15.70%], [2.13% to 22.66%], [562.0 h (23.4 days)], [14.91%],
    table.hline(stroke: 1.0pt + rgb("#141413")),
  ),
) <tab:dte>

The operational constraint is severe. Under a 0° mask, simultaneous sunlight and DTE radio contact occur only *40.50%* of the year, with unbroken radio blackouts lasting up to *374.0 h* (15.6 days). Once a realistic 5° operational mask is enforced, DSN station uptime varies dramatically from *2.13%* to *22.66%* depending on station latitude and lunar declination, simultaneous Sun + DTE $K_3$ availability falls to *14.91%*, and the longest radio silence stretches to *562.0 h* (23.4 days). Sustained operations on Connecting Ridge therefore require either robust onboard autonomy during three-week radio blackouts or an orbital polar communications relay (such as NASA's LunaNet).

// ============================
// SECTION 6: EMPIRICAL 5m VALIDATION
// ============================

Comparing seasonal synodic windows exposes a fundamental *power-versus-communications anti-correlation* at the lunar South Pole (Figure 6b). Because Earth's selenographic declination swings opposite to the Sun's across the solstices, Earth rises higher above the Connecting Ridge horizon during southern winter (48.06% geocenter DTE at a 0 deg mask; 20.42% at 5 deg) than during southern summer (39.03% at 0 deg; 13.33% at 5 deg). Under a realistic 5 deg operational antenna mask, the DSN topocentric parallax spread drops all the way to *0.00%* for at least one northern-hemisphere complex during both 30-day solstice windows (0.00% to 19.72% in summer; 0.00% to 28.47% in winter), proving that single-complex or geocenter-only link budgets can miss month-long ground-station blackouts.

#figure(
  placement: auto,
  image("figures_v2/fig6_cadence_aliasing_and_seasonal_dte.png", width: 100%),
  caption: [*Cadence Aliasing Bias and Seasonal Power-vs-DTE Anti-Correlation.* Left: Coarse 6-hour ephemeris stepping distorts inter-DEM battery reserve penalties by -20% to +50% relative to uniform 1-hour DE440 integration. Right: Guaranteed 10 m $K_3$ sunlight falls from 100.0% in summer to 75.3% in winter while DTE radio uptime rises, with DSN parallax error bars reaching 0.0% at both solstices under a 5 deg antenna mask.],
)


= Empirical 5-Meter Validation, Surface Roughness, and PSR Verification

Regional 20 m to 240 m elevation models portray Connecting Ridge as a smooth, forgiving crest. To test SHADOWLINE 4.0 against measured high-resolution surface ground truth, we cross-checked our methodology against the empirical 5 m/pixel Connecting Ridge benchmark dataset centered at 89.439° S, 222.856° E (Coyan et al., 2025 / TerraNova Robotics, 2025). Table 5 documents the sharp illumination cliff created by a 100-meter touchdown scatter.

#figure(
  placement: auto,
  kind: table,
  caption: [*Empirical 5 m/pixel Connecting Ridge Touchdown Sensitivity (89.439° S, 222.856° E; Coyan et al., 2025).* Drifting 100 m northwest (-4.61 m elevation drop) halves 2 m sunlight and doubles the longest eclipse.],
  table(
    columns: (auto, auto, auto, auto, auto),
    stroke: none,
    inset: (x: 6pt, y: 4.5pt),
    align: (left, right, right, right, right),
    table.hline(stroke: 1.0pt + rgb("#141413")),
    [*Touchdown Offset*], [*2 m Mast Sun*], [*2 m Max Dark*], [*4 m Mast Sun*], [*4 m Max Dark*],
    table.hline(stroke: 0.5pt + rgb("#141413")),
    [On-Crest Target (0 m)], [89.86%], [236 h (9.8 d)], [94.01%], [99 h (4.1 d)],
    [100 m West], [88.58%], [168 h (7.0 d)], [93.58%], [138 h (5.8 d)],
    [100 m Northwest (-4.61 m)], [50.38%], [473 h (19.7 d)], [75.32%], [345 h (14.4 d)],
    table.hline(stroke: 1.0pt + rgb("#141413")),
  ),
) <tab:empirical>

Moving just 100 meters northwest of the ridge crest drops surface elevation by 4.61 m, cutting 2 m solar illumination from *89.86%* to *50.38%* and doubling the worst continuous darkness from *236 h* to *473 h* (19.7 days). Even with a 4 m mast, the 100 m northwest offset experiences a 345 h (14.4-day) freeze. Precision terrain-relative navigation (< 50 m 3-sigma touchdown ellipse) is therefore essential for polar ridge landings.

Three additional empirical 5 m results directly validate the dual-DEM approach (Figure 5):
1. *5-Meter Surface Roughness Divergence (+15.9%):* Across the Connecting Ridge survey area, the 5 m LROC SfS model measures a root-mean-square elevation roughness $S(5 " m") = 0.277 " m"$ (Hurst exponent $H = 0.845$), compared with $S(5 " m") = 0.239 " m"$ ($H = 0.854$) in 5 m LOLA altimetry. Optical SfS therefore exposes *15.9% greater meter-scale terrain roughness* that interpolated laser altimetry smooths away, directly affecting rover suspension sizing and wheel slip.
2. *Refutation of a 20-Meter PSR Artifact:* A coarser 20 m elevation map flagged a candidate Permanently Shadowed Region 590 m from the crest (89.4209° S, 223.5772° E). At 5 m/pixel, direct ray-tracing refutes permanent shadow (`PSR_5m = false`, shadow-persistence ratio `PRO = 0.4475`), preventing a rover from traversing toward a sunlit false-positive ice target.
3. *Confirmation of Reachable Micro-PSR Cold Traps:* True 5 m permanently shadowed areas occupy *0.05345 km²* (0.594% of the 9 km² survey domain), confirming two scientifically valid water-ice cold traps within rover traverse range at *89.4759° S, 223.2799° E* (1,125 m from crest, `PRO_5m = 0.3679`) and *89.4844° S, 221.4479° E* (1,432 m from crest, `PRO_5m = 0.6614`).

#figure(
  placement: auto,
  image("figures_v2/fig5_empirical_5m_connecting_ridge.png", width: 98%),
  caption: [*Empirical 5 m/pixel Connecting Ridge Validation.* Left: Sharp illumination and max-eclipse cliff across a 100 m touchdown scatter (-4.61 m NW drop). Center: Surface roughness gap (+15.9% higher $S(5" m")$ in SfS than LOLA). Right: 5 m PSR verification refuting the false 20 m artifact at 590 m while confirming reachable micro-PSR cold traps at 1,125 m and 1,432 m.],
) <fig:empirical>

// ============================
// SECTION 7: VERIFICATION & LIMITATIONS
// ============================
= Software Verification, Limitations, and Scientific Provenance

Every mathematical core in SHADOWLINE 4.0 is backed by an automated deterministic test suite (`scripts/test_scientific_pipeline.py`) running in Python 3.12 with `pytest`, alongside a zero-backend browser WebGL/Three.js explorer (`partofcosmos-site.github.io/shadowline-v4`). Table 6 summarizes the four automated verification gates executed on every repository commit.

#figure(
  placement: auto,
  kind: table,
  caption: [*Deterministic Automated Verification Suite (`pytest scripts/test_scientific_pipeline.py`, 4/4 Passing).*],
  table(
    columns: (auto, 1fr, auto),
    stroke: none,
    inset: (x: 6pt, y: 4.5pt),
    align: (left, left, center),
    table.hline(stroke: 1.0pt + rgb("#141413")),
    [*Gate*], [*Physical & Numerical Invariant Verified*], [*Status*],
    table.hline(stroke: 0.5pt + rgb("#141413")),
    [Gate 1], [Spherical horizon dip on smooth Moon ($R_M = 1737.4$ km) & pole-safe inverse bound ($< 0.22$ m)], [PASS],
    [Gate 2], [Closed-form linear limb-darkening occultation integral vs. numerical quadrature ($<= 1.10 times 10^(-14)$)], [PASS],
    [Gate 3], [DE440 `MOON_PA` to `MOON_ME` frame rotation & azimuthal mesh convergence (720 rays)], [PASS],
    [Gate 4], [Strong Kleene $K_3$ truth-table invariants, JSON bundle schema, and SHA-256 ephemeris integrity], [PASS],
    table.hline(stroke: 1.0pt + rgb("#141413")),
  ),
) <tab:gates>

== Honest Provenance and Current Limitations

Rigorous planetary engineering requires separating verified measurements from modeled approximations and stating current boundaries openly:
1. *Data Provenance:* All 8,760-hour annual and 720-hour seasonal solar/Earth ephemerides are live SHA-256-verified NASA JPL Horizons DE440 downloads. All 5 m Connecting Ridge touchdown-scatter, roughness, and PSR metrics are drawn directly from the empirical 5 m dataset (Coyan et al., 2025). All orbital imagery is public-domain NASA GSFC (SVS 5013 and PGDA 104).
2. *Sub-5-Meter Boulders and Thermal Inertia:* Even 5 m/pixel SfS rasters cannot resolve 0.5 m to 2 m boulders that can shadow low rover solar panels, and SHADOWLINE 4.0 currently models direct geometric irradiance rather than full regolith thermal inertia or doubly scattered crater-wall light inside PSRs (Gläser et al., 2018).
3. *Multi-Site Scaling:* While the browser explorer supports arbitrary user pins across the South Polar cap, full 8,760-hour paired-DEM Monte Carlo runs in this paper focus on Connecting Ridge as the primary benchmark; extending uniform 1-hour paired-DEM audits to all nine October 2024 Artemis III regions (including Mons Mouton, Malapert Massif, and Nobile Rim) is the immediate next milestone.
4. *AI Tool Disclosure:* In full compliance with NASA Space Apps Challenge 2026 and open-science transparency standards, generative AI tools were used as assistive aids for literature organization, WebGL/TypeScript scaffolding, and Typst typesetting. All astrodynamic equations, ephemeris ingestions, numerical checks, and empirical validations were executed and verified in deterministic Python code against primary NASA PDS and JPL Horizons sources.

// ============================
// SECTION 8: CONCLUSIONS
// ============================
= Conclusions and Operational Mission Recommendations

Pairing 5 m/pixel LOLA laser altimetry (PGDA 78) with 5 m/pixel LROC NAC Shape-from-Shading topography (PGDA 104) through Strong Kleene three-valued logic ($K_3$) exposes meter-scale shadowing risks that single-DEM tools conceal. Across a full 8,760-hour live DE440 annual audit at Connecting Ridge, SHADOWLINE 4.0 demonstrates that mast elevation (0 m to 10 m) is the single highest-leverage design parameter for polar survival, raising guaranteed annual sunlight from 79.08% to 93.16%, shrinking the worst continuous freeze from 405.0 h to 138.0 h, and cutting uncertainty-driven battery mass by 73% (22.5 kWh down to 6.0 kWh at 1.5 kW).

Before approving any lunar South Pole landing site or rover traverse, mission planners should enforce five quantitative rules directly supported by this study:
1. *Require Dual-DEM $K_3$ PASS:* Never clear a landing window on a single interpolated DEM; treat any LOLA/SfS conflict as UNKNOWN until mitigated by mast height or targeted LROC NAC stereo imaging.
2. *Size Batteries to the $K_3$ Worst Eclipse Plus Margin:* Size lithium-ion survival reserves against the uniform 1-hour annual worst eclipse plus $Delta E_"batt"$ rather than summer averages.
3. *Audit the Full 100 m Landing Ellipse:* Require precision terrain-relative navigation (< 50 m 3-sigma scatter) on polar ridges, where a 100 m northwest miss doubles maximum eclipse duration (236 h to 473 h).
4. *Plan for Multi-Week DTE Silence:* Evaluate Direct-to-Earth links with DSN topocentric parallax and a 5° operational mask (14.91% simultaneous Sun + DTE at Connecting Ridge; up to 23.4 days silent), provisioning either onboard fault autonomy or a LunaNet polar relay.
5. *Verify Ice Targets at 5-Meter Resolution:* Confirm `PSR_5m = true` before committing a drill rover so mission time is never lost on sunlit 20 m map artifacts.

#note-rule("Connecting Ridge Operational Verdict (89.45° S, 222.69° E)")[
  *Conditional Go for Elevated-Mast, Precision-Guided Missions.* Connecting Ridge offers 93.16% guaranteed annual sunlight on a 10 m mast and verified micro-PSR water-ice targets 1.1 to 1.4 km away, making it a strong candidate for sustained Artemis IV+ power infrastructure. It is unsuitable for low-deck (0 m to 2 m) landers with wide touchdown scatter (> 50 m) or no lunar relay support.
]

// ============================
// REFERENCES
// ============================
#heading(numbering: none)[References]

#set text(size: 8.6pt)
#set par(leading: 0.54em, spacing: 0.42em, first-line-indent: 0pt, hanging-indent: 1.5em)

Alexandrov, O., & Beyer, R. A. (2018). Multiview Shape-from-Shading for planetary images. *Earth and Space Science*, 5, 652–666. DOI: 10.1029/2018EA000390.

Barker, M. K., Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Head, J. W. (2021). Improved LOLA elevation maps for South Pole landing sites: Error estimates and their impact on illumination conditions. *Planetary and Space Science*, 203, 105119. DOI: 10.1016/j.pss.2020.105119. (NASA GSFC PGDA Product 78: pgda.gsfc.nasa.gov/products/78).

Bertone, S., Barker, M. K., Mazarico, E., et al. (2026). High-resolution Lunar South Pole digital elevation models from LROC NAC Shape-from-Shading. *The Planetary Science Journal*. DOI: 10.3847/PSJ/ae5b70. (NASA GSFC PGDA Product 104: pgda.gsfc.nasa.gov/products/104; Zenodo dataset DOI: 10.5281/zenodo.17954508, 14 files, 24.74 GiB).

Coyan, J., et al. / TerraNova Robotics (2025). Empirical 5 m/pixel Connecting Ridge illumination, surface roughness, and micro-PSR verification dataset (89.439° S, 222.856° E).

De Rosa, D., Bussey, B., Cahill, J. T., Lutz, T., Crawford, I. A., Hackwill, T., Gasselt, S. v., Neukum, G., Witte, L., McGovern, A., Grindrod, P. M., & Carpenter, J. D. (2012). Characterisation of potential landing sites for the European Space Agency's Lunar Lander project. *Planetary and Space Science*, 74(1), 224–246. DOI: 10.1016/j.pss.2012.08.002.

Gläser, P., Scholten, F., De Rosa, D., Marco Figuera, R., Oberst, J., Mazarico, E., Neumann, G. A., & Robinson, M. S. (2014). Illumination conditions at the lunar south pole using high resolution Digital Terrain Models from LOLA. *Icarus*, 243, 78–90.

Gläser, P., Oberst, J., Neumann, G. A., Mazarico, E., Speyerer, E. J., & Robinson, M. S. (2018). Illumination conditions at the lunar poles: Implications for future exploration. *Planetary and Space Science*, 162, 170–178. DOI: 10.1016/j.pss.2017.07.006.

Hemmi, R., Inoue, H., Kikuchi, H., Sato, H., Miyamoto, H., Otake, H., & Yamamoto, M. (2025). LROC NAC-derived meter-scale topography of the Moon's South Polar landing sites: Digital terrain models and their quality assessments. *The Planetary Science Journal*, 6(11), 264. DOI: 10.3847/PSJ/ae10a4. (Zenodo dataset DOI: 10.5281/zenodo.17153447).

Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Torrence, M. H. (2011). Illumination conditions of the lunar polar regions using LOLA topography. *Icarus*, 211(2), 1066–1081. DOI: 10.1016/j.icarus.2010.10.030.

NASA Artemis III Science Definition Team (2020). *Artemis III Science Definition Report* (NASA/SP-20205009602), and NASA October 2024 Update on Nine Artemis III Candidate Landing Regions.

NASA Goddard Space Flight Center Scientific Visualization Studio (SVS 5013). *Artemis III Candidate Landing Regions* (svs.gsfc.nasa.gov/5013).

NASA Jet Propulsion Laboratory (JPL). *Horizons On-Line Ephemeris System* (DE440/DE441 Planetary and Lunar Ephemerides; ssd.jpl.nasa.gov/horizons).

Noda, H., Araki, H., Goossens, S., Ishihara, Y., Matsumoto, K., Tazawa, S., Kawano, N., & Sasaki, S. (2008). Illumination conditions at the lunar polar regions by KAGUYA (SELENE) laser altimeter. *Geophysical Research Letters*, 35, L24203. DOI: 10.1029/2008GL035692.

Park, R. S., Folkner, W. M., Williams, J. G., & Boggs, D. H. (2021). The JPL Planetary and Lunar Ephemerides DE440 and DE441. *The Astronomical Journal*, 161, 105 (15 pp). DOI: 10.3847/1538-3881/abd414.

Speyerer, E. J., & Robinson, M. S. (2013). Persistently illuminated regions at the lunar poles: Ideal sites for future exploration. *Icarus*, 222(1), 122–136. DOI: 10.1016/j.icarus.2012.10.010.
