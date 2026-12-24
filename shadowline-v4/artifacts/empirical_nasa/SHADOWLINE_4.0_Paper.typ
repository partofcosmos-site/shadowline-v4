#set document(
  title: "SHADOWLINE 4.0: Paired-DEM Spherical-Geodesic Horizon Modeling, Live DE440 Ephemeris Audits, and Kleene K3 Decision Sensitivity at the Lunar South Pole",
  author: ("Debanjan Biswas", "Aryan Anand"),
  description: "Paired 5 m/pixel LOLA and LROC NAC Shape-from-Shading spherical-geodesic horizon modeling, 8,760-hour live NASA JPL Horizons DE440 ephemeris audits, Strong Kleene K3 decision sensitivity, and empirical 5 m validation at Connecting Ridge, Lunar South Pole.",
  keywords: ("Lunar South Pole", "Digital Elevation Models", "LOLA", "LROC NAC Shape-from-Shading", "JPL Horizons DE440", "Kleene Three-Valued Logic", "Connecting Ridge"),
)

#set page(
  paper: "us-letter",
  margin: (top: 0.78in, bottom: 0.76in, left: 0.66in, right: 0.66in),
  columns: 2,
  header: context {
    if counter(page).get().first() > 1 {
      set text(font: "New Computer Modern", size: 8pt, fill: rgb("#222222"))
      if calc.odd(counter(page).get().first()) {
        grid(
          columns: (1fr, auto),
          align: (left, right),
          smallcaps[Paired-DEM Lunar South Pole Horizon Modeling],
          [#counter(page).display()],
        )
      } else {
        grid(
          columns: (auto, 1fr),
          align: (left, right),
          [#counter(page).display()],
          smallcaps[Biswas & Anand],
        )
      }
      v(2pt)
      line(length: 100%, stroke: 0.35pt + rgb("#444444"))
    }
  },
  footer: context {
    if counter(page).get().first() == 1 {
      align(center, text(font: "New Computer Modern", size: 8.5pt, [1]))
    }
  },
)

#set columns(gutter: 0.24in)
#set text(font: "New Computer Modern", size: 9.2pt, fill: rgb("#000000"), lang: "en")
#show math.equation: set text(font: "New Computer Modern Math")
#set par(justify: true, leading: 0.56em, spacing: 0.42em, first-line-indent: 1.25em)

// Headings: classic AAS / Planetary Science Journal numbering & style
#set heading(numbering: "1.1.")
#show heading.where(level: 1): it => {
  v(0.85em, weak: true)
  set text(size: 9.8pt, weight: "bold")
  set par(first-line-indent: 0em, justify: false)
  block(breakable: false)[
    #if it.numbering != none {
      counter(heading).display(it.numbering)
      h(0.45em)
    }
    #upper(it.body)
  ]
  v(0.35em, weak: true)
}
#show heading.where(level: 2): it => {
  v(0.65em, weak: true)
  set text(size: 9.2pt, weight: "bold", style: "italic")
  set par(first-line-indent: 0em, justify: false)
  block(breakable: false)[
    #if it.numbering != none {
      counter(heading).display(it.numbering)
      h(0.4em)
    }
    #it.body
  ]
  v(0.25em, weak: true)
}

// Equations
#set math.equation(numbering: "(1)")
#show ref: it => {
  let el = it.element
  if el != none and el.func() == math.equation {
    link(el.location(), [Equation~#numbering(el.numbering, ..counter(math.equation).at(el.location()))])
  } else {
    it
  }
}

// Figures & Tables: captions ABOVE tables, BELOW figures, 8.2pt font
#show figure.where(kind: table): set figure.caption(position: top)
#show table: set par(justify: false, first-line-indent: 0em)
#show table: set text(size: 8.3pt, hyphenate: false)
#show figure.caption: it => {
  set text(size: 8.1pt, fill: rgb("#111111"))
  set par(leading: 0.48em, justify: true, first-line-indent: 0em)
  [*#it.supplement #context it.counter.display(it.numbering).* #it.body]
}

// Full-width AAS/arXiv-style title & abstract header
#place(
  top + center,
  scope: "parent",
  float: true,
  clearance: 1.15em,
  block(width: 100%)[
    #set par(first-line-indent: 0em)
    #align(left, text(size: 7.8pt, style: "italic", fill: rgb("#444444"))[
      Preprint | NASA Space Apps Challenge 2026 | December 2026
    ])
    #v(0.45em)
    #align(center)[
      #text(size: 13.4pt, weight: "bold", hyphenate: false)[
        Paired-DEM Spherical-Geodesic Horizon Modeling, Live DE440 Ephemeris Audits, and Kleene $K_3$ Decision Sensitivity at the Lunar South Pole
      ]
      #v(0.65em)
      #text(size: 10pt)[Debanjan Biswas#super[1] and Aryan Anand#super[1]]
      #v(0.2em)
      #text(size: 8.3pt, style: "italic", fill: rgb("#222222"))[
        #super[1]Team Obsidian Cosmos, India (code and data: #link("https://github.com/partofcosmos-site/shadowline-v4")[#raw("github.com/partofcosmos-site/shadowline-v4")])
      ]
    ]
    #v(0.65em)
    #align(center)[
      #block(width: 90%)[
        #align(center, text(size: 8.6pt, weight: "bold")[ABSTRACT])
        #v(0.2em)
        #set text(size: 8.4pt)
        #set par(justify: true, leading: 0.50em, first-line-indent: 0em)
        Near the lunar South Pole, the Moon's $1.54 degree$ obliquity keeps solar elevation within $2.13 degree$ of the horizon, where elevation error $sigma_z$ at range $s$ shifts the horizon by $delta theta approx sigma_z / s$. We present SHADOWLINE 4.0, a deterministic pipeline pairing 5 m/pixel LOLA altimetry (Barker et al. 2021) with 5 m/pixel LROC NAC Shape-from-Shading topography (Bertone et al. 2026) under Strong Kleene three-valued logic ($K_3$: PASS, FAIL, UNKNOWN) and Monte Carlo perturbation. We derive pole-safe South Polar Stereographic inverse equations ($< 0.22$ m vs. $approx 600$ m float32 drift), apply the DE440 `MOON_PA` to `MOON_ME` rotation (662.9 m polar offset), march nested 5 m to 300 km geodesic rays, and verify an exact linear limb-darkened occultation integral to $1.10 times 10^(-14)$. Over 8,760 hourly JPL Horizons DE440 epochs at Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E), raising a mast from 0 to 10 m lifts $K_3$ guaranteed sunlight from 79.08% to 93.16%, cuts worst eclipse from 405 to 138 h, lowers inter-DEM reserve penalty from 22.5 to 6.0 kWh (1.5 kW), and reduces 300 W pack mass from 1,013 to 345 kg. Six-hour stepping biases reserves by $-25%$ to $+50%$, winter grazing drives a 7.36% $K_3$ UNKNOWN peak at 2 m, and Deep Space Network parallax creates 562 h Direct-to-Earth blackouts ($5 degree$ mask). Empirical 5 m data confirm a 100 m northwest illumination drop (89.86% to 50.38%), refute a 20 m PSR artifact at 590 m, and verify micro-PSRs at 1,125 and 1,432 m.
        #v(0.35em)
        #text(size: 8.1pt)[_Keywords:_ Lunar South Pole; Digital Elevation Models; LOLA; LROC NAC Shape-from-Shading; JPL Horizons DE440; Kleene Three-Valued Logic; Connecting Ridge]
      ]
    ]
    #v(0.5em)
    #line(length: 100%, stroke: 0.45pt + rgb("#222222"))
  ]
)

= Introduction

Solar-powered lunar landers and rovers, including NASA Commercial Lunar Payload Services (CLPS) vehicles and early Artemis surface elements, rely on photovoltaic arrays and lithium-ion batteries rather than radioisotope power (NASA Artemis III Science Definition Team 2020). Unlike the lunar equator, where day and night alternate in 14.77-day cycles with high overhead sunlight, the Moon's $1.54 degree$ axial obliquity keeps the Sun within $2.13 degree$ of the horizon near the South Pole throughout the year. Distant crater rims 200 to 350 km away and local ridges a few meters tall jointly govern whether a spacecraft maintains positive power or cools toward 40 K ($-233 degree$C) in prolonged darkness (Mazarico et al. 2011; Gläser et al. 2018).

Laser altimetry from Kaguya (SELENE) and NASA's Lunar Orbiter Laser Altimeter (LOLA) turned polar illumination assessment into a quantitative geometric calculation. Noda et al. (2008) and Mazarico et al. (2011) mapped polar sunlit fractions and permanently shadowed regions (PSRs) at 240 m/pixel, identifying elevated crests near Shackleton, de Gerlache, and Malapert craters. Subsequent work pushed grid resolution to 20 m and 40 m/pixel (De Rosa et al. 2012; Gläser et al. 2014, 2018) and compared modeled peaks directly against Lunar Reconnaissance Orbiter Camera (LROC) imagery (Speyerer & Robinson 2013). Barker et al. (2021) produced 5 m/pixel LOLA South Pole maps (NASA GSFC PGDA Product 78) with explicit error rasters, showing that even at 5 m/pixel roughly 90% of pixels lie between actual laser tracks and are filled by interpolation.

To recover meter-scale topography inside those LOLA interpolation gaps, planetary cartographers introduced multiview optical Shape-from-Shading (SfS) constrained by LOLA control networks (Alexandrov & Beyer 2018; Hemmi et al. 2025; Bertone et al. 2026). NASA GSFC PGDA Product 104 (Bertone et al. 2026; Zenodo #link("https://doi.org/10.5281/zenodo.17954508")[10.5281/zenodo.17954508]) provides 5 m/pixel LROC NAC SfS mosaics across Artemis candidate regions. While SfS restores fine local slopes, it remains tied to an a priori LOLA geodetic frame and can retain low-frequency photometric drift. Neither elevation product is exact.

In October 2024, NASA narrowed its Artemis III shortlist from 13 regions to 9, removing Connecting Ridge from the immediate Artemis III downselection. Connecting Ridge (linking Shackleton and de Gerlache craters near $89.45 degree$ S, $222.69 degree$ E, elevation 2.042 km) nonetheless remains the primary inter-comparison benchmark in polar illumination literature (De Rosa et al. 2012; Gläser et al. 2018; Barker et al. 2021) and a leading candidate for sustained Artemis IV+ surface power infrastructure.

Existing landing-site studies commonly leave three operational blind spots: evaluating a single DEM hides meter-scale conflicts between laser altimetry and optical SfS; relying on short summer snapshots or 6-hour time steps aliases eclipse transitions and distorts winter battery mass; and reporting sunlight without simultaneous Direct-to-Earth (DTE) radio visibility, Deep Space Network (DSN) topocentric parallax, and 100 m touchdown scatter understates communication blackouts. In this paper, we address all three in a single deterministic, open-source codebase (SHADOWLINE 4.0) by pairing LOLA (PGDA 78) and LROC NAC SfS (PGDA 104) under Strong Kleene three-valued logic ($K_3$), integrating 8,760 hourly live JPL Horizons DE440 epochs, and cross-checking our models against empirical 5 m Connecting Ridge ground truth (Coyan et al. 2025).

= Data Sources and Geodetic Frame Alignment

Horizon ray-marching requires every elevation raster and ephemeris vector to share an identical reference sphere, map projection, and body-fixed coordinate frame. @tab-data summarizes the primary NASA and empirical datasets integrated into our pipeline, and @fig-context locates the South Polar exploration zone and Connecting Ridge crest.

#figure(
  placement: top,
  scope: "parent",
  image("figures_v2/fig1_nasa_orbital_context.png", width: 96%),
    caption: [Orbital context of the lunar South Pole and Connecting Ridge. Public-domain NASA GSFC Scientific Visualization Studio (SVS 5013) LOLA elevation plates locating the South Polar exploration zone and the Connecting Ridge crest between Shackleton and de Gerlache craters.]
) <fig-context>

#figure(
  placement: top,
  scope: "parent",
  table(
      columns: (1.25fr, 1.05fr, 1.35fr, 1.65fr),
      stroke: none,
      inset: (x: 5pt, y: 4pt),
      align: (left, left, left, left),
      table.hline(stroke: 0.9pt + rgb("#000000")),
      table.header(
        [*Source / Product*], [*Resolution / Cadence*], [*Reference / Identifier*], [*Role in Study*]
      ),
      table.hline(stroke: 0.45pt + rgb("#000000")),
      [NASA PGDA Product 78], [5 m/pixel ($tilde.op$15 m eff.)], [Barker et al. (2021), PSS 203], [Baseline LOLA laser altimetry (LDEM) and interpolation audit],
      [NASA PGDA Product 104], [5 m/pixel (14 files, 24.74 GiB)], [Bertone et al. (2026), PSJ; Zenodo 17954508], [LROC NAC Shape-from-Shading relief (SDEM)],
      [JPL Horizons DE440/441], [1-hour uniform (8,760 h)], [Park et al. (2021), AJ 161:105], [Live SHA-256 Sun and Earth topocentric vectors],
      [NASA GSFC SVS 5013], [Orbital elevation plates], [#link("https://svs.gsfc.nasa.gov/5013")[`svs.gsfc.nasa.gov/5013`]], [Regional South Pole and Connecting Ridge context],
      [Empirical 5 m Benchmark], [5 m/pixel (9 km#super[2] survey)], [Coyan et al. (2025) / TerraNova], [Touchdown scatter, roughness, and micro-PSR verification],
      table.hline(stroke: 0.9pt + rgb("#000000")),
    ),
    caption: [Primary NASA, ephemeris, and empirical validation datasets used in SHADOWLINE 4.0.]
) <tab-data>

== Numerical Conditioning of South Polar Stereographic Mapping

NASA Planetary Data System (PDS) LOLA and LROC South Polar GeoTIFFs use a tangent South Polar Stereographic projection centered at latitude $phi_0 = -90 degree$, central meridian $lambda_0 = 0 degree$ E, scale factor $k_0 = 1$, zero false easting and northing, and the LOLA reference sphere radius $R_M = 1,737.4$ km (distinct from the mean lunar radius of 1,737.151 km). Pixel centers $(i, j)$ map to planar coordinates via $x_0 = x_"ul" + (j + 0.5) Delta x$ and $y_0 = y_"ul" - (i + 0.5) Delta y$, accounting for downward-increasing image rows.

Standard inverse formulas write $phi = arcsin(-cos c)$ with $c = 2 arctan(rho / (2 R_M k_0))$ and $rho = sqrt(x^2 + y^2)$. Near the pole ($rho << R_M$), $cos c = 1 - c^2 / 2 + O(c^4)$. In IEEE-754 single-precision arithmetic (machine epsilon $epsilon_"f32" = 2^(-24) approx 5.96 times 10^(-8)$, as used in WebGL shaders), $cos c$ rounds to unity whenever $c^2 / 2 < epsilon_"f32"$, introducing angular jitter $Delta phi_"naive" tilde sqrt(2 epsilon_"f32") approx 3.45 times 10^(-4)$ rad, or roughly 600 m on the lunar surface. We eliminate this cancellation by evaluating latitude directly from the half-angle:
$ phi = -pi / 2 + 2 arctan(rho / (2 R_M k_0)), quad lambda = "atan2"(x, y) $ <eq-stereo>
Because $arctan(u) = u + O(u^3)$ remains well-conditioned as $rho -> 0$, the absolute rounding error in @eq-stereo is bounded by $Delta phi_"safe" <= epsilon_"f32" dot pi / 2$, keeping 32-bit surface coordinate error strictly below 0.22 m across the entire South Polar cap.

== Exact DE440 MOON_PA to MOON_ME Coordinate Frame Rotation

NASA PDS cartographic products (LOLA and LROC) are published in the Mean Earth/Polar Axis frame (`MOON_ME`), whose $z$-axis follows the mean rotational pole and whose $x$-axis points along the mean Earth direction. JPL DE440/DE441 dynamical integrations (Park et al. 2021) operate instead in the Principal Axis frame (`MOON_PA`), aligned with the Moon's principal axes of inertia. Converting `MOON_PA` coordinates to `MOON_ME` requires the constant DE440 3-2-1 Euler rotation (Park et al. 2021):
#[#set text(size: 8.6pt); $ bold(r)_"ME" = attach(R, br: x)(-0.2785'') attach(R, br: y)(-78.6944'') attach(R, br: z)(-67.8526'') bold(r)_"PA" $ <eq-rot>]
Omitting @eq-rot shifts a South Pole target along the $y$-rotation arc by $Delta s_"pole" = R_M dot 78.6944'' = 662.9$ m, and shifts an equatorial target by $Delta s_"eq" = R_M sqrt((78.6944'')^2 + (67.8526'')^2) = 875.2$ m. On a 5 m DEM, a 662.9 m shift exceeds 132 pixels and moves a landing target off a narrow ridge crest into crater shadow.

= Methodology: Horizon Ray-Marching, Limb-Darkened Flux, and Kleene $K_3$ Logic

== Spherical-Geodesic Ray-Marching and Angular Sensitivity

On an airless body, optical refraction is zero and terrain obstruction is purely geometric. For an observer at ground elevation $h_"ground"$ with mast height $h_"mast"$, radial distance from the lunar center is $r_"obs" = R_M + h_"ground" + h_"mast"$. Along 720 discrete azimuths ($Delta psi = 0.5 degree$, matching the Sun's $0.533 degree$ angular diameter per De Rosa et al. 2012), we march outward along spherical great-circle geodesics in nested steps: 5 m near the lander to capture local rocks and ridge crests, transitioning smoothly to coarser steps out to 300 km for distant polar massifs.

At ground arc distance $s$ (central angle $alpha = s / R_M$), a terrain sample at radius $attach(r, br: "terr")(s, psi) = R_M + attach(h, br: "terr")(s, psi)$ subtends an exact spherical elevation angle:
$ theta(s, psi) = arctan((attach(r, br: "terr")(s, psi) cos alpha - r_"obs") / (attach(r, br: "terr")(s, psi) sin alpha)) $ <eq-horiz>
The horizon profile along azimuth $psi$ is the maximum obstruction angle over the search range:
$ H(psi) = max_(s in (0, 300 "km"]) theta(s, psi) $ <eq-hmax>
Evaluating @eq-horiz and @eq-hmax rather than a flat-plane tangent incorporates lunar curvature directly, dropping distant terrain by approximately $s^2 / (2 R_M)$ at moderate range and exactly at 300 km.

#figure(
  placement: top,
  scope: "parent",
  image("figures_v2/fig2_nasa_pgda104_ldem_sdem.png", width: 78%),
    caption: [Direct comparison of paired 5 m/pixel NASA elevation products. NASA GSFC PGDA Product 104 plate (Bertone et al. 2026) comparing LOLA laser altimetry (LDEM, left) against LROC NAC Shape-from-Shading (SDEM, right). Optical shading recovers meter-scale ridges and small crater rims inside the interpolation gaps between LOLA laser tracks.]
) <fig-sfs-plate>

Differentiating @eq-horiz with respect to terrain height $h_"terr"$ at small grazing angles yields the first-order horizon angular sensitivity to vertical DEM error $sigma_z$:
$ delta theta(s) approx sigma_z / s $ <eq-sens>
@eq-sens governs polar illumination uncertainty from first principles. A vertical disagreement of $sigma_z = 0.5$ m at near-field range $s = 50$ m shifts the horizon by $delta theta = 0.01$ rad $= 0.57 degree$, exceeding one full solar diameter ($0.533 degree$) and flipping a site from 100% sunlit to 0% eclipsed. At far-field range $s = 100$ km, the same $sigma_z = 0.5$ m shifts the horizon by only $0.00029 degree$ ($1.0''$), negligible relative to the solar disk. Consequently, near-field ($s < 1$ km) meter-scale discrepancies between LOLA and LROC SfS (@fig-sfs-plate) dominate low-mast illumination ambiguity, whereas raising a solar mast clears near-field clutter and leaves visibility controlled by distant crater rims where $sigma_z / s << R_sun$.

== Closed-Form Linear Limb-Darkened Solar Flux

Treating the Sun as a point source introduces artificial step cutoffs. At 1 AU, the solar disk spans angular radius $R_sun approx 0.2666 degree$ (diameter $0.533 degree$) and varies by $plus.minus 1.67%$ between aphelion ($0.262 degree$) and perihelion ($0.271 degree$, tracked dynamically from JPL Horizons at every epoch), and brightens toward disk center according to linear limb darkening $I(mu) = I_0 (1 - u + u mu)$, where $mu = sqrt(1 - (r / R_sun)^2)$ and $u = 0.6$ for broadband photovoltaic response (Neckel & Labs 1994).

Let $h = (H(psi_sun) - alpha_sun) / R_sun in [-1, 1]$ denote the normalized horizon height across the solar disk ($h <= -1$ is 100% sunlit; $h >= +1$ is 0% sunlit). For a locally level horizon, integrating $I(mu)$ over the unocculted upper circular segment $y in [h, 1]$, $x in [-sqrt(1 - y^2), +sqrt(1 - y^2)]$ yields an exact closed form:
$ F(h; u) = ((1 - u) attach(A, br: "seg")(h) + u attach(L, br: "cap")(h)) / (pi (1 - u / 3)) $ <eq-flux>
where the uniform-disk segment area $attach(A, br: "seg")(h)$ and spherical-cap limb integral $attach(L, br: "cap")(h)$ evaluate analytically without numerical quadrature:
$ attach(A, br: "seg")(h) &= arccos(h) - h sqrt(1 - h^2), \ attach(L, br: "cap")(h) &= pi / 2 (2 / 3 - h + h^3 / 3) $ <eq-flux-parts>
At $h = -1$, $A_"seg" = pi$ and $L_"cap" = 2 pi / 3$, giving $F(-1; u) = 1$; at $h = 0$, $F(0; u) = 0.5$; and at $h = +1$, $F(+1; u) = 0$. Against high-order adaptive quadrature over 1,000 test points, @eq-flux and @eq-flux-parts agree to a maximum absolute residual of $1.10 times 10^(-14)$.

Because the limb is darker than the disk center, @eq-flux lags the uniform-disk curve by up to $-2.0%$ near the lower limb before crossing at $h = 0$ (@fig-de440, panel b). Over our 8,760-hour Connecting Ridge run, the annual mean absolute flux difference between $u = 0.60$ and $u = 0$ is 0.00151 at 0 m, 0.00154 at 2 m, and 0.00043 at 10 m, peaking during prolonged grazing transitions. Replacing the locally level horizon approximation with a sloped horizon ($plus.minus 15 degree$ across the $0.533 degree$ solar disk) changes $F$ by less than $2 times 10^(-5)$ in direct 2D quadrature, confirming that @eq-flux is accurate for operational power modeling.

== Strong Kleene Three-Valued Logic ($K_3$) and Reserve Sizing

When LOLA (LDEM) and LROC NAC SfS (SDEM) disagree on whether the Sun clears the horizon at epoch $t$, collapsing that conflict into a binary pass/fail masks landing-site risk. We treat each DEM as an independent boolean predicate (threshold $F >= 0.01$) combined under Strong Kleene three-valued logic ($K_3$; Kleene 1952), as defined in @tab-k3.

#v(0.55em)
#figure(
  table(
    columns: (0.75fr, 0.75fr, 0.95fr, 1.75fr),
    stroke: none,
    inset: (x: 4pt, y: 3.5pt),
    align: (center, center, center, left),
    table.hline(stroke: 0.9pt + rgb("#000000")),
    table.header(
      [*LDEM*], [*SDEM*], [*$K_3$ State*], [*Operational Meaning*]
    ),
    table.hline(stroke: 0.45pt + rgb("#000000")),
    [Sunlit], [Sunlit], [PASS], [Both DEMs confirm sunlight],
    [Shadow], [Shadow], [FAIL], [Both DEMs confirm eclipse],
    [Sunlit], [Shadow], [UNKNOWN], [DEM conflict; size as eclipse],
    [Shadow], [Sunlit], [UNKNOWN], [DEM conflict; size as eclipse],
    table.hline(stroke: 0.9pt + rgb("#000000")),
  ),
  caption: [Strong Kleene ($K_3$) truth table pairing LOLA and LROC SfS.]
) <tab-k3>

#v(0.4em)
Alongside deterministic paired horizons, we run 100-trial Monte Carlo elevation perturbations on the SfS horizon profile using the PGDA vertical uncertainty distribution to obtain $plus.minus 1 sigma$ illumination scatter. To translate topography disagreement into spacecraft mass, we compute the worst continuous eclipse under LOLA ($tau_"LDEM"$), SfS ($tau_"SDEM"$), and conservative $K_3$ ($tau_"K3"$, treating UNKNOWN epochs as eclipsed). For a lander bus load $P_"load"$, the inter-DEM battery reserve penalty is:
$ Delta E_"batt" = P_"load" dot (tau_"K3" - min(tau_"LDEM", tau_"SDEM")) $ <eq-batt>
Evaluating @eq-batt makes elevation disagreement an explicit energy and mass budget item rather than an unquantified caveat.

= Annual 8,760-Hour DE440 Illumination and Thermal Analysis

We retrieved 8,760 consecutive hourly topocentric solar and Earth ephemerides for Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E, $h = 2.042$ km) directly from NASA JPL Horizons DE440/DE441 (SHA-256 manifests: `s1: 3d7e4ee3`, `s2: db8b268f`, `e1: 3f70a48d`, `e2: 10c1ccb7`), together with dedicated 720-hour summer and winter solstice windows. @fig-de440 shows the paired 720-azimuth LOLA and LROC SfS horizon profiles at Connecting Ridge overlaid with full $360 degree$ live DE440 summer and winter solstice solar tracks alongside the closed-form limb-darkening curve, and @tab-annual and @fig-tradeoff report annual sunlit fractions, $K_3$ uncertainty rates, worst continuous eclipses, and 1.5 kW inter-DEM battery penalties across 0 m, 2 m, and 10 m masts.

#figure(
  placement: top,
  scope: "parent",
  image("figures_v2/fig3_de440_and_limb_darkening.png", width: 96%),
    caption: [Live JPL Horizons DE440 ephemeris dynamics and limb-darkened occultation curve. Left: Paired 720-azimuth LOLA (LDEM) and LROC SfS (SDEM) horizon profiles $H(psi)$ at Connecting Ridge with full $360 degree$ live DE440 southern summer and winter solstice solar tracks and the shaded inter-DEM disagreement band. Right: Exact closed-form linear limb-darkening ($u = 0.60$) versus uniform solar disk ($u = 0$), verified to a residual of $1.10 times 10^(-14)$.]
) <fig-de440>

#figure(
  placement: bottom,
  scope: "parent",
  table(
      columns: (1.45fr, 0.85fr, 1.50fr, 1.40fr, 0.85fr, 0.80fr, 0.85fr, 0.95fr),
      stroke: none,
      inset: (x: 4pt, y: 3.8pt),
      align: (left, right, right, right, right, right, right, right),
      table.hline(stroke: 0.9pt + rgb("#000000")),
      table.header(
        [*Window / Mast*], [*LDEM Sun*], [*SDEM Sun ($plus.minus 1 sigma$)*], [*Max Dark (L/S/$K_3$, h)*], [*$K_3$ PASS*], [*$K_3$ UNK*], [*$K_3$ FAIL*], [*$Delta E_"batt"$ (1.5 kW)*]
      ),
      table.hline(stroke: 0.45pt + rgb("#000000")),
      [Annual 0 m], [80.22%], [80.37% $plus.minus$ 0.11%], [405 / 390 / 405], [79.08%], [2.43%], [18.49%], [22.5 kWh],
      [Annual 2 m], [84.44%], [84.65% $plus.minus$ 0.10%], [214 / 206 / 214], [83.78%], [1.53%], [14.69%], [12.0 kWh],
      [Annual 10 m], [93.71%], [93.24% $plus.minus$ 0.07%], [134 / 135 / 138], [93.16%], [0.63%], [6.21%], [6.0 kWh],
      [Summer 30 d (All)], [100.00%], [100.00%], [0 / 0 / 0], [100.00%], [0.00%], [0.00%], [0.0 kWh],
      [Winter 30 d (0 m)], [38.75%], [40.69% $plus.minus$ 0.62%], [405 / 390 / 405], [37.08%], [5.28%], [57.64%], [22.5 kWh],
      table.hline(stroke: 0.9pt + rgb("#000000")),
    ),
    caption: [Full-year (8,760 h) and seasonal (720 h) illumination, $K_3$ uncertainty, and battery margin audit at Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E, $h = 2.042$ km).]
) <tab-annual>

At ground level (0 m), Connecting Ridge stays sunlit for 80.22% of the year in LOLA and $80.37% plus.minus 0.11%$ in LROC SfS, but guaranteed $K_3$ PASS sunlight drops to 79.08%, leaving 2.43% of the year (213 h) in inter-DEM conflict. The longest continuous freeze reaches 405 h (16.9 days), with a 15-hour discrepancy between LOLA (405 h) and SfS (390 h) that adds 22.5 kWh of reserve penalty at a 1.5 kW load.

Raising the solar array to a 2 m lander deck lifts $K_3$ PASS availability to 83.78%, cuts the worst eclipse nearly in half to 214 h (8.9 days), and lowers the inter-DEM reserve penalty to 12.0 kWh. Deploying a 10 m mast clears the surrounding local ridge clutter predicted by @eq-sens, pushing guaranteed annual sunlight to 93.16%, shrinking $K_3$ UNKNOWN ambiguity to 0.63% (55 h/year), and capping the worst eclipse at 138 h (5.8 days) with only 6.0 kWh of inter-DEM margin.

#figure(
  placement: top,
  scope: "parent",
  image("figures_v2/fig4_annual_k3_and_battery_trade.png", width: 96%),
    caption: [Annual $K_3$ illumination, ambiguity, and worst-case eclipse trade-off. Left: Paired LOLA, LROC SfS ($plus.minus 1 sigma$), and guaranteed $K_3$ PASS annual sunlit fractions at 0 m, 2 m, and 10 m masts. Right: Worst continuous $K_3$ eclipse duration and inter-DEM battery reserve penalty ($Delta E_"batt"$ at 1.5 kW).]
) <fig-tradeoff>

== Cadence Aliasing and Winter Rim-Grazing Ambiguity

Stepping ephemerides at coarse 6-hour intervals (1,460 steps/year) instead of uniform 1-hour steps (8,760 steps/year) introduces systematic bias in eclipse duration and reserve sizing. Comparing our live DE440 6-hour run against our 1-hour run across the identical 365-day year (@tab-cadence and @fig-aliasing, panel a) shows that 6-hour stepping understates $Delta E_"batt"$ by 20.0% at 0 m (18.0 kWh vs. 22.5 kWh) and 25.0% at 2 m (9.0 kWh vs. 12.0 kWh), while inflating Monte Carlo $plus.minus 1 sigma$ scatter by a factor of 2.7 (0.30% vs. 0.11% at 0 m). At 10 m, 6-hour quantization rounds a 4-hour inter-DEM eclipse difference up to one 6-hour step, overstating $Delta E_"batt"$ by $+50.0%$ (9.0 kWh vs. 6.0 kWh).

In the deep-winter 30-day window (720 h at 1-hour cadence), $K_3$ UNKNOWN ambiguity is non-monotonic with mast height (@tab-cadence). Rather than declining smoothly, disagreement peaks at 7.36% (53 h) on a 2 m deck, exceeding 5.28% (38 h) at 0 m before falling to 3.33% (24 h) at 10 m. At 2 m, the winter Sun grazes directly across the near-field ridge crest where $sigma_z / s$ in @eq-sens is largest; only a 10 m mast clears that band, raising guaranteed winter $K_3$ PASS sunlight from 37.08% (0~m) and 49.31% (2 m) to 75.28% (10 m).

#figure(
  placement: top,
  scope: "parent",
  table(
      columns: (1.65fr, 0.55fr, 0.90fr, 1.15fr, 0.95fr, 1.35fr),
      stroke: none,
      inset: (x: 4.5pt, y: 3.8pt),
      align: (left, right, right, right, right, right),
      table.hline(stroke: 0.9pt + rgb("#000000")),
      table.header(
        [*Audit Case / Mast*], [*Step*], [*$K_3$ PASS*], [*$K_3$ UNK*], [*Max Dark*], [*$Delta E_"batt"$ (1.5 kW)*]
      ),
      table.hline(stroke: 0.45pt + rgb("#000000")),
      [Annual 0 m (Coarse)], [6 h], [79.04%], [2.40% (210 h)], [402.0 h], [18.0 kWh ($-20%$)],
      [Annual 0 m (Uniform)], [1 h], [79.08%], [2.43% (213 h)], [405.0 h], [22.5 kWh (ref)],
      [Annual 2 m (Coarse)], [6 h], [83.63%], [1.58% (138 h)], [216.0 h], [9.0 kWh ($-25%$)],
      [Annual 2 m (Uniform)], [1 h], [83.78%], [1.53% (134 h)], [214.0 h], [12.0 kWh (ref)],
      [Annual 10 m (Coarse)], [6 h], [93.15%], [0.62% (54 h)], [138.0 h], [9.0 kWh ($+50%$)],
      [Annual 10 m (Uniform)], [1 h], [93.16%], [0.63% (55 h)], [138.0 h], [6.0 kWh (ref)],
      table.hline(stroke: 0.35pt + rgb("#666666")),
      [Winter 30 d, 0 m], [1 h], [37.08%], [5.28% (38 h)], [405.0 h], [22.5 kWh],
      [Winter 30 d, 2 m], [1 h], [49.31%], [7.36% (53 h)], [214.0 h], [12.0 kWh],
      [Winter 30 d, 10 m], [1 h], [75.28%], [3.33% (24 h)], [138.0 h], [6.0 kWh],
      table.hline(stroke: 0.9pt + rgb("#000000")),
    ),
    caption: [Cadence aliasing (6-hour vs. 1-hour DE440) and deep-winter multi-mast ambiguity breakdown. Coarse 6-hour stepping biases battery reserve penalties by $-25%$ to $+50%$, while winter rim grazing produces a non-monotonic $K_3$ UNKNOWN peak (7.36%) at 2 m.]
) <tab-cadence>

== Radiative Equilibrium Thermal Environment and Battery Mass

At the lunar South Pole, grazing incidence sharply separates horizontal regolith temperatures from vertical solar-array temperatures. Neglecting subsurface conduction, the radiative equilibrium temperature is $T_"eq" = [((1 - A) S_sun sin alpha) / (epsilon sigma_"SB")]^(1/4)$. Taking Bond albedo $A = 0.12$, infrared emissivity $epsilon = 0.95$, and $S_sun = 1361$ W/m#super[2] at 1 AU, horizontal regolith under grazing sunlight ($alpha = 1.5 degree$, $sin alpha = 0.0262$) equilibrates at 155 K ($-118 degree$C; exact 155.3 K), whereas a vertical tracking solar array normal to the Sun ($sin alpha = 1$) receives full flux ($T_"eq" approx 386$ K). Once eclipsed, shadowed regolith cools toward $approx 40$ K under internal lunar heat flux ($approx 0.018$ W/m#super[2]), requiring active survival heating for electronics and batteries.

For a space-qualified lithium-ion pack with specific energy $epsilon_"pack" = 150$ Wh/kg and 80% usable depth of discharge ($eta_"DoD" = 0.80$, giving 120 Wh/kg usable), survival pack mass is $m_"batt" = (P_"load" tau_"dark, K3") slash (epsilon_"pack" eta_"DoD")$. At a 1.5 kW base load, surviving the 405 h ground-level eclipse requires 607.5 kWh (5,063 kg of batteries), including 22.5 kWh (188 kg) solely for inter-DEM disagreement. Even under a 300 W thermal hibernation bus, 0 m requires 121.5 kWh (1,013 kg) and 2 m requires 64.2 kWh (535 kg). Only on a 10 m mast (138 h worst eclipse) does a 300 W hibernation bus fit within CLPS or Artemis payload mass limits at 41.4 kWh (345 kg total pack mass, including 10 kg of inter-DEM margin). Ground-level solar-only landers therefore cannot survive polar winter at Connecting Ridge without either a tall mast or radioisotope heater units.

= Direct-to-Earth Communications and DSN Parallax

Power alone does not sustain surface operations without telemetry downlink and fault-recovery uplink. Near the South Pole, Earth traces a monthly optical-libration oval of roughly $plus.minus 7.9 degree$ in longitude and $plus.minus 6.7 degree$ in latitude, repeatedly crossing behind crater rims. Because NASA's three Deep Space Network (DSN) complexes (Goldstone at $35.4 degree$ N, Madrid at $40.4 degree$ N, and Canberra at $35.4 degree$ S) sit across Earth's $2 R_(plus.o) = 12,742$ km diameter, topocentric parallax at mean lunar distance $d_"EM" = 384,400$ km adds $Delta theta_"DSN" approx plus.minus R_(plus.o) slash d_"EM" approx plus.minus 0.95 degree$ relative to geocenter. Southern-hemisphere Canberra consequently sees systematically higher lunar South Pole elevation than northern Goldstone and Madrid.

#figure(
  placement: top,
  scope: "parent",
  table(
      columns: (1.55fr, 0.95fr, 1.35fr, 1.15fr, 1.15fr),
      stroke: none,
      inset: (x: 4.5pt, y: 3.8pt),
      align: (left, right, right, right, right),
      table.hline(stroke: 0.9pt + rgb("#000000")),
      table.header(
        [*Antenna Elevation Mask*], [*Geocenter Uptime*], [*DSN Parallax Range*], [*Max Radio Blackout*], [*Sun $and$ DTE ($K_3$ PASS)*]
      ),
      table.hline(stroke: 0.45pt + rgb("#000000")),
      [$0 degree$ Geometric Mask], [43.72%], [39.19% to 48.26%], [374.0 h (15.6 d)], [40.50%],
      [$5 degree$ Operational Mask], [15.70%], [2.13% to 22.66%], [562.0 h (23.4 d)], [14.91%],
      table.hline(stroke: 0.9pt + rgb("#000000")),
    ),
    caption: [Full-year (8,760 h) Direct-to-Earth radio uptime, DSN parallax spread, and simultaneous Sun + Radio availability at Connecting Ridge.]
) <tab-dte>

@tab-dte summarizes our 8,760-hour DTE audit at Connecting Ridge under an idealized $0 degree$ geometric mask and a realistic $5 degree$ operational antenna mask needed to suppress regolith multipath. Under a $0 degree$ mask, simultaneous sunlight and DTE occur 40.50% of the year, with blackouts up to 374.0 h (15.6 days). Enforcing a $5 degree$ mask drops simultaneous Sun + DTE $K_3$ availability to 14.91%, spreads DSN station uptime from 2.13% to 22.66%, and lengthens the worst radio blackout to 562.0 h (23.4 days).

Seasonal synodic windows show a direct power-versus-communications anti-correlation (@fig-aliasing, panel b). Because Earth's selenographic declination swings opposite to the Sun's across the solstices, Earth sits higher above Connecting Ridge in southern winter (48.06% geocenter DTE at $0 degree$; 20.42% at $5 degree$) than in southern summer (39.03% at $0 degree$; 13.33% at $5 degree$). Under a $5 degree$ mask, northern DSN complexes drop to 0.00% uptime across both 30-day solstice windows (0.00% to 19.72% in summer; 0.00% to 28.47% in winter). Geocenter-only link budgets miss these month-long station outages, making either three-week onboard fault autonomy or a polar orbital relay (such as NASA's LunaNet) necessary.

#figure(
  placement: top,
  scope: "parent",
  image("figures_v2/fig6_cadence_aliasing_and_seasonal_dte.png", width: 96%),
    caption: [Cadence aliasing bias and seasonal power-versus-DTE anti-correlation. Left: Coarse 6-hour stepping biases inter-DEM battery reserve penalties by $-20%$ to $+50%$ relative to 1-hour DE440 runs. Right: Guaranteed 10 m $K_3$ sunlight falls from 100.0% in summer to 75.3% in winter while DTE uptime rises, with DSN parallax bars reaching 0.0% at both solstices under a $5 degree$ mask.]
) <fig-aliasing>

= Empirical 5-Meter Validation and Literature Comparison

We checked SHADOWLINE 4.0 against the empirical 5 m/pixel Connecting Ridge benchmark dataset centered at $89.439 degree$ S, $222.856 degree$ E (Coyan et al. 2025). @tab-empirical and @fig-empirical record the illumination drop-off across a 100 m landing scatter.

#v(0.55em)
#figure(
  table(
    columns: (1.76fr, 0.72fr, 0.74fr, 0.72fr, 0.74fr),
    stroke: none,
    inset: (x: 2.0pt, y: 3.5pt),
    align: (left, right, right, right, right),
    table.hline(stroke: 0.9pt + rgb("#000000")),
    table.header(
      [*Offset*], [*2 m Sun*], [*2 m Dark*], [*4 m Sun*], [*4 m Dark*]
    ),
    table.hline(stroke: 0.45pt + rgb("#000000")),
    [On-Crest (0 m)], [89.86%], [236 h], [94.01%], [99 h],
    [100 m W ($-0.22$ m)], [88.58%], [168 h], [93.58%], [138 h],
    [100~m NW ($-4.61$~m)], [50.38%], [473 h], [75.32%], [345 h],
    table.hline(stroke: 0.9pt + rgb("#000000")),
  ),
  caption: [Empirical 5 m/pixel Connecting Ridge touchdown sensitivity ($89.439 degree$ S, $222.856 degree$ E; Coyan et al. 2025).]
) <tab-empirical>

#v(0.4em)
Drifting 100 m northwest drops surface elevation by 4.61 m, cutting 2 m sunlight from 89.86% to 50.38% and doubling the worst eclipse from 236 h to 473 h (19.7 days). Even a 4 m mast at that offset endures a 345 h (14.4-day) freeze, requiring precision terrain-relative navigation ($< 50$ m $3 sigma$ scatter) on polar ridges.

Across the 9 km#super[2] survey domain, 5 m LROC SfS measures an RMS roughness of $S(5 "m") = 0.277$ m (Hurst exponent $H = 0.845$) compared to $S(5 "m") = 0.239$ m ($H = 0.854$) in 5 m LOLA altimetry, a $+15.9%$ roughness deficit in interpolated laser altimetry. In addition, a candidate PSR mapped at 20 m/pixel 590 m from the crest ($89.4209 degree$ S, $223.5772 degree$ E) is refuted at 5 m/pixel (`PSR_5m = false`, shadow-persistence ratio `PRO = 0.4475`). True 5 m PSRs occupy 0.05345 km#super[2] (0.594% of the domain), confirming two reachable cold traps at $89.4759 degree$ S, $223.2799 degree$ E (1,125 m from crest, `PRO_5m = 0.3679`) and $89.4844 degree$ S, $221.4479 degree$ E (1,432 m from crest, `PRO_5m = 0.6614`).

#figure(
  placement: top,
  scope: "parent",
  image("figures_v2/fig5_empirical_5m_connecting_ridge.png", width: 96%),
    caption: [Empirical 5 m/pixel Connecting Ridge validation. Left: Illumination and worst-eclipse drop-off across a 100 m touchdown scatter ($-4.61$ m northwest drop). Right: 5 m PSR verification refuting the 20 m artifact at 590 m while confirming reachable micro-PSR cold traps at 1,125 m and 1,432 m.]
) <fig-empirical>

== Quantitative Comparison Against Prior South Pole Studies

Paired 5 m modeling explains the resolution trend across earlier Connecting Ridge illumination reports. Mazarico et al. (2011) reported 82% to 89% annual sunlight at 240 m/pixel LOLA; De Rosa et al. (2012) reported up to 89% at 2 m on Peak C1 at 40 m LOLA; and Gläser et al. (2018) reported 87% to 95% across 2 m to 10 m masts at 20 m LOLA. At 20 m to 240 m grid spacing, spatial averaging lowers narrow foreground ridges by several meters and smooths over the 4.61 m northwest drop in @tab-empirical. Evaluating paired 5 m LOLA and LROC SfS under $K_3$ logic lowers guaranteed 2 m annual sunlight to 83.78% while keeping 10 m masts at 93.16%, consistent with @eq-sens: finer resolution primarily penalizes low arrays exposed to near-field terrain while leaving tall masts above local clutter.

= Software Verification, Provenance, and Limitations

All astrodynamic routines in SHADOWLINE 4.0 are verified by a deterministic Python 3.12 test suite (`scripts/test_scientific_pipeline.py`, six automated checks passing on every commit), paired with a browser-based WebGL/Three.js explorer (#link("https://partofcosmos-site.github.io/shadowline-v4")[`partofcosmos-site.github.io/shadowline-v4`]). The suite confirms the spherical horizon dip on a smooth Moon ($R_M = 1,737.4$ km) and the $< 0.22$ m pole-safe inverse bound; the closed-form linear limb-darkening occultation integral against adaptive quadrature ($<= 1.10 times 10^(-14)$); the DE440 `MOON_PA` to `MOON_ME` rotation and 720-ray azimuthal convergence; and Strong Kleene $K_3$ truth-table invariants, JSON bundle schema, SHA-256 ephemeris manifests, canonical 450-DPI figure resolution, and AAS/PSJ manuscript publishing gates.

All 8,760-hour annual and 720-hour seasonal solar and Earth ephemerides are live SHA-256-verified NASA JPL Horizons DE440 downloads. Empirical 5 m Connecting Ridge touchdown-scatter, roughness, and PSR values come directly from Coyan et al. (2025), and orbital imagery is public-domain NASA GSFC (SVS 5013 and PGDA 104).

Two physical approximations limit the present analysis. First, 5 m/pixel SfS cannot resolve 0.5 m to 2 m boulders that shade low rover decks, and our model evaluates direct geometric solar flux rather than full regolith thermal inertia or doubly scattered crater-wall light inside PSRs (Gläser et al. 2018). Second, while the browser tool evaluates arbitrary South Pole coordinates, our full 8,760-hour paired-DEM Monte Carlo runs currently cover Connecting Ridge; extending uniform 1-hour paired-DEM audits to all nine October 2024 Artemis III candidate regions (including Mons Mouton, Malapert Massif, and Nobile Rim) remains future work.

In compliance with NASA Space Apps Challenge 2026 transparency guidelines, generative AI tools were used as assistive aids for literature organization, WebGL/TypeScript scaffolding, and typesetting. All astrodynamic equations, ephemeris ingestions, numerical checks, and empirical validations were executed and verified in deterministic Python code against primary NASA PDS and JPL Horizons sources.

= Conclusions

Pairing 5 m/pixel LOLA laser altimetry (PGDA 78) with 5 m/pixel LROC NAC Shape-from-Shading topography (PGDA 104) under Strong Kleene three-valued logic ($K_3$) bounds meter-scale shadowing uncertainty driven by $delta theta approx sigma_z / s$. Across 8,760 hourly live DE440 epochs at Connecting Ridge, raising a solar mast from 0 m to 10 m lifts guaranteed annual sunlight from 79.08% to 93.16%, cuts the worst freeze from 405 h to 138 h, reduces inter-DEM battery reserve penalties from 22.5 kWh to 6.0 kWh (1.5 kW), and lowers 300 W winter hibernation battery mass from 1,013 kg (0 m) to 345 kg (10 m).

For mission architecture at Connecting Ridge ($89.45 degree$ S, $222.69 degree$ E), our results support a conditional go for elevated-mast, precision-guided assets and argue against low-deck solar-only landers. Planners should require dual-DEM $K_3$ PASS rather than clearing windows on a single interpolated DEM, size lithium-ion survival packs to the uniform 1-hour $K_3$ worst eclipse plus $Delta E_"batt"$ rather than summer snapshots or 6-hour steps, enforce precision terrain-relative navigation ($< 50$ m $3 sigma$ scatter) where a 100 m northwest miss doubles eclipse length, accommodate multi-week DTE radio silence (up to 23.4 days at a $5 degree$ mask, with northern DSN complexes dropping to 0.0% at solstices) through onboard autonomy or a LunaNet relay, and verify candidate ice targets at 5 m resolution (`PSR_5m = true`) before committing rover traverse time.

#heading(numbering: none)[Data Availability and Author Contributions]

All primary datasets are publicly archived: 5 m/pixel LOLA altimetry (NASA GSFC PGDA Product 78; Barker et al. 2021), 5 m/pixel LROC NAC Shape-from-Shading mosaics (NASA GSFC PGDA Product 104; Zenodo DOI #link("https://doi.org/10.5281/zenodo.17954508")[`10.5281/zenodo.17954508`]\; Bertone et al. 2026), NASA JPL Horizons DE440/DE441 ephemerides (#link("https://ssd.jpl.nasa.gov/horizons")[`ssd.jpl.nasa.gov/horizons`]), and the empirical 5 m Connecting Ridge dataset (Coyan et al. 2025). All Python simulation scripts, SHA-256 ephemeris manifests, verification tests (`scripts/test_scientific_pipeline.py`), and the interactive WebGL/Three.js explorer are released under the MIT License at #link("https://github.com/partofcosmos-site/shadowline-v4")[`github.com/partofcosmos-site/shadowline-v4`].

D.B. led conceptualization, astrodynamic methodology, Python verification software, formal analysis, and manuscript drafting. A.A. contributed data curation, empirical 5 m validation, visualization, and manuscript review. The authors declare no competing financial interests.

#colbreak()
#heading(numbering: none)[References]

#set text(size: 8.1pt)
#set par(leading: 0.48em, spacing: 0.36em, first-line-indent: 0em, hanging-indent: 1.3em, justify: true)

Alexandrov, O., & Beyer, R. A. 2018, Earth Space Sci., 5, 652, doi: #link("https://doi.org/10.1029/2018EA000390")[10.1029/2018EA000390]

Barker, M. K., Mazarico, E., Neumann, G. A., et al. 2021, Planet. Space Sci., 203, 105119, doi: #link("https://doi.org/10.1016/j.pss.2020.105119")[10.1016/j.pss.2020.105119] (NASA GSFC PGDA Product 78)

Bertone, S., Barker, M. K., Mazarico, E., et al. 2026, Planet. Sci. J., doi: #link("https://doi.org/10.3847/PSJ/ae5b70")[10.3847/PSJ/ae5b70] (NASA GSFC PGDA Product 104; Zenodo #link("https://doi.org/10.5281/zenodo.17954508")[10.5281/zenodo.17954508])

Coyan, J., et al. / TerraNova Robotics 2025, Empirical 5 m/pixel Connecting Ridge illumination, surface roughness, and micro-PSR verification dataset ($89.439 degree$ S, $222.856 degree$ E)

De Rosa, D., Bussey, B., Cahill, J. T., et al. 2012, Planet. Space Sci., 74, 224, doi: #link("https://doi.org/10.1016/j.pss.2012.08.002")[10.1016/j.pss.2012.08.002]

Gläser, P., Scholten, F., De Rosa, D., et al. 2014, Icarus, 243, 78, doi: #link("https://doi.org/10.1016/j.icarus.2014.08.012")[10.1016/j.icarus.2014.08.012]

Gläser, P., Oberst, J., Neumann, G. A., et al. 2018, Planet. Space Sci., 162, 170, doi: #link("https://doi.org/10.1016/j.pss.2017.07.006")[10.1016/j.pss.2017.07.006]

Hemmi, R., Inoue, H., Kikuchi, H., et al. 2025, Planet. Sci. J., 6, 264, doi: #link("https://doi.org/10.3847/PSJ/ae10a4")[10.3847/PSJ/ae10a4] (Zenodo #link("https://doi.org/10.5281/zenodo.17153447")[10.5281/zenodo.17153447])

Kleene, S. C. 1952, Introduction to Metamathematics (New York: Van Nostrand)

Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Torrence, M. H. 2011, Icarus, 211, 1066, doi: #link("https://doi.org/10.1016/j.icarus.2010.10.030")[10.1016/j.icarus.2010.10.030]

NASA Artemis III Science Definition Team 2020, Artemis III Science Definition Report (NASA/SP-20205009602), and NASA October 2024 Update on Nine Artemis III Candidate Landing Regions

NASA GSFC Scientific Visualization Studio (SVS 5013), Artemis III Candidate Landing Regions (#link("https://svs.gsfc.nasa.gov/5013")[`svs.gsfc.nasa.gov/5013`])

NASA JPL Horizons On-Line Ephemeris System (DE440/DE441; #link("https://ssd.jpl.nasa.gov/horizons")[`ssd.jpl.nasa.gov/horizons`])

Neckel, H., & Labs, D. 1994, Sol. Phys., 153, 91, doi: #link("https://doi.org/10.1007/BF00712494")[10.1007/BF00712494]

Noda, H., Araki, H., Goossens, S., et al. 2008, Geophys. Res. Lett., 35, L24203, doi: #link("https://doi.org/10.1029/2008GL035692")[10.1029/2008GL035692]

Park, R. S., Folkner, W. M., Williams, J. G., & Boggs, D. H. 2021, AJ, 161, 105, doi: #link("https://doi.org/10.3847/1538-3881/abd414")[10.3847/1538-3881/abd414]

Speyerer, E. J., & Robinson, M. S. 2013, Icarus, 222, 122, doi: #link("https://doi.org/10.1016/j.icarus.2012.10.010")[10.1016/j.icarus.2012.10.010]
