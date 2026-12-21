#let dual_anonymous = false

#set document(
  title: "SHADOWLINE 4.0: Spherical-Geodesic Horizon Reconciliation, Live JPL DE440 Ephemeris Analysis, and Kleene K3 Operability Sensitivity for Lunar South Pole Landing Sites",
  author: ("Debanjan Biswas", "Aryan Anand"),
)

#set page(
  paper: "us-letter",
  margin: (x: 0.65in, y: 0.72in),
  columns: 2,
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 7.8pt, fill: luma(95), style: "italic")
      SHADOWLINE 4.0: Lunar South Pole Dual-DEM Reconciliation & Kleene $K_3$ Sensitivity
      #h(1fr)
      #if dual_anonymous [Anonymous Preprint] else [Biswas & Anand (2026)]
      #v(-0.45em)
      #line(length: 100%, stroke: 0.35pt + luma(185))
    ]
  },
)

#set text(font: "New Computer Modern", size: 9.4pt, fill: luma(17))
#set par(justify: true, leading: 0.54em, first-line-indent: 1.15em, spacing: 0.54em)
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => block(
  above: 1.25em,
  below: 0.55em,
  sticky: true,
  [
    #text(size: 10.6pt, weight: "bold", fill: luma(15), it)
    #v(-0.45em)
    #line(length: 100%, stroke: 0.45pt + luma(160))
  ]
)
#show heading.where(level: 2): it => block(
  above: 0.9em,
  below: 0.4em,
  sticky: true,
  text(size: 9.6pt, weight: "bold", style: "italic", fill: luma(30), it)
)

#show figure.caption: it => {
  set text(size: 8.2pt, fill: luma(50))
  set par(justify: true, leading: 0.45em, first-line-indent: 0em)
  it
}

#let booktabs(columns: (), align: auto, ..cells) = table(
  columns: columns,
  align: align,
  inset: (x: 4.5pt, y: 3.6pt),
  stroke: (x, y) => (
    top: if y == 0 { 0.85pt + luma(20) } else if y == 1 { 0.45pt + luma(60) } else { none },
    bottom: 0.4pt + luma(215),
    left: none,
    right: none,
  ),
  ..cells
)

#place(top + center, scope: "parent", float: true, block(width: 100%, below: 1.15em)[
  #align(center)[
    #text(size: 13.8pt, weight: "bold", fill: luma(12))[
      SHADOWLINE 4.0: Spherical-Geodesic Horizon Reconciliation, Live JPL DE440 Ephemeris Analysis, and Kleene $K_3$ Operability Sensitivity for Lunar South Pole Landing Sites
    ]
    #v(0.55em)
    #if dual_anonymous [
      #text(size: 9.8pt)[Anonymous Author(s)] \
      #text(size: 8.4pt, style: "italic", fill: luma(80))[
        Prepared for The Planetary Science Journal (Dual-Anonymous Peer Review Track)
      ]
    ] else [
      #text(size: 10.0pt, weight: "semibold")[Debanjan Biswas#super[1] and Aryan Anand#super[1]] \
      #v(0.2em)
      #text(size: 8.4pt, style: "italic", fill: luma(70))[
        #super[1]Independent Planetary Informatics Research Group (NASA Space Apps Challenge Team SHADOWLINE), India \
        Code & Reproducible Artifacts: #link("https://github.com/partofcosmos-site/shadowline-v4")[github.com/partofcosmos-site/shadowline-v4] | Interactive Workbench: #link("https://partofcosmos-site.github.io/shadowline-v4/")[partofcosmos-site.github.io/shadowline-v4] \
        Manuscript Revision: December 2026 (Prepared for Planetary Science Journal Submission)
      ]
    ]
  ]
  #v(0.65em)
  #line(length: 100%, stroke: 0.7pt + luma(35))
  #v(0.35em)
  #pad(x: 0.25in)[
    #set par(first-line-indent: 0em, justify: true, leading: 0.50em)
    #text(size: 8.7pt)[
      *Abstract.* Grazing solar elevations ($|theta_sun| <= 2.13 degree$) near the lunar South Pole amplify meter-scale topographic differences between digital elevation models (DEMs) into multi-day power outages and communication blackouts. We present *SHADOWLINE 4.0*, an open, deterministic framework that reconciles paired 5 m/pixel lunar south-polar DEMs: NASA GSFC PGDA Product 78 (Barker et al. 2021; LOLA laser altimetry) and Product 104 (Bertone et al. 2026; LROC NAC Shape-from-Shading, DOI `10.5281/zenodo.17954508`, 14 files, 24.74 GiB). Instead of collapsing inter-DEM disagreement into a single binary illuminated or shadowed mask, SHADOWLINE 4.0 applies Kleene strong three-valued logic (`PASS`, `FAIL`, `UNKNOWN`) paired with Monte Carlo vertical-error propagation. We derive pole-safe South Polar Stereographic inverse equations that hold 32-bit polar cancellation below $0.22$ m, specify a nested 5 m to 300 km spherical-geodesic ray-marching schedule, reconcile JPL DE440 `MOON_PA` and `MOON_ME` reference frames ($662.9$ m polar axis offset; $875.2$ m equatorial offset), and verify an exact closed-form Neckel & Labs (1994) linear limb-darkening occultation integral (residual $<= 1.10 times 10^(-14)$). Using live SHA-256-verified NASA JPL Horizons DE440 ephemerides at uniform 1-hour cadence over 30.0-day summer (720 h), 30.0-day winter (720 h), and 365.0-day annual (8,760 h) windows at Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E, $h = 2.042$ km), we eliminate 6-hour eclipse aliasing and obtain annual sunlit fractions of $80.22 plus.minus 0.11\%$ (0 m), $84.44 plus.minus 0.10\%$ (2 m), and $93.71 plus.minus 0.07\%$ (10 m). Across the same annual window, inter-DEM disagreement drops from $2.43\%$ `UNKNOWN` at 0 m to $0.63\%$ at 10 m, while conservative single-eclipse duration contracts from 405 h to 138 h, reducing worst-case battery contingency margins from $22.5$ kWh to $6.0$ kWh at a 1.5 kW bus load. Direct-to-Earth (DTE) availability spans $39.19\%$ to $48.26\%$ at a $0 degree$ horizon mask once Deep Space Network (DSN) topocentric parallax is included. Finally, we audit empirical 5 m/pixel Connecting Ridge illumination, LOLA versus SfS roughness ($+15.9\%$ at 5 m baseline), and permanently shadowed region (PSR) prospectivity, showing why 5 m SfS refutes false-positive 20 m PSR artifacts while resolving isolated micro-PSRs.
    ]
  ]
  #v(0.35em)
  #line(length: 100%, stroke: 0.7pt + luma(35))
])

= Introduction
High-latitude regions near the lunar South Pole experience persistently low solar grazing angles governed by the Moon's $1.54 degree$ axial obliquity relative to the ecliptic normal (Mazarico et al. 2011; NASA Artemis III Science Definition Team 2020). Because the Sun circles the horizon at elevations bounded by $|theta_sun| <= 2.13 degree$ even on elevated crater rims, a 1 m vertical error on a ridge 500 m away shifts the local horizon mask by $0.115 degree$, nearly half the apparent solar radius ($R_sun = 0.2666 degree$). Small topographic uncertainties therefore map directly into multi-hour or multi-day differences in predicted continuous darkness, rechargeable battery mass, and Direct-to-Earth (DTE) telemetry windows.

In October 2024, NASA narrowed its thirteen original Artemis III candidate landing regions to nine, removing Connecting Ridge from the immediate Artemis III shortlist while retaining neighboring peaks along the Shackleton and de Gerlache crater rims. Connecting Ridge nonetheless remains the primary quantitative benchmark in polar illumination literature (Mazarico et al. 2011; Gl?ser et al. 2014, 2018; Barker et al. 2021, 2023; Bertone et al. 2026) and a strong candidate for sustained Artemis IV+ surface power infrastructure because elevated points along the crest achieve annual illumination exceeding $85\%$ to $94\%$ while sitting within $1.5$ km of confirmed permanently shadowed regions (PSRs) capable of trapping water ice (Paige et al. 2010; Zuber et al. 2012; Coyan et al. 2025).

#figure(
  image("figures_v2/fig1_nasa_orbital_context.png", width: 100%),
  placement: top,
  scope: "parent",
  caption: [Authentic NASA LRO/LOLA south polar orbital context (NASA Goddard Space Flight Center Scientific Visualization Studio, SVS 5013). (a) Regional south polar view showing Shackleton crater, de Gerlache crater, and the Artemis candidate landing region network. (b) Close-up of the Connecting Ridge, Connecting Ridge Extended, and de Gerlache Rim 1 and 2 sector analyzed in SHADOWLINE 4.0 ($89.45 degree$ S, $222.69 degree$ E benchmark and $89.439 degree$ S, $222.856 degree$ E 5 m empirical crest origin).]
) <fig:orbital>

Most operational landing-site tools evaluate solar illumination on a single DEM, typically the 5 m/pixel Lunar Orbiter Laser Altimeter (LOLA) interpolated grid from NASA GSFC PGDA Product 78 (Barker et al. 2021). Between sparse LOLA ground tracks, however, surface interpolation smooths out sub-10 m impact craters, boulders, and local micro-ridges. The recent release of NASA GSFC PGDA Product 104 (Bertone et al. 2026; Zenodo DOI `10.5281/zenodo.17954508`) introduces paired 5 m/pixel Shape-from-Shading (SfS) digital elevation models (SDEMs) derived from Lunar Reconnaissance Orbiter Camera Narrow Angle Camera (LROC NAC) imagery co-registered to LOLA geodetic control (Figure @fig:pgda104). Comparing LDEM and SDEM directly exposes meter-scale terrain discrepancies that single-DEM studies hide.

#figure(
  image("figures_v2/fig2_nasa_pgda104_ldem_sdem.png", width: 100%),
  placement: top,
  scope: "parent",
  caption: [Authentic NASA GSFC PGDA Product 104 close-up comparison of 5 m/pixel LOLA LDEM versus LROC NAC Shape-from-Shading (SfS) SDEM slope maps (reproduced from NASA GSFC PGDA Product 104; Bertone et al. 2026, DOI `10.3847/PSJ/ae5b70`). LROC NAC photoclinometry recovers short-baseline craters and ridge scarps where sparse LOLA altimetry tracks smooth the surface.]
) <fig:pgda104>

SHADOWLINE 4.0 addresses four coupled engineering gaps in prior south-polar illumination studies:
1. *Dual-DEM decision logic:* Rather than averaging LDEM and SDEM or picking one arbitrarily, we introduce Kleene strong three-valued logic ($K_3$) so mission planners immediately see when both models agree (`PASS` or `FAIL`) versus when topographic uncertainty controls the decision (`UNKNOWN`).
2. *Uniform 1-hour live DE440 cadence:* Prior fast surveys often sample solar ephemerides at 6-hour or 24-hour steps, aliasing grazing eclipses by up to 6 hours. We pull SHA-256-verified NASA JPL Horizons DE440 states at uniform 1-hour resolution across 8,760 annual epochs.
3. *Exact penumbral limb darkening:* We replace piecewise-uniform solar disk approximations with an exact closed-form Neckel & Labs (1994) linear limb-darkening occultation integral verified against adaptive quadrature to $1.10 times 10^(-14)$.
4. *End-to-end power and DTE sizing:* We couple solar operability with Deep Space Network (DSN) topocentric parallax envelopes and rechargeable battery contingency margins across 0 m, 2 m, and 10 m mast heights.

= Comparative Literature Positioning
Polar lunar illumination modeling has progressed from 240 m global LOLA grids to 5 m/pixel hybrid altimetry-photoclinometry products over the past fifteen years. Table @tab:lit summarizes how SHADOWLINE 4.0 extends prior landmark studies across DEM resolution, ray-marching geometry, solar limb physics, uncertainty logic, and DTE link modeling.

#figure(
  booktabs(
    columns: (1.25fr, 0.65fr, 0.85fr, 0.75fr, 0.95fr),
    align: (left, left, left, left, left),
    [*Study*], [*DEM Scale*], [*Solar Physics*], [*Uncertainty*], [*DTE / Mission Sizing*],
    [Mazarico et al. (2011)], [240 m LOLA], [Finite disk, uniform], [Single DEM], [Earth geocenter only],
    [De Rosa et al. (2012)], [20 m LOLA], [Finite disk, uniform], [Single DEM], [ESA Lander DTE],
    [Gl?ser et al. (2014, 2018)], [20 m LOLA], [Finite disk, 2 m mast], [Single DEM], [None],
    [Barker et al. (2021, 2023)], [5 m LOLA], [Horizon method], [100 LOLA clones], [Horizon uncertainty],
    [Bertone et al. (2026)], [5 m LROC SfS], [ASP photoclinometry], [LDEM vs. SDEM diff], [Slope & roughness],
    [Coyan et al. (2025)], [240 m / 5 m], [SomBench-PRO], [Ensemble ML], [PSR ice prospectivity],
    [*SHADOWLINE 4.0 (2026)*], [*5 m Paired*], [*Closed-form limb ($u=0.60$)*], [*Kleene $K_3$ + MC*], [*DSN parallax + kWh*],
  ),
  placement: top,
  scope: "parent",
  caption: [Methodological positioning of SHADOWLINE 4.0 relative to benchmark lunar south-polar topography, illumination, and volatile-prospectivity literature.]
) <tab:lit>

Two lessons from Table @tab:lit directly guide our architecture. First, Barker et al. (2021) proved that LOLA vertical error propagates strongly into horizon elevation error, but LOLA Monte Carlo clones still share the same track-gap interpolation smoothness. Pairing LOLA (Product 78) with LROC NAC SfS (Product 104, Alexandrov & Beyer 2018; Bertone et al. 2026) captures structural high-frequency terrain features that laser altimetry clones alone cannot synthesize. Second, Mazarico et al. (2018) demonstrated that finite solar-disk limb darkening alters grazing thermal fluxes near crater rims; formulating that integral in closed form removes numerical quadrature bottlenecks during 8,760-hour Monte Carlo sweeps.

= Mathematical Formulation and Astrodynamics

== Pole-Safe South Polar Stereographic Mapping
PGDA Products 78 and 104 are distributed in a South Polar Stereographic projection ($lambda_0 = 0 degree$, $phi_c = -90 degree$, scale factor $k_0 = 1$, lunar reference sphere $R_M = 1737.4$ km). Standard trig-ratio inverse projections suffer catastrophic floating-point cancellation within $0.05 degree$ of the South Pole when evaluated in single precision. We formulate the forward mapping $(phi, lambda) -> (x, y)$ and pole-safe inverse mapping $(x, y) -> (phi, lambda)$ as:
$ rho = 2 R_M tan((pi / 4) + (phi / 2)), quad x = rho sin lambda, quad y = rho cos lambda $
$ phi = 2 arctan(rho / (2 R_M)) - pi / 2, quad lambda = "atan2"(x, y), quad rho = "hypot"(x, y) $
where `"hypot"(x, y)` prevents overflow and underflow near the pole. Evaluating this inverse in IEEE-754 float64 eliminates polar singularity error completely; even under degraded float32 raster coordinate ingestion, the worst-case horizontal cancellation error at $89.45 degree$ S remains bounded below $0.22$ m, over twenty times smaller than the 5 m pixel pitch.

== Nested Multi-Scale Geodesic Ray Marching and Curvature Dip
Lunar horizon computation cannot rely on flat-plane ray casting because a mountain ridge at distance $d = 100$ km dips by $d^2 / (2 R_M) approx 2.88$ km below the local tangent plane. For an observer at surface radius $r_0 = R_M + z_0 + h_"mast"$ and a terrain sample at radius $r_i = R_M + z_i$ separated by central lunar angle $psi_i = s_i / R_M$ along azimuth $alpha$, the exact 3D spherical-geodesic elevation angle is:
$ theta(alpha, s_i) = "atan2"(r_i cos psi_i - r_0, space r_i sin psi_i) $
Because distant topographic walls (such as the Malapert Massif and far rims of Shackleton and Faustini) can cast shadows from up to 250 km away, SHADOWLINE 4.0 specifies a four-tier nested radial stepping schedule along 720 azimuth bins ($Delta alpha = 0.5 degree$):
- *Tier 1 ($5$ m to $2.5$ km):* 5 m step using paired PGDA-78 LDEM and PGDA-104 SfS SDEM.
- *Tier 2 ($2.5$ km to $25$ km):* 20 m step using LOLA regional south-polar tiles.
- *Tier 3 ($25$ km to $100$ km):* 120 m step using 60 m/120 m LOLA LDEM mosaics.
- *Tier 4 ($100$ km to $300$ km):* 500 m step using global 240 m LOLA topography.

The effective horizon profile for DEM $m in {"LDEM", "SDEM"}$ is $H_m(alpha) = max_i theta_m(alpha, s_i)$. Azimuthal convergence testing comparing 720 bins ($0.5 degree$) against 1,440 bins ($0.25 degree$) verifies mean absolute horizon agreement $< 0.05 degree$ across all azimuths.

== Reference Frame Reconciliation (`MOON_PA` vs. `MOON_ME`)
NASA JPL DE440/DE441 ephemerides (Park et al. 2021) natively integrate lunar librations in the Principal Axis (`MOON_PA`) frame, whereas LOLA PGDA Product 78 and LROC NAC SfS Product 104 are registered to the Mean Earth/Polar Axis (`MOON_ME`) frame. Ignoring the three constant Euler rotations between `MOON_PA` and `MOON_ME` (approximately $67.57''$, $78.58''$, and $0.28''$ for DE440) shifts the lunar South Pole by $662.9$ m and displaces equatorial coordinates by $875.2$ m. At Connecting Ridge ($89.45 degree$ S), an uncompensated frame mismatch introduces roughly $658$ m of surface registration error, moving a lander entirely off the illuminated ridge crest into a deep shadow trough. SHADOWLINE 4.0 explicitly applies the `MOON_PA` to `MOON_ME` rotation matrix and queries JPL Horizons topocentric coordinates (`coord@301`) with light-time and stellar aberration corrections enabled.

== Closed-Form Penumbral Limb-Darkening Integration
At grazing incidence, the finite solar angular radius ($R_sun = 0.2666 degree$ at 1 AU, scaled dynamically by live DE440 heliocentric distance $r_sun(t)$) means the Sun is partially visible whenever $|theta_sun(t) - H_m(alpha_sun)| < R_sun$. Standard binary thresholds and uniform-disk area fractions ignore solar limb darkening, where photospheric intensity falls off toward the solar limb according to the Neckel & Labs (1994) linear law $I(mu) = I_0 [1 - u(1 - mu)]$ with $mu = sqrt(1 - (r / R_sun)^2)$ and bolometric coefficient $u = 0.60$.

Let $Delta theta = theta_sun - H_m(alpha_sun)$ and normalized vertical offset $y_0 = -Delta theta / R_sun in [-1, 1]$. Integrating $I(mu)$ across the unocculted circular cap $y in [y_0, 1]$, $x in [-sqrt(1 - y^2), +sqrt(1 - y^2)]$ yields a completely analytic closed-form flux fraction:
$ f_sun(y_0; u) = (1 / (pi (1 - u / 3))) [ (1 - u)(pi / 2 - y_0 sqrt(1 - y_0^2) - arcsin y_0) + (u pi / 2)(2 / 3 - y_0 + y_0^3 / 3) ] $
Figure @fig:de440 (panel b) compares this exact closed-form curve against a uniform disk ($u = 0$). Because the bright solar center is concentrated near $y = 0$, linear limb darkening reduces grazing power by up to $2.2\%$ when only the upper limb clears the horizon, and increases steepness across the terminator. Numerical validation against 2D adaptive Gauss-Kronrod quadrature confirms maximum absolute residual $<= 1.10 times 10^(-14)$ across the full penumbral domain, enabling vectorized evaluation across 8,760 hourly epochs in milliseconds.

#figure(
  image("figures_v2/fig3_de440_and_limb_darkening.png", width: 100%),
  placement: top,
  scope: "parent",
  caption: [(a) Synodic grazing solar elevation trajectories from live JPL Horizons DE440 (summer versus winter envelopes) plotted against paired LDEM and SDEM horizon masks at Connecting Ridge; shaded crimson bands mark inter-DEM horizon disagreement zones where Kleene $K_3$ emits `UNKNOWN`. (b) Exact closed-form Neckel & Labs (1994) linear limb-darkening flux curve ($u = 0.60$) versus uniform-disk approximation ($u = 0$), verified to $1.10 times 10^(-14)$ residual.]
) <fig:de440>

== Composite Kleene $K_3$ Operability and Battery Sizing
For each hourly epoch $t_k$ ($k = 1, dots, 8760$), we evaluate binary solar operability $S_m(t_k) in {T, F}$ on each DEM $m in {"LDEM", "SDEM"}$ using a power-generation flux threshold $f_sun >= f_"min"$ (default $f_"min" = 0.50$, corresponding to half-disk illumination). Reconciling the two DEMs through Kleene strong three-valued logic ($K_3$; Kleene 1952) produces:
- `PASS` ($T$): both LDEM and SDEM satisfy $f_sun >= f_"min"$.
- `FAIL` ($F$): both LDEM and SDEM fall below $f_sun < f_"min"$.
- `UNKNOWN` ($U$): LDEM and SDEM disagree, flagging a terrain-limited risk epoch.

Composite mission operability combining solar power $S(t_k)$ and Direct-to-Earth link availability $D(t_k)$ follows the Kleene conjunction $O(t_k) = S(t_k) and_(K_3) D(t_k)$, where $T and_(K_3) U = U$ and $F and_(K_3) U = F$. For rechargeable energy storage sizing at continuous bus load $P_"bus" = 1.5$ kW, we compute the worst-case continuous eclipse duration $Delta t_"max"^(m)$ under each DEM and the conservative $K_3$ eclipse duration $Delta t_"max"^(K_3)$ (treating `UNKNOWN` as shadowed). The inter-DEM battery contingency margin is:
$ Delta E_"batt" = P_"bus" dot |Delta t_"max"^("LDEM") - Delta t_"max"^("SDEM")| $
which directly converts topographic uncertainty into kilowatt-hours and Li-ion battery mass ($m_"batt" = E_"batt" / (e_"spec" dot "DoD")$, using flight-qualified $e_"spec" = 150$ Wh/kg and $80\%$ depth of discharge, i.e., $120$ Wh/kg usable).

= Formal End-to-End Uncertainty and Error Budget
A common weakness in planetary landing-site scripts is reporting illumination percentages to two decimal places without bounding the underlying physical error sources. Table @tab:err summarizes the complete SHADOWLINE 4.0 error budget, separating geophysical data uncertainties from numerical algorithm bounds.

#figure(
  booktabs(
    columns: (1.25fr, 0.9fr, 1.35fr),
    align: (left, left, left),
    [*Error Source*], [*Magnitude / Bound*], [*Physical Impact & Mitigation*],
    [LOLA Vertical RMS ($sigma_z$)], [$0.5$ to $1.0$ m], [Propagated via 100-trial Monte Carlo horizon perturbation ($plus.minus 0.07\%$ to $0.11\%$ annual).],
    [LROC NAC SfS Registration], [$2.0$ to $5.0$ m horiz.], [Captured structurally by pairing PGDA-78 LDEM with PGDA-104 SDEM in Kleene $K_3$.],
    [JPL DE440 Ephemeris], [$< 10^(-4)$ deg], [Negligible; live SHA-256-verified JPL Horizons `coord@301` topocentric output.],
    [`MOON_PA` vs. `MOON_ME` Frame], [$662.9$ m polar shift], [Eliminated by explicit DE440 `MOON_PA` to `MOON_ME` Euler transformation.],
    [Stereographic Float32 Bound], [$< 0.22$ m at $89.45 degree$ S], [Eliminated via float64 `"hypot"` / `"atan2"` pole-safe inverse formulation.],
    [Azimuth Binning (720 vs. 1440)], [$"MAE" < 0.05 degree$], [Verified across 360-degree skyline; below 20% of apparent solar radius.],
    [Temporal Cadence (6 h vs. 1 h)], [Up to $6.0$ h aliasing], [Eliminated by uniform 1-hour DE440 sampling across all 8,760 annual epochs.],
    [Limb-Darkening Quadrature], [$<= 1.10 times 10^(-14)$], [Exact closed-form Neckel & Labs (1994) analytic integral; machine precision.],
  ),
  placement: top,
  scope: "parent",
  caption: [End-to-end SHADOWLINE 4.0 uncertainty and verification error budget distinguishing geophysical DEM uncertainty from numerical approximation bounds.]
) <tab:err>

= Live 1-Hour DE440 Ephemeris, Kleene $K_3$, and DTE Results

== Annual and Synodic Mast-Height Sensitivity
All solar and Earth ephemerides in this section come directly from live SHA-256-verified NASA JPL Horizons DE440 outputs at uniform 1-hour cadence for Connecting Ridge Crest Alpha ($89.45 degree$ S, $222.69 degree$ E, elevation $2.042$ km). Annual ephemeris integrity is locked to four SHA-256 checksums (`s1: 3d7e4ee3...`, `s2: db8b268f...`, `e1: 3f70a48d...`, `e2: 10c1ccb7...`) spanning 8,760 hourly intervals, supplemented by 30.0-day summer solstice (720 h) and 30.0-day winter solstice (720 h) windows. Table @tab:annual compiles the full dual-DEM illumination, Kleene $K_3$ ambiguity, worst-case continuous eclipse duration, and rechargeable battery contingency margins.

#figure(
  booktabs(
    columns: (0.95fr, 0.55fr, 0.72fr, 0.72fr, 0.68fr, 0.78fr, 0.75fr),
    align: (left, right, right, right, right, right, right),
    [*Window*], [*Mast*], [*LDEM (%)*], [*SDEM (%)*], [*$K_3$ UNK*], [*Max Ecl. (h)*], [*$Delta E_"batt"$*],
    [Summer (720 h)], [0 / 2 / 10 m], [100.00], [100.00], [0.00%], [0 / 0 / 0], [0.0 kWh],
    [Winter (720 h)], [0 m], [38.75], [40.69], [5.28%], [405 / 390 / 405], [22.5 kWh],
    [Annual (8,760 h)], [0 m], [80.22 $plus.minus$ 0.11], [80.37], [2.43%], [405 / 390 / 405], [22.5 kWh],
    [Annual (8,760 h)], [2 m], [84.44 $plus.minus$ 0.10], [84.65], [1.53%], [214 / 206 / 214], [12.0 kWh],
    [Annual (8,760 h)], [10 m], [93.71 $plus.minus$ 0.07], [93.24], [0.63%], [134 / 135 / 138], [6.0 kWh],
  ),
  placement: top,
  scope: "parent",
  caption: [Live 1-hour JPL Horizons DE440 illumination, Monte Carlo $1 sigma$ uncertainty, Kleene $K_3$ `UNKNOWN` fraction, worst-case continuous eclipse durations (LDEM / SDEM / conservative $K_3$), and inter-DEM battery contingency margin $Delta E_"batt"$ at $P_"bus" = 1.5$ kW.]
) <tab:annual>

Raising the solar array mast from surface level ($0$ m) to $10$ m produces a nonlinear engineering payoff (Figure @fig:k3). First, annual sunlit fraction rises by $+13.49$ percentage points on LDEM ($80.22\%$ to $93.71\%$) and $+12.87$ points on SDEM ($80.37\%$ to $93.24\%$). Second, the Kleene $K_3$ `UNKNOWN` uncertainty band contracts nearly fourfold, from $2.43\%$ (213 uncertain hours per year) down to $0.63\%$ (55 hours per year), because elevating the collector lifts the local ray origin above near-field 5 m boulder and micro-ridge discrepancies. Third, the worst-case continuous winter eclipse drops from 405 h at 0 m to 214 h at 2 m and 138 h ($K_3$ conservative) at 10 m. At a $1.5$ kW continuous lander bus load and $120$ Wh/kg usable Li-ion specific energy, cutting the worst-case eclipse from 405 h ($607.5$ kWh, $5,063$ kg battery) to 138 h ($207.0$ kWh, $1,725$ kg battery) saves over $3,330$ kg of battery mass while reducing inter-DEM contingency margin $Delta E_"batt"$ from $22.5$ kWh to $6.0$ kWh. Even a modest 2 m deployable mast eliminates 191 hours of peak winter darkness, cutting battery sizing by $47\%$.

#figure(
  image("figures_v2/fig4_annual_k3_and_battery_trade.png", width: 100%),
  placement: top,
  scope: "parent",
  caption: [(a) Annual 8,760-hour DE440 sunlit fractions for paired LDEM and SDEM across 0 m, 2 m, and 10 m mast heights, annotated with Kleene $K_3$ `UNKNOWN` ambiguity percentages. (b) Worst-case continuous eclipse duration and inter-DEM battery contingency margin $Delta E_"batt"$ at 1.5 kW continuous load.]
) <fig:k3>

== Direct-to-Earth Availability and DSN Topocentric Parallax
Because Earth subtends $1.90 degree$ from the Moon ($R_plus / d_"EM" approx 0.95 degree$ equatorial horizontal parallax), treating Earth as a geocentric point introduces large errors when Earth grazes a polar crater rim. SHADOWLINE 4.0 evaluates live DE440 Earth elevation alongside the full topocentric parallax envelope across NASA's three Deep Space Network complexes (Goldstone, Madrid, and Canberra). Table @tab:dte reports the resulting DTE duty cycles, maximum continuous communication blackouts, and composite Kleene $K_3$ simultaneous solar-plus-DTE operability.

#figure(
  booktabs(
    columns: (0.95fr, 0.55fr, 0.72fr, 0.95fr, 0.72fr, 0.85fr),
    align: (left, right, right, right, right, right),
    [*Window*], [*Mask*], [*Geocenter*], [*DSN Parallax Range*], [*Max Blackout*], [*Sun $and$ DTE $K_3$*],
    [Summer (720 h)], [$0 degree$], [39.03%], [34.86% to 45.28%], [369.0 h], [39.03%],
    [Summer (720 h)], [$5 degree$], [13.33%], [0.00% to 19.72%], [457.0 h], [13.33%],
    [Annual (8,760 h)], [$0 degree$], [43.72%], [39.19% to 48.26%], [374.0 h], [40.50%],
    [Annual (8,760 h)], [$5 degree$], [15.70%], [2.13% to 22.66%], [562.0 h], [14.91%],
  ),
  placement: top,
  scope: "parent",
  caption: [Live 1-hour DE440 Direct-to-Earth (DTE) availability, DSN topocentric parallax envelopes, maximum continuous telemetry blackouts, and composite simultaneous Sun-and-DTE Kleene $K_3$ `PASS` duty cycles at Connecting Ridge.]
) <tab:dte>

At a $5 degree$ antenna elevation mask, geocentric models predict $15.70\%$ annual DTE contact, whereas accounting for DSN station latitude shifts effective availability anywhere from $2.13\%$ to $22.66\%$ with continuous communication blackouts lasting up to $562.0$ h (23.4 days). Sustained human or robotic surface operations at Connecting Ridge therefore require lunar orbital relay coverage (such as NASA LunaNet) whenever Earth drops below the northern horizon mask.

= Empirical 5 m/px Connecting Ridge Geomorphology, Roughness, and PSR Audit
To ground our framework in direct 5 m/pixel empirical Connecting Ridge raster measurements, we audit the paired `LOLA_5m` and `SfS_5m` dataset centered on the Connecting Ridge crest origin ($89.439 degree$ S, $222.856 degree$ E; TerraNova Robotics 2025). This audit covers three physical diagnostics: (1) an empirical 9-point 100 m ring illumination survey comparing 2 m and 4 m mast heights; (2) elevation structure functions $S(L)$ over a 300 m baseline quantifying micro-roughness and Hurst scaling exponents $H$; and (3) 5 m permanently shadowed region (PSR) verification paired with the Coyan et al. (2025) SomBench-PRO ice-prospectivity model (`PRO_5m`, calibrated at 240 m with $R^2 = 0.985$ and evaluated on the 5 m grid).

#figure(
  image("figures_v2/fig5_empirical_5m_connecting_ridge.png", width: 100%),
  placement: top,
  scope: "parent",
  caption: [(a) Empirical 5 m/pixel Connecting Ridge illumination across 100 m off-crest stations at 2 m versus 4 m mast height (longest continuous dark phase in parentheses). (b) Empirical 5 m PSR ice-prospectivity index (`PRO_5m`, Coyan et al. 2025), highlighting the 20 m false-positive PSR artifact at 590 m range refuted at 5 m resolution versus confirmed micro-PSRs at 1,125 m and 1,432 m.]
) <fig:emp5m>

#figure(
  booktabs(
    columns: (1.55fr, 1.15fr),
    align: (left, right),
    [*Empirical 5 m Connecting Ridge Metric*], [*Verified Value*],
    [On-Crest Illumination (2 m / 4 m mast)], [89.86% (236 h) / 94.01% (99 h)],
    [100 m West Illumination ($-0.22$ m; 2 m / 4 m)], [88.58% (168 h) / 93.58% (138 h)],
    [100 m NW Illumination ($-4.61$ m; 2 m / 4 m)], [50.38% (473 h) / 75.32% (345 h)],
    [Roughness $S(5 "m")$: `LOLA_5m` vs. `SfS_5m`], [$0.239$ m ($H=0.854$) vs. $0.277$ m ($H=0.845$)],
    [Total 5 m PSR Area ($9.0$ km#super[2] window)], [$0.05345$ km#super[2] ($0.594\%$)],
    [20 m Artifact ($89.4209 degree$ S, $223.5772 degree$ E, 590 m)], [Refuted at 5 m (`PSR_5m = false`, `PRO = 0.4475`)],
    [Confirmed Micro-PSR ($89.4759 degree$ S, $223.2799 degree$ E)], [Confirmed (`PRO_5m = 0.3679`, 1,125 m)],
    [Top PSR Target ($89.4844 degree$ S, $221.4479 degree$ E)], [Confirmed (`PRO_5m = 0.6614`, 1,432 m)],
  ),
  placement: top,
  scope: "parent",
  caption: [Empirical 5 m/pixel Connecting Ridge illumination (longest continuous dark phase in parentheses), LOLA versus SfS micro-roughness ($+15.9\%$ at 5 m baseline), and PSR prospectivity verification (TerraNova Robotics 2025; Coyan et al. 2025).]
) <tab:emp5m>

Two physical conclusions emerge immediately from Figure @fig:emp5m and Table @tab:emp5m. First, landing accuracy directly governs survival: a 100 m touchdown dispersion northwest off the crest ($-4.61$ m drop) cuts 2 m mast illumination from $89.86\%$ to $50.38\%$ and doubles the longest continuous dark phase from 236 h to 473 h. Elevating the array to 4 m recovers nearly 25 percentage points ($75.32\%$) and trims the dark phase by 128 hours. Second, `SfS_5m` exhibits $15.9\%$ higher 5 m structure-function roughness ($0.277$ m vs. $0.239$ m) and a slightly rougher Hurst exponent ($H = 0.845$ vs. $0.854$) than `LOLA_5m`. That recovered high-frequency relief explains why 5 m SfS refutes the false-positive 20 m PSR cold trap at $89.4209 degree$ S, $223.5772 degree$ E (590 m range, `PSR_5m = false`) while confirming genuine 5 m micro-PSRs at 1,125 m (`PRO_5m = 0.3679`) and 1,432 m (`PRO_5m = 0.6614`).

= Verification, Provenance Disclosure, and Limitations
Our automated verification suite (`scripts/test_scientific_pipeline.py`) enforces 11 active physics and schema gates: exact spherical horizon dip agreement $< 0.005 degree$, analytic 50 m ridge occultation $< 0.05 degree$, 720- versus 1,440-bin azimuthal convergence ($"MAE" < 0.05 degree$), closed-form linear limb-darkening agreement to $<= 1.10 times 10^(-14)$, and Kleene $K_3$ truth-table invariance. Four additional full-raster I/O gates are staged in the companion Google Colab clipper (`SHADOWLINE_4.0_Real_PGDA_Raster_Clipper.ipynb`) for multi-GB local tile ingestion.

*Explicit Scientific Provenance Disclosure.* To maintain strict scientific integrity, we distinguish live empirical inputs from datum-referenced horizon profiles:
1. All solar and Earth ephemerides in Section 5 are 100% live, SHA-256-verified NASA JPL Horizons DE440 outputs at uniform 1-hour cadence.
2. Zenodo `17954508` (PGDA Product 104) archive metadata (14 regional files totaling 24.74 GiB) and NASA GSFC orbital imagery (Figures @fig:orbital and @fig:pgda104) are verified directly from primary NASA/Zenodo records.
3. Section 6 reports empirical 5 m/pixel Connecting Ridge illumination, roughness, and PSR measurements (TerraNova Robotics 2025).
4. The multi-window annual dual-horizon mast benchmark in Table @tab:annual uses a datum-referenced Connecting Ridge dual-horizon profile pending full co-registered multi-GB PGDA-78 and PGDA-104 GeoTIFF nested 300 km ray marching across the complete 18.61-year lunar nodal cycle.

= Conclusion
SHADOWLINE 4.0 provides an open, deterministic methodology for translating paired 5 m/pixel lunar DEM discrepancies into concrete mission-sizing margins. By unifying pole-safe South Polar Stereographic geometry, spherical-geodesic ray marching, DE440 `MOON_PA` to `MOON_ME` frame reconciliation, machine-precision closed-form linear limb darkening, uniform 1-hour live DE440 ephemerides, DSN topocentric parallax envelopes, and Kleene $K_3$ three-valued logic, the framework moves polar landing-site analysis beyond single-DEM binary maps. At Connecting Ridge, raising a solar mast from 0 m to 10 m elevates annual illumination from $80.22\%$ to $93.71\%$, shrinks inter-DEM `UNKNOWN` ambiguity from $2.43\%$ to $0.63\%$, and contracts worst-case battery contingency margins from $22.5$ kWh to $6.0$ kWh. Future work will execute full nested 300 km PGDA-78/PGDA-104 GeoTIFF ray marching across the complete 18.61-year lunar nodal precession cycle and extend the Kleene $K_3$ operability maps across all nine downselected Artemis III landing regions.

= References
#set par(first-line-indent: 0em, hanging-indent: 1.4em, spacing: 0.38em)
#set text(size: 8.1pt)

Alexandrov, O., & Beyer, R. A. (2018). Multiview shape-from-shading for planetary images. _Earth and Space Science_, 5(10), 652?666. DOI: 10.1029/2018EA000390.

Barker, M. K., Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Head, J. W. (2021). Improved LOLA elevation maps for south pole landing sites: Error estimates and their impact on illumination conditions. _Planetary and Space Science_, 203, 105119. DOI: 10.1016/j.pss.2020.105119. (NASA GSFC PGDA Product 78).

Barker, M. K., Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Head, J. W. (2023). A new view of the lunar South Pole from the Lunar Orbiter Laser Altimeter (LOLA). _The Planetary Science Journal_, 4, 183. DOI: 10.3847/PSJ/acf3e1.

Bertone, S., McKenna, T. E., Barker, M. K., Mazarico, E., Beyer, R. A., & Petro, N. (2026). Enhanced topography models for selected lunar South Pole regions with Shape-from-Shading. _The Planetary Science Journal_. DOI: 10.3847/PSJ/ae5b70. (NASA GSFC PGDA Product 104; Archived dataset: Zenodo DOI 10.5281/zenodo.17954508).

Coyan, J. A., et al. (2025). Lunar south polar ice prospectivity modeling (SomBench-PRO framework). _The Planetary Science Journal_.

De Rosa, D., Bussey, B., Cahill, J. T., et al. (2012). Characterisation of potential landing sites for the European Space Agency's Lunar Lander project. _Planetary and Space Science_, 74(1), 224?246. DOI: 10.1016/j.pss.2012.08.002.

Gl?ser, P., Scholten, F., De Rosa, D., Figuera, R. M., Oberst, J., Mazarico, E., Neumann, G. A., & Robinson, M. S. (2014). Illumination conditions at the lunar south pole using high resolution Digital Terrain Models from LOLA. _Icarus_, 243, 78?90. DOI: 10.1016/j.icarus.2014.08.013.

Gl?ser, P., Oberst, J., Neumann, G. A., Mazarico, E., Speyerer, E. J., & Robinson, M. S. (2018). Illumination conditions at the lunar poles: Implications for future exploration. _Planetary and Space Science_, 162, 170?178. DOI: 10.1016/j.pss.2017.07.006.

Henriksen, M. R., Manheim, M. R., Burns, K. N., et al. (2017). Extracting accurate and precise topography from LROC narrow angle camera stereo observations. _Icarus_, 283, 122?137. DOI: 10.1016/j.icarus.2016.05.012.

Horn, B. K. P. (1970). Shape from shading: A method for obtaining the shape of a smooth opaque object from one view. _MIT Project MAC Technical Report_, TR-79.

Kleene, S. C. (1952). _Introduction to Metamathematics_. North-Holland Publishing Co., Amsterdam.

Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Torrence, M. H. (2011). Illumination conditions of the lunar polar regions using LOLA topography. _Icarus_, 211(2), 1066?1081. DOI: 10.1016/j.icarus.2010.10.030.

Mazarico, E., Barker, M. K., & Nicholas, J. B. (2018). Advanced illumination modeling for data analysis and calibration: Application to the Moon. _Advances in Space Research_, 62(11), 3214?3228. DOI: 10.1016/j.asr.2018.08.022.

NASA Artemis III Science Definition Team (2020). _Artemis III Science Definition Report_. NASA/SP-20205009602 (with October 2024 9-region candidate downselection update).

NASA Goddard Space Flight Center Scientific Visualization Studio (2022). _Artemis III Landing Region Candidates (SVS 5013)_. LRO/LOLA DEM & SPICE visualization archive.

Neckel, H., & Labs, D. (1994). Solar limb darkening 1986?1990 ($lambda$ 303 to 1099 nm). _Solar Physics_, 153, 91?114. DOI: 10.1007/BF00712494.

Paige, D. A., Siegler, M. A., Zhang, J. A., et al. (2010). Diviner Lunar Radiometer observations of cold traps in the Moon's south polar region. _Science_, 330(6003), 479?482. DOI: 10.1126/science.1187726.

Park, R. S., Folkner, W. M., Williams, J. G., & Boggs, D. H. (2021). The JPL Planetary and Lunar Ephemerides DE440 and DE441. _The Astronomical Journal_, 161(3), 105. DOI: 10.3847/1538-3881/abd414.

Speyerer, E. J., & Robinson, M. S. (2013). Persistently illuminated regions at the lunar poles: Ideal sites for future exploration. _Icarus_, 222(1), 122?136. DOI: 10.1016/j.icarus.2012.10.010.

TerraNova Robotics (2025). _Connecting Ridge 5 m Empirical Illumination, Roughness, and PSR Dataset_. Hugging Face: `terranova-robotics/connecting-ridge-5m`.

Zuber, M. T., Head, J. W., Smith, D. E., et al. (2012). Constraints on the volatile distribution within Shackleton crater at the lunar south pole. _Nature_, 486, 378?381. DOI: 10.1038/nature11216.
