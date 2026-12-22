#set document(
  title: "SHADOWLINE 4.0: Dual-Map Lunar South Pole Landing Site Safety & Decision Guide",
  author: ("Debanjan Biswas", "Aryan Anand"),
)

#set page(
  paper: "us-letter",
  margin: (top: 0.85in, bottom: 0.85in, left: 0.85in, right: 0.85in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8pt, fill: rgb("#555555"), font: "Georgia")
      SHADOWLINE 4.0: Lunar South Pole Landing Site Safety Guide
      #h(1fr)
      Biswas & Anand (Team Obsidian Cosmos)
      #v(-4pt)
      #line(length: 100%, stroke: 0.4pt + rgb("#CCCCCC"))
    ]
  },
  footer: context {
    set text(size: 8pt, fill: rgb("#555555"), font: "Georgia")
    line(length: 100%, stroke: 0.4pt + rgb("#CCCCCC"))
    v(-2pt)
    [NASA Space Apps Challenge 2026 | Open Science (MIT License)]
    h(1fr)
    [Page #counter(page).display("1 of 1", both: true)]
  },
)

#set text(
  font: ("Georgia", "Libertinus Serif", "Times New Roman"),
  size: 10pt,
  fill: rgb("#141413"),
  lang: "en",
)

#set par(
  leading: 0.68em,
  spacing: 0.85em,
  justify: true,
)

#show heading.where(level: 1): it => {
  v(1.1em, weak: true)
  block(breakable: false)[
    #set text(size: 13pt, weight: "bold", fill: rgb("#141413"))
    #it.body
    #v(-4pt)
    #line(length: 100%, stroke: 0.6pt + rgb("#1B365D"))
  ]
  v(0.45em, weak: true)
}

#show heading.where(level: 2): it => {
  v(0.85em, weak: true)
  block(breakable: false)[
    #set text(size: 10.8pt, weight: "bold", fill: rgb("#1B365D"))
    #it.body
  ]
  v(0.3em, weak: true)
}

#let rule-box(title, body) = {
  v(0.4em)
  block(
    width: 100%,
    inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt),
    stroke: (left: 2.2pt + rgb("#1B365D")),
    fill: rgb("#F6F5F1"),
    breakable: false,
  )[
    #text(weight: "bold", size: 9.6pt, fill: rgb("#1B365D"))[#title] \
    #set text(size: 9.4pt, fill: rgb("#222222"))
    #body
  ]
  v(0.4em)
}

#let caption-text(num, body) = {
  v(3pt)
  align(left)[
    #set text(size: 8.6pt, fill: rgb("#333333"))
    #set par(leading: 0.55em, justify: true)
    *Figure #num.* #body
  ]
  v(0.6em)
}

// ============================
// TITLE BLOCK (Clean Editorial)
// ============================
#align(left)[
  #text(size: 8.5pt, tracking: 0.08em, fill: rgb("#8B1E1E"), weight: "bold")[
    LUNAR SOUTH POLE MISSION EVALUATION & SCIENTIFIC TECHNICAL PAPER
  ]
  #v(4pt)
  #text(size: 20pt, weight: "bold", fill: rgb("#141413"))[
    SHADOWLINE 4.0
  ]
  #v(2pt)
  #text(size: 12.2pt, style: "italic", fill: rgb("#333333"))[
    Why One Map Is Never Enough at the Lunar South Pole: Comparing Paired NASA Elevation Models for Sunlight, Radio Contact, and Battery Survival
  ]
  #v(8pt)
  #text(size: 9.8pt, weight: "bold", fill: rgb("#141413"))[
    Debanjan Biswas#super[1] and Aryan Anand#super[1]
  ] \
  #text(size: 8.8pt, fill: rgb("#555555"))[
    #super[1]Team Obsidian Cosmos, NASA Space Apps Challenge 2026 | Open-Source Release: github.com/partofcosmos-site/shadowline-v4
  ]
  #v(6pt)
  #line(length: 100%, stroke: 1.0pt + rgb("#141413"))
]

#v(4pt)

// ============================
// EXECUTIVE SUMMARY
// ============================
#rule-box("Executive Summary for Mission Planners and Reviewers")[
  *The Core Problem:* Solar-powered lunar landers and rovers (such as NASA Commercial Lunar Payload Services craft and future Artemis surface stations) carry lithium-ion batteries instead of nuclear heaters. Near the lunar South Pole, the Sun skims the horizon at an angle of at most 1.54 degrees. Because the light comes in almost sideways, a small ridge only 5 meters tall can cast a long shadow that shuts down solar panels for hours or days. When a lander stays in shadow longer than its battery reserve, temperatures drop to around 40 K (-233 degrees Celsius) and the spacecraft freezes permanently.

  *What SHADOWLINE 4.0 Does:* Most landing-site studies trust a single elevation map and report a single yearly sunlight average. That approach hides two dangerous failure modes: small bumps missed between laser tracks, and long unbroken blackouts buried inside a high yearly average. SHADOWLINE 4.0 compares two co-registered 5-meter NASA elevation maps side by side, namely LOLA laser altimetry (PGDA Product 78) and LROC NAC optical Shape-from-Shading (PGDA Product 104 / Zenodo 17954508), across 8,760 consecutive hours of live JPL Horizons DE440 Sun and Earth positions. Whenever the two maps disagree, the tool refuses to guess. It flags the site as UNKNOWN using three-valued Kleene logic ($K_3$), calculates the extra battery margin needed to cover the map uncertainty, and solves for the exact solar mast height that clears the hidden ridge.
]

#v(2pt)
#table(
  columns: (1fr, 1fr, 1fr, 1fr),
  stroke: (x: none, y: 0.5pt + rgb("#BBBBBB")),
  inset: (x: 6pt, y: 6pt),
  align: center,
  [
    #text(size: 13pt, weight: "bold", fill: rgb("#1B365D"))[8,760 h] \
    #text(size: 8pt, fill: rgb("#444444"))[Uniform 1-hour live JPL Horizons DE440 annual run]
  ],
  [
    #text(size: 13pt, weight: "bold", fill: rgb("#1B365D"))[80.2% to 93.7%] \
    #text(size: 8pt, fill: rgb("#444444"))[Annual sunlight from 0 m ground deck to 10 m mast]
  ],
  [
    #text(size: 13pt, weight: "bold", fill: rgb("#8B1E1E"))[22.5 to 6.0 kWh] \
    #text(size: 8pt, fill: rgb("#444444"))[Extra battery margin for map disagreement (1.5 kW)]
  ],
  [
    #text(size: 13pt, weight: "bold", fill: rgb("#1B365D"))[39.2% to 48.3%] \
    #text(size: 8pt, fill: rgb("#444444"))[Direct-to-Earth radio uptime across DSN stations]
  ],
)

// ============================
// SECTION 1
// ============================
= 1. Why Is Landing at the Lunar South Pole So Difficult?

At the Moon's equator, the Sun climbs high overhead for two weeks and sets for two weeks. Near the South Pole, the geometry is completely different. Three physical realities turn meter-scale terrain errors into life-or-death engineering risks:

1. *Grazing Sunlight (The Headlight Effect):* The Moon's spin axis is tilted by only 1.54 degrees relative to its orbit around the Sun. As seen from the South Pole, the Sun never climbs high in the sky. It circles the horizon like a distant car headlight shining across a rocky field. A ridge 2 kilometers tall can cast a shadow 40 to 60 kilometers long, and even a 5-meter rise just 600 meters away can block the Sun's 0.53-degree disk completely.
2. *Two NASA Maps That See Different Terrain:* NASA's Lunar Orbiter Laser Altimeter (LOLA, PGDA Product 78) measures elevation with extraordinary vertical accuracy directly underneath each spacecraft laser track. Between tracks, however, roughly 90% of pixels in a 5-meter grid are filled in by smooth interpolation, which can flatten out narrow ridges and crater rims. NASA's newer optical Shape-from-Shading map (LROC NAC SfS, PGDA Product 104, Bertone et al. 2026) uses shadows in high-resolution camera images to recover those missing meter-scale bumps inside the laser gaps. When two maps disagree on a ridge height by a few meters, one map can predict continuous sunlight while the other predicts a multi-hour blackout.
3. *The Wobbling Earth and the Battery Cliff:* Because the Moon's orbit is slightly elliptical and tilted, Earth appears to trace a monthly oval loop in the polar sky (moving by roughly plus or minus 7.9 degrees in longitude and 6.7 degrees in latitude). Whenever Earth dips behind a crater wall, a lander loses Direct-to-Earth (DTE) radio contact with NASA's Deep Space Network (DSN). If a radio blackout coincides with an unpredicted shadow, mission controllers cannot even send survival commands while the lander's batteries drain.

In October 2024, NASA narrowed its initial 13 Artemis III candidate regions down to 9, removing Connecting Ridge from the immediate Artemis III shortlist. Even so, Connecting Ridge (linking Shackleton and de Gerlache craters near 89.45 degrees South, 222.69 degrees East, at an elevation of 2.042 km) remains the standard benchmark in lunar illumination research and a leading candidate for long-term Artemis IV+ surface power stations.

#block(breakable: false)[
  #image("figures_v2/fig1_nasa_orbital_context.png", width: 100%)
  #caption-text("1")[
    *Real NASA Orbital Context of the Lunar South Pole.* Left and center panels use public-domain NASA Goddard Space Flight Center Scientific Visualization Studio (SVS 5013) LOLA elevation imagery showing the South Polar region and the high-standing Connecting Ridge between Shackleton and de Gerlache craters. Right panel highlights the grazing solar geometry that turns distant ridges into long polar shadows.
  ]
]

#pagebreak()

// ============================
// SECTION 2
// ============================
= 2. Stop Guessing When Two Maps Disagree: The Three-Way Verdict

Standard landing-site tools force a binary choice: a site is either *SAFE (PASS)* or *UNSAFE (FAIL)* based on a single elevation map. That creates a hidden trap. If the smooth LOLA map says a spot stays sunlit 100% of the time, a binary tool marks it green even when the sharper LROC optical map reveals a ridge blocking the Sun for half a day.

SHADOWLINE 4.0 replaces binary Yes/No gates with *Strong Kleene three-valued logic ($K_3$)*. Every hour and every site receives one of three honest states:

- *PASS (Both Maps Agree It Is Safe):* Both LOLA (LDEM) and LROC SfS (SDEM) confirm that the Sun clears the local horizon and stays within battery and slope limits. Mission planners can rely on this window.
- *FAIL (Both Maps Confirm a Hazard):* Both maps agree the site is in darkness or exceeds safety thresholds. The landing spot or time window is rejected outright.
- *UNKNOWN / HOLD (The Maps Disagree):* One map predicts sunlight while the other predicts shadow (or a borderline eclipse sits inside the Monte Carlo elevation error band). Instead of hiding the conflict behind an average, SHADOWLINE 4.0 flags a hold. Planners then have two concrete engineering fixes: raise the solar mast until both maps agree on PASS, or task an orbiter for targeted stereo imaging of that exact azimuth.

#block(breakable: false)[
  #image("figures_v2/fig2_nasa_pgda104_ldem_sdem.png", width: 100%)
  #caption-text("2")[
    *Why Pairing Two NASA Maps Matters.* Authentic NASA GSFC PGDA Product 104 comparison (Bertone et al. 2026) showing interpolated 5 m/pixel LOLA laser altimetry (LDEM) next to LROC Narrow Angle Camera Shape-from-Shading (SDEM). Optical shading recovers crisp meter-scale ridges and crater rims inside the smooth gaps between orbital laser tracks.
  ]
]

// ============================
// SECTION 3
// ============================
= 3. Full-Year Power and Darkness Audit at Connecting Ridge (8,760 Hours)

Many published mission checks evaluate only a single summer week or step forward in 6-hour jumps to save compute time. Stepping by 6 hours can easily skip right over a 4-hour shadow or mismeasure a battery-draining blackout. To eliminate that sampling blind spot, SHADOWLINE 4.0 ingests live, SHA-256-verified NASA JPL Horizons DE440 ephemeris tables at a uniform *1-hour cadence* across an entire 365-day year (8,760 consecutive hourly checks), along with dedicated 30-day peak summer (720 h) and deep winter (720 h) stress tests.

Table 1 summarizes the full-year Connecting Ridge audit across three practical hardware heights: a *0 m ground-level deck* (small lander or surface science package), a *2 m lander deck* (standard CLPS lander or rover), and a *10 m deployable solar mast* (sustained Artemis surface power tower).

#v(4pt)
#align(center)[
  #text(size: 8.8pt, weight: "bold")[Table 1. Connecting Ridge (89.45° S, 222.69° E, h = 2.042 km) Full-Year 8,760-Hour Power & Uncertainty Audit]
]
#v(2pt)
#table(
  columns: (auto, auto, auto, auto, auto, auto, auto),
  stroke: none,
  inset: (x: 5pt, y: 5pt),
  align: (left, right, right, right, right, right, right),
  table.hline(stroke: 1.0pt + rgb("#141413")),
  [*Mast Height*], [*LOLA Sun*], [*SfS Sun (±1σ)*], [*Max Dark (L/S/K₃)*], [*K₃ PASS*], [*K₃ UNK*], [*ΔE_batt (1.5 kW)*],
  table.hline(stroke: 0.5pt + rgb("#141413")),
  [0 m (Ground)], [80.22%], [80.37% ± 0.11%], [405 / 390 / 405 h], [79.08%], [2.43%], [22.5 kWh],
  [2 m (Lander)], [84.44%], [84.65% ± 0.10%], [214 / 206 / 214 h], [83.78%], [1.53%], [12.0 kWh],
  [10 m (Tower)], [93.71%], [93.24% ± 0.07%], [134 / 135 / 138 h], [93.16%], [0.63%], [6.0 kWh],
  table.hline(stroke: 0.5pt + rgb("#AAAAAA")),
  [Summer 30 d (All)], [100.0%], [100.0%], [0 / 0 / 0 h], [100.0%], [0.00%], [0.0 kWh],
  [Winter 30 d (0 m)], [38.75%], [40.69% ± 0.62%], [156+ h winter], [36.11%], [5.28%], [38 h UNK],
  table.hline(stroke: 1.0pt + rgb("#141413")),
)

#rule-box("Engineering Rule: Why Mast Height Beats Oversized Batteries")[
  Raising the solar panels from a 2 m lander deck to a 10 m mast boosts guaranteed dual-map annual sunlight ($K_3$ PASS) from *83.78%* to *93.16%*. More importantly, it cuts the worst single unbroken blackout of the year from *214 hours (8.9 days)* down to *138 hours (5.75 days)*, and slashes the extra battery reserve needed to absorb map disagreement from *12.0 kWh* to *6.0 kWh* (assuming a 1.5 kW survival load). During deep southern winter, a ground-level 0 m package sees only 38.75% to 40.69% sunlight with 38 hours (5.28%) of direct map disagreement, proving that summer-only checks give a dangerously optimistic picture.
]

#block(breakable: false)[
  #image("figures_v2/fig3_de440_and_limb_darkening.png", width: 100%)
  #caption-text("3")[
    *Live JPL Horizons DE440 Sun-Earth Ephemeris and Partial-Sunset Physics.* Left: Hourly solar and Earth elevation tracks across the lunar South Pole derived from live SHA-256-verified DE440 ephemerides. Right: Exact limb-darkened solar disk occultation curve showing how power ramps smoothly as the 0.53-degree Sun slides behind a ridge instead of switching off like a light bulb.
  ]
]

#pagebreak()

// ============================
// SECTION 4
// ============================
= 4. Can the Lander Phone Home? Direct-to-Earth Radio Windows

Sunlight keeps a lander warm, but radio contact keeps the mission useful. Because Earth sits low on the polar horizon and wobbles through its monthly libration cycle, small changes in the antenna's minimum clearance angle (elevation mask) dramatically change how often the spacecraft can talk directly to Earth without an orbital relay.

A subtle geometric detail is often missed in simplified tools: NASA's three Deep Space Network (DSN) ground complexes (Goldstone in California, Madrid in Spain, and Canberra in Australia) sit on different sides of our 12,742 km wide planet. From the Moon, that baseline creates up to 0.95 degrees of *topocentric parallax*, meaning one Earth station can see the lander while another is blocked by the lunar horizon. Table 2 shows our 8,760-hour Direct-to-Earth (DTE) audit at Connecting Ridge.

#v(4pt)
#align(center)[
  #text(size: 8.8pt, weight: "bold")[Table 2. Full-Year 8,760-Hour Direct-to-Earth (DTE) Radio Uptime & Simultaneous Sun + Radio Windows]
]
#v(2pt)
#table(
  columns: (auto, auto, auto, auto, auto),
  stroke: none,
  inset: (x: 6pt, y: 5pt),
  align: (left, right, right, right, right),
  table.hline(stroke: 1.0pt + rgb("#141413")),
  [*Antenna Mask*], [*Earth Center Uptime*], [*DSN Parallax Range*], [*Max Radio Blackout*], [*Sun + Radio (K₃ PASS)*],
  table.hline(stroke: 0.5pt + rgb("#141413")),
  [0° Horizon Mask], [43.72%], [39.19% to 48.26%], [374.0 h (15.6 days)], [40.50%],
  [5° Operational Mask], [15.70%], [2.13% to 22.66%], [562.0 h (23.4 days)], [14.91%],
  table.hline(stroke: 1.0pt + rgb("#141413")),
)

The operational takeaway is stark. Even with an idealized 0-degree antenna horizon mask, Connecting Ridge has simultaneous sunlight and Direct-to-Earth radio contact only *40.50%* of the year, with radio blackouts lasting up to *15.6 days*. Once a realistic 5-degree ground-clutter mask is applied to avoid terrain signal bounce, simultaneous Sun and radio uptime collapses to *14.91%*, and the longest radio silence stretches to *23.4 days*. Any long-term rover or outpost on Connecting Ridge either needs autonomous fault recovery during two-week blackouts or a dedicated lunar South Pole relay satellite (such as NASA's LunaNet architecture).

#block(breakable: false)[
  #image("figures_v2/fig4_annual_k3_and_battery_trade.png", width: 100%)
  #caption-text("4")[
    *Annual $K_3$ Decision Sensitivity, DSN Parallax, and Battery Survival Trade-Off.* Compares guaranteed PASS, UNKNOWN hold, and FAIL fractions across 0 m, 2 m, and 10 m masts alongside the exact extra battery capacity (kWh at 1.5 kW) required to survive worst-case eclipse disagreements between LOLA and LROC SfS.
  ]
]

#pagebreak()

// ============================
// SECTION 5
// ============================
= 5. Zooming In to 5 Meters: Why Moving 100 Meters Changes Everything

Regional 20-meter or 240-meter maps make Connecting Ridge look like a broad, forgiving hilltop. Real 5-meter data tells a very different story. To validate SHADOWLINE 4.0 against published ground-truth surface measurements, we cross-checked our pipeline against the empirical 5 m/pixel Connecting Ridge benchmark dataset (89.439° S, 222.856° E; Coyan et al. 2025 / TerraNova Robotics 2025).

Table 3 shows what happens when a lander misses the exact ridge crest by just 100 meters (about the length of a football field), dropping 4.61 meters in elevation to the northwest.

#v(4pt)
#align(center)[
  #text(size: 8.8pt, weight: "bold")[Table 3. Empirical 5 m/px Connecting Ridge Touchdown Sensitivity (89.439° S, 222.856° E)]
]
#v(2pt)
#table(
  columns: (auto, auto, auto, auto, auto),
  stroke: none,
  inset: (x: 6pt, y: 5pt),
  align: (left, right, right, right, right),
  table.hline(stroke: 1.0pt + rgb("#141413")),
  [*Touchdown Spot*], [*2 m Mast Sun*], [*2 m Max Dark*], [*4 m Mast Sun*], [*4 m Max Dark*],
  table.hline(stroke: 0.5pt + rgb("#141413")),
  [On-Crest Target], [89.86%], [236 h (9.8 d)], [94.01%], [99 h (4.1 d)],
  [100 m West], [88.58%], [168 h (7.0 d)], [93.58%], [138 h (5.8 d)],
  [100 m Northwest (-4.61 m)], [50.38%], [473 h (19.7 d)], [75.32%], [345 h (14.4 d)],
  table.hline(stroke: 1.0pt + rgb("#141413")),
)

Landing 100 meters northwest of the crest cuts 2-meter solar illumination nearly in half (from *89.86%* down to *50.38%*) and doubles the longest continuous freeze from *9.8 days* to *19.7 days*. That single comparison proves why precision terrain-relative navigation (landing accuracy better than 50 m) is mandatory for polar ridges.

Three additional empirical 5-meter findings directly guide rover path planning:

- *Hidden Surface Roughness (+15.9%):* At a 5-meter baseline, the optical SfS map measures a root-mean-square terrain roughness of *0.277 m* (Hurst exponent $H = 0.845$), which is *15.9% rougher* than LOLA laser altimetry (*0.239 m*, $H = 0.854$). Rovers sized purely from smoothed LOLA maps underestimate suspension wear and wheel slip.
- *Exposing a False Ice Trap (20 m Artifact Refuted):* Coarser 20-meter maps flagged a Permanently Shadowed Region (PSR) just 590 meters from the ridge crest (89.4209° S, 223.5772° E). At 5-meter resolution, that spot actually receives direct sunlight (`PSR_5m = false`, shadow-persistence ratio `PRO = 0.4475`). Sending a drill rover there for ice would have wasted the entire mission.
- *Locking Onto Two Real Micro-PSRs:* Across the 9 km² survey window, true 5-meter permanently shadowed cold traps cover *0.05345 km²* (0.594% of the area), including two verified reachable targets at *89.4759° S, 223.2799° E* (1,125 m from crest, `PRO_5m = 0.3679`) and *89.4844° S, 221.4479° E* (1,432 m from crest, `PRO_5m = 0.6614`).

#block(breakable: false)[
  #image("figures_v2/fig5_empirical_5m_connecting_ridge.png", width: 100%)
  #caption-text("5")[
    *Empirical 5-Meter Connecting Ridge Ground Truth.* Left: Sunlight and maximum eclipse cliff across a 100-meter touchdown error (-4.61 m NW drop). Center: Surface roughness gap (+15.9% higher roughness revealed by LROC SfS vs. LOLA). Right: 5-meter verification refuting the false 20-meter PSR artifact at 590 m while confirming real micro-PSR ice targets at 1,125 m and 1,432 m.
  ]
]

#pagebreak()

// ============================
// SECTION 6
// ============================
= 6. How the Math and Software Work (Plain-English Walkthrough)

Every chart and table in this report comes from deterministic physics and open-source Python and browser WebGL code. Below is how each step works in plain terms, followed by the exact equation used in the solver.

== 6.1 Pole-Safe Map Coordinates (Preventing 32-Bit GPU Drift)
NASA polar maps use a South Polar Stereographic grid centered right on the South Pole ($-90^\circ$). If a browser WebGL shader uses the textbook inverse formula $\arcsin(-\cos c)$ near the pole, 32-bit floating-point rounding loses precision because $\cos c$ is almost 1. SHADOWLINE 4.0 rewrites the latitude formula using a small-angle half-sine identity so the coordinate error stays strictly below *0.22 meters* everywhere in 32-bit arithmetic:
$ phi = -pi / 2 + 2 arctan(rho / (2 R_M k_0)), quad rho = sqrt(x^2 + y^2) $
where $R_M = 1737.4\text{ km}$ is the LOLA reference sphere radius and $k_0 = 1$ (tangent at the pole, matching NASA PDS South Polar GeoTIFFs).

== 6.2 Matching the Moon's Two Coordinate Frames (Preventing a 663-Meter Shift)
Lunar maps are published in the Mean Earth/Polar Axis frame (`MOON_ME`), while JPL DE440 orbital mechanics use the Principal Axis frame (`MOON_PA`). Mixing the two frames without applying the official DE440 Euler rotation shifts every South Pole coordinate by *662.9 meters* (and *875.2 meters* at the equator), which is more than enough to drop a lander off Connecting Ridge into a 19-day blackout. SHADOWLINE 4.0 applies the exact `MOON_PA` to `MOON_ME` rotation before any ray-casting begins.

== 6.3 Tracing the 360-Degree Horizon on a Curved Moon
Because the Moon has no atmosphere to bend light, the local horizon is pure geometry. Along 720 compass directions (every $0.5^\circ$), the solver marches outward in nested steps from *5 meters* (capturing nearby rocks and ridge crests) out to *300 kilometers* (capturing distant mountain ranges). At each step distance $s$ (central angle $\alpha = s / R_M$), the terrain elevation angle seen from an observer at radius $r_"obs" = R_M + h_"ground" + h_"mast"$ is:
$ theta(s, psi) = arctan((r_"terr" cos alpha - r_"obs") / (r_"terr" sin alpha)), quad H(psi) = max_(s in (0, 300\text{ km}]) theta(s, psi) $
Subtracting the lunar curvature term automatically accounts for distant mountains dropping below the spherical horizon.

== 6.4 Partial Sunsets and Solar Limb Darkening
The Sun is not a pinpoint star; at the Moon's distance it spans *0.53 degrees* across the sky, and its outer edge (limb) is dimmer than its bright center (linear limb-darkening coefficient $u = 0.6$). When a ridge slices partway across the Sun, SHADOWLINE 4.0 integrates the exact visible fraction of the limb-darkened solar disk using a closed-form analytic solution (verified against high-order numerical quadrature to a residual of $1.10 times 10^(-14)$), plus a 2D sloped-horizon solver when the ridge tilts diagonally across the Sun.

== 6.5 Honest Data Provenance & Software Verification
Good science separates measured data from synthetic tests. In SHADOWLINE 4.0:
- *Live Measured & Empirical Inputs:* All 8,760-hour annual and 720-hour seasonal Sun/Earth ephemerides are live SHA-256-verified NASA JPL Horizons DE440 downloads (`s1: 3d7e4ee3`, `s2: db8b268f`, `e1: 3f70a48d`, `e2: 10c1ccb7`). All 5-meter Connecting Ridge touchdown, roughness, and PSR numbers come directly from the published empirical 5 m dataset (Coyan et al. 2025 / TerraNova Robotics 2025). All orbital imagery is public-domain NASA GSFC (SVS 5013 and PGDA 104).
- *Automated Unit Verification:* Every geometric formula, spherical horizon dip, azimuth convergence check, and Kleene $K_3$ logic transition is locked behind an automated `pytest` verification suite (`scripts/test_scientific_pipeline.py`), which passes 4/4 deterministic physics gates on every code update.
- *AI Tool Disclosure:* In full compliance with NASA Space Apps Challenge 2026 rules, generative AI assistants were used for literature organization, TypeScript/WebGL scaffolding, and typesetting layout. Every physical equation, ephemeris download, and empirical dataset value was independently verified in Python against primary NASA PDS and JPL Horizons references.

#pagebreak()

// ============================
// SECTION 7
// ============================
= 7. Mission Planner Go / Hold / No-Go Decision Checklist

Before approving a lunar South Pole landing site or rover traverse, mission directors can run five plain-language checks directly inside the SHADOWLINE 4.0 browser studio (partofcosmos-site.github.io/shadowline-v4):

1. *Dual-Map Agreement ($K_3$ Gate):* Confirm that both LOLA (PGDA 78) and LROC SfS (PGDA 104) agree on *PASS* across the primary mission window. Any *UNKNOWN* flag triggers either a mast-height upgrade or an orbital stereo recon request.
2. *Mast-Height Recovery Margin:* Verify that the lander's solar array height (2 m for short CLPS missions, 6 m to 10 m for sustained stations) keeps the worst single continuous eclipse strictly inside the spacecraft's lithium-ion battery survival limit plus the map-disagreement margin ($\Delta E_"batt"$).
3. *100-Meter Touchdown Sensitivity Buffer:* Check illumination not only at the bullseye target, but across the entire 100-meter 3-sigma landing ellipse. As Table 3 proves, drifting 100 m off a polar crest can double the longest freeze.
4. *DSN Parallax & Radio Overlap:* Evaluate Direct-to-Earth contact with a realistic 5-degree antenna mask across Goldstone, Madrid, and Canberra, and verify that autonomous fault recovery covers any multi-day radio silence.
5. *5-Meter Ice-Target Verification:* Before committing a drill rover to a nearby Permanently Shadowed Region, confirm `PSR_5m = true` at 5-meter resolution so the rover never drives into a sunlit 20-meter map artifact.

#rule-box("Bottom-Line Recommendation for Connecting Ridge (89.45° S, 222.69° E)")[
  *VERDICT: CONDITIONAL GO WITH ELEVATED MAST AND PRECISION LANDING.* Connecting Ridge delivers exceptional high-latitude solar power (83.78% guaranteed annual sunlight at 2 m, rising to *93.16%* at 10 m), with verified micro-PSR water-ice targets 1.1 to 1.4 km away. However, it is *not* safe for a low-deck lander with wide landing scatter or no relay plan: a 100 m northwest miss cuts sunlight to 50.38% (473 h freeze), and realistic 5-degree Direct-to-Earth radio contact drops to 14.91% (up to 23.4 days silent). Deploying a 6 m to 10 m solar mast, terrain-relative navigation (< 50 m accuracy), and LunaNet relay support turns Connecting Ridge into a high-uptime polar power hub.
]

// ============================
// REFERENCES
// ============================
= References and Primary NASA Data Sources

#set text(size: 8.8pt)
#set par(leading: 0.58em, spacing: 0.45em, hanging-indent: 1.4em)

1. Barker, M. K., Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Head, J. W. (2021). Improved LOLA elevation maps for South Pole landing sites: Error estimates and their impact on illumination conditions. *Planetary and Space Science*, 203, 105119. NASA GSFC PGDA Product 78 (`https://pgda.gsfc.nasa.gov/products/78`).
2. Bertone, S., Barker, M. K., Mazarico, E., et al. (2026). High-resolution Lunar South Pole digital elevation models from LROC NAC Shape-from-Shading. *The Planetary Science Journal* (DOI: 10.3847/PSJ/ae5b70). NASA GSFC PGDA Product 104 (`https://pgda.gsfc.nasa.gov/products/104`) and Zenodo archive (`https://doi.org/10.5281/zenodo.17954508`, 14 files, 24.74 GiB).
3. Coyan, J., et al. / TerraNova Robotics (2025). Empirical 5 m/pixel Connecting Ridge illumination, surface roughness, and micro-PSR verification dataset (89.439° S, 222.856° E).
4. Gläser, P., Oberst, J., Neumann, G. A., Mazarico, E., Speyerer, E. J., & Robinson, M. S. (2018). Illumination conditions at the lunar poles: Implications for future exploration. *Planetary and Space Science*, 162, 170-178.
5. Mazarico, E., Neumann, G. A., Smith, D. E., Zuber, M. T., & Torrence, M. H. (2011). Illumination conditions of the lunar polar regions using LOLA topography. *Icarus*, 211(2), 1066-1081.
6. NASA Artemis III Science Definition Team (2020). *Artemis III Science Definition Report* (NASA/SP-20205009602), and NASA October 2024 Artemis III Candidate Landing Regions Update.
7. NASA Goddard Space Flight Center Scientific Visualization Studio (SVS 5013). *Artemis III Candidate Landing Regions* (`https://svs.gsfc.nasa.gov/5013/`).
8. NASA Jet Propulsion Laboratory (JPL) Horizons On-Line Ephemeris System, DE440/DE441 Planetary and Lunar Ephemerides (`https://ssd.jpl.nasa.gov/horizons/`).
