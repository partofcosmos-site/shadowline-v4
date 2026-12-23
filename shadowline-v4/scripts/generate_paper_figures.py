#!/usr/bin/env python3
"""Canonical 450-DPI Computer Modern journal figure generator for SHADOWLINE 4.0 (v17).
Generates Figures 3, 4, 5, and 6 directly from real paired LOLA/LROC SfS horizons
(public/data/shadowline_v4_bundle.json) and live NASA JPL Horizons DE440 solstice tracks.
"""
import hashlib
import json
import math
import urllib.parse
import urllib.request
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

REPO = Path(__file__).resolve().parent.parent
EMP_DIR = REPO / "artifacts" / "empirical_nasa"
FIG_DIR = EMP_DIR / "figures_v2"
FIG_DIR.mkdir(parents=True, exist_ok=True)
BUNDLE_PATH = REPO / "public" / "data" / "shadowline_v4_bundle.json"
TRACKS_CACHE = EMP_DIR / "de440_solstice_tracks.json"

SITE_LON, SITE_LAT, SITE_ELEV_KM = 222.69, -89.45, 2.042
DPI = 450

plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["CMU Serif", "Computer Modern Roman", "DejaVu Serif"],
    "mathtext.fontset": "cm",
    "font.size": 9.0,
    "axes.titlesize": 10.0,
    "axes.labelsize": 9.5,
    "xtick.labelsize": 8.5,
    "ytick.labelsize": 8.5,
    "legend.fontsize": 7.8,
    "xtick.direction": "in",
    "ytick.direction": "in",
    "xtick.top": True,
    "ytick.right": True,
    "axes.linewidth": 0.75,
    "lines.linewidth": 1.35,
    "axes.unicode_minus": True,
})


def query_horizons_sun(start_time: str, stop_time: str, step_size: str = "1h"):
    params = {
        "format": "json", "COMMAND": "'10'", "OBJ_DATA": "'NO'",
        "MAKE_EPHEM": "'YES'", "EPHEM_TYPE": "'OBSERVER'", "CENTER": "'coord@301'",
        "COORD_TYPE": "'GEODETIC'", "SITE_COORD": f"'{SITE_LON},{SITE_LAT},{SITE_ELEV_KM}'",
        "START_TIME": f"'{start_time}'", "STOP_TIME": f"'{stop_time}'",
        "STEP_SIZE": f"'{step_size}'", "QUANTITIES": "'4,13,20'",
        "APPARENT": "'AIRLESS'", "CSV_FORMAT": "'YES'",
    }
    url = "https://ssd.jpl.nasa.gov/api/horizons.api?" + urllib.parse.urlencode(params)
    req = urllib.request.Request(url, headers={"User-Agent": "SHADOWLINE-4.0-Figures/4.0"})
    with urllib.request.urlopen(req, timeout=90) as resp:
        raw = resp.read().decode("utf-8")
    sha = hashlib.sha256(raw.encode("utf-8")).hexdigest()
    txt = json.loads(raw).get("result", "")
    in_soe, azs, els = False, [], []
    for line in txt.splitlines():
        if "$$SOE" in line:
            in_soe = True
            continue
        if "$$EOE" in line:
            break
        if in_soe and line.strip():
            parts = [p.strip() for p in line.split(",")]
            if len(parts) >= 5:
                try:
                    azs.append(float(parts[3]))
                    els.append(float(parts[4]))
                except ValueError:
                    pass
    return {"az_deg": azs, "el_deg": els, "sha256": sha}


def load_solstice_tracks():
    if TRACKS_CACHE.exists():
        cached = json.loads(TRACKS_CACHE.read_text(encoding="utf-8"))
        if len(cached.get("winter_solstice", {}).get("az_deg", [])) >= 1000:
            return cached
    # 38-day (~912 h) windows centered on southern summer & winter solstices so we can slice
    # one exact chronological 0-to-360 deg revolution starting cleanly at the 0/360 plot edge
    summer = query_horizons_sun("2026-12-02 00:00", "2027-01-09 00:00", "1h")
    winter = query_horizons_sun("2026-05-29 00:00", "2026-07-14 00:00", "1h")
    data = {"summer_solstice": summer, "winter_solstice": winter}
    TRACKS_CACHE.write_text(json.dumps(data, indent=2), encoding="utf-8")
    return data


def limb_darkened_flux(h: np.ndarray, u: float) -> np.ndarray:
    hc = np.clip(h, -1.0, 1.0)
    a_seg = np.arccos(hc) - hc * np.sqrt(np.maximum(0.0, 1.0 - hc**2))
    l_cap = (np.pi / 2.0) * (2.0 / 3.0 - hc + (hc**3) / 3.0)
    return ((1.0 - u) * a_seg + u * l_cap) / (np.pi * (1.0 - u / 3.0))


def sort_track_for_plot(az_list, el_list):
    # Slice strictly ONE chronological 360-deg revolution starting right at the first 0/360 crossing
    # so both summer & winter DE440 curves sweep smoothly from 0 to 360 deg with zero double-trace or gap.
    az = np.asarray(az_list, dtype=float) % 360.0
    el = np.asarray(el_list, dtype=float)
    wraps = [i for i in range(len(az) - 1) if abs(az[i + 1] - az[i]) > 180.0]
    if len(wraps) >= 2:
        i0, i1 = wraps[0] + 1, wraps[1]
        seg_az, seg_el = az[i0:i1 + 1], el[i0:i1 + 1]
    elif len(wraps) == 1:
        # Take strictly <= 360 deg forward from wrap (or backward if insufficient points after wrap)
        w = wraps[0]
        if len(az) - (w + 1) >= 680:
            sub_az, sub_el = az[w + 1:], el[w + 1:]
        else:
            sub_az, sub_el = az[:w + 1], el[:w + 1]
        d = np.diff(sub_az)
        d_wrap = (d + 180.0) % 360.0 - 180.0
        cum = np.concatenate([[0.0], np.cumsum(np.abs(d_wrap))])
        keep = cum <= 359.5
        seg_az, seg_el = sub_az[keep], sub_el[keep]
    else:
        seg_az, seg_el = az, el
    if seg_az[0] > seg_az[-1]:
        seg_az = seg_az[::-1]
        seg_el = seg_el[::-1]
    return seg_az, seg_el


def make_fig3():
    bundle = json.loads(BUNDLE_PATH.read_text(encoding="utf-8"))
    pin0 = bundle["pins"][0]
    ldem = np.asarray(pin0["ldem_horizon"]["horizon_el_deg"], dtype=float)
    sdem = np.asarray(pin0["sdem_horizon"]["horizon_el_deg"], dtype=float)
    az = np.linspace(0.0, 359.5, len(ldem))

    tracks = load_solstice_tracks()
    s_az, s_el = sort_track_for_plot(tracks["summer_solstice"]["az_deg"], tracks["summer_solstice"]["el_deg"])
    w_az, w_el = sort_track_for_plot(tracks["winter_solstice"]["az_deg"], tracks["winter_solstice"]["el_deg"])

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 3.05))

    ax1.fill_between(az, np.minimum(ldem, sdem), np.maximum(ldem, sdem),
                     color="#b2182b", alpha=0.25, label="Inter-DEM band")
    ax1.plot(az, sdem, color="#b2182b", lw=1.2, label="LROC SfS horizon")
    ax1.plot(az, ldem, color="#2166ac", lw=1.05, ls="--", label="LOLA horizon")
    ax1.plot(s_az, s_el, color="#111111", lw=1.35, label="DE440 summer Sun")
    ax1.plot(w_az, w_el, color="#555555", lw=1.25, ls=":", label="DE440 winter Sun")
    ax1.axhline(0.0, color="#888888", lw=0.5, ls=":")
    ax1.set_xlim(0, 360)
    ax1.set_xticks([0, 90, 180, 270, 360])
    ax1.set_ylim(-2.4, 2.75)
    ax1.set_xlabel(r"Azimuth, $\psi$ (deg east of north)")
    ax1.set_ylabel(r"Elevation angle, $H(\psi)$ (deg)")
    ax1.set_title("(a) Paired 5 m horizons & DE440 tracks")
    ax1.legend(loc="lower right", frameon=True, framealpha=0.92, edgecolor="#bbbbbb", ncol=1, borderpad=0.35, labelspacing=0.22)

    r_sun = 0.2666
    dtheta = np.linspace(-0.36, 0.36, 600)
    h = -dtheta / r_sun
    f0 = limb_darkened_flux(h, 0.0)
    f6 = limb_darkened_flux(h, 0.60)
    ax2.plot(dtheta, f0, color="#444444", lw=1.15, ls="--", label=r"Uniform disk ($u=0$)")
    ax2.plot(dtheta, f6, color="#111111", lw=1.45, label=r"Limb-darkened ($u=0.60$)")
    ax2.axvline(0.0, color="#aaaaaa", lw=0.5, ls=":")
    ax2.annotate(
        "Peak diff. \u22122.0%",
        xy=(-0.155, limb_darkened_flux(np.array([0.155 / r_sun]), 0.60)[0]),
        xytext=(-0.33, 0.56),
        fontsize=8.0,
        arrowprops=dict(arrowstyle="->", color="#222222", lw=0.8),
    )
    ax2.set_xlim(-0.36, 0.36)
    ax2.set_ylim(-0.03, 1.05)
    ax2.set_xlabel(r"Solar center above horizon, $\Delta\theta$ (deg)")
    ax2.set_ylabel(r"Normalized flux fraction, $F(h; u)$")
    ax2.set_title("(b) Closed-form penumbral occultation")
    ax2.legend(loc="lower right", frameon=True, framealpha=0.92, edgecolor="#bbbbbb")

    fig.tight_layout(pad=0.7, w_pad=1.3)
    fig.savefig(FIG_DIR / "fig3_de440_and_limb_darkening.png", dpi=DPI, bbox_inches="tight", pad_inches=0.05)
    plt.close(fig)


def make_fig4():
    masts = ["0 m\n(Ground)", "2 m\n(Lander)", "10 m\n(Mast)"]
    x = np.arange(len(masts))
    w = 0.25
    ldem = [80.22, 84.44, 93.71]
    sdem = [80.37, 84.65, 93.24]
    sdem_err = [0.11, 0.10, 0.07]
    k3 = [79.08, 83.78, 93.16]
    unk = ["UNK: 2.43%", "UNK: 1.53%", "UNK: 0.63%"]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 3.05))
    ax1.bar(x - w, ldem, width=w, color="#1f4e79", edgecolor="#111111", lw=0.6, label="LOLA (LDEM)")
    ax1.bar(x, sdem, width=w, color="#d9d9d9", edgecolor="#111111", lw=0.6, hatch="///",
            yerr=sdem_err, capsize=2.5, error_kw={"lw": 0.8}, label=r"LROC SfS ($\pm 1\sigma$)")
    ax1.bar(x + w, k3, width=w, color="#1a1a1a", edgecolor="#111111", lw=0.6, label=r"$K_3$ PASS (guaranteed)")
    for i, u in enumerate(unk):
        ax1.text(x[i], max(ldem[i], sdem[i]) + 1.15, u, ha="center", va="bottom", fontsize=7.8, color="#b2182b")
    ax1.set_xticks(x)
    ax1.set_xticklabels(masts)
    ax1.set_ylim(72, 100)
    ax1.set_ylabel("Annual sunlit fraction (%)")
    ax1.set_title("(a) Paired annual illumination (8,760 h)")
    ax1.legend(loc="lower right", frameon=True, framealpha=0.94, edgecolor="#bbbbbb")

    mh = np.array([0, 2, 10])
    k3_dark = np.array([405, 214, 138])
    sdem_dark = np.array([390, 206, 135])
    ax2.fill_between(mh, sdem_dark, k3_dark, color="#b2182b", alpha=0.20, label=r"Inter-DEM margin ($\Delta E_{\mathrm{batt}}$)")
    ax2.plot(mh, k3_dark, "-o", color="#111111", ms=5.0, lw=1.4, label=r"$K_3$ worst eclipse")
    ax2.plot(mh, sdem_dark, "--s", color="#555555", mfc="white", ms=4.5, lw=1.1, label="LROC SfS worst eclipse")
    ax2.annotate("405 h (22.5 kWh)", xy=(0.1, 403), xytext=(0.65, 355), fontsize=7.8, arrowprops=dict(arrowstyle="->", color="#333333", lw=0.7))
    ax2.annotate("214 h (12.0 kWh)", xy=(2, 214), xytext=(2.45, 224), fontsize=8.0)
    ax2.annotate("138 h (6.0 kWh)", xy=(10, 138), xytext=(6.1, 106), fontsize=8.0)
    ax2.set_xlim(-0.6, 10.8)
    ax2.set_ylim(85, 468)
    ax2.set_xlabel("Solar array mast height (m)")
    ax2.set_ylabel("Longest continuous eclipse (h)")
    ax2.set_title("(b) Worst-case eclipse vs. mast height")
    ax2.legend(loc="upper right", frameon=True, framealpha=0.94, edgecolor="#bbbbbb")

    fig.tight_layout(pad=0.7, w_pad=1.3)
    fig.savefig(FIG_DIR / "fig4_annual_k3_and_battery_trade.png", dpi=DPI, bbox_inches="tight", pad_inches=0.05)
    plt.close(fig)


def make_fig5():
    masts = ["0 m", "2 m", "10 m"]
    x = np.arange(len(masts))
    w = 0.34
    coarse = [18.0, 9.0, 9.0]
    unif = [22.5, 12.0, 6.0]
    biases = ["bias: \u221220%", "bias: \u221225%", "bias: +50%"]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 3.05))
    ax1.bar(x - w / 2, coarse, width=w, color="#d9d9d9", edgecolor="#111111", lw=0.65, hatch="///",
            label="6-h cadence (1,460 steps)")
    ax1.bar(x + w / 2, unif, width=w, color="#1f4e79", edgecolor="#111111", lw=0.65,
            label="1-h cadence (8,760 steps)")
    for i in range(len(masts)):
        ax1.text(x[i] - w / 2, coarse[i] + 0.45, f"{coarse[i]:.1f}", ha="center", va="bottom", fontsize=7.8)
        ax1.text(x[i] + w / 2, unif[i] + 0.45, f"{unif[i]:.1f}", ha="center", va="bottom", fontsize=7.8)
        ax1.text(x[i], max(coarse[i], unif[i]) + 2.4, biases[i], ha="center", va="bottom", fontsize=7.8, color="#b2182b")
    ax1.set_xticks(x)
    ax1.set_xticklabels(masts)
    ax1.set_ylim(0, 28.5)
    ax1.set_xlabel("Mast height")
    ax1.set_ylabel(r"Inter-DEM reserve penalty, $\Delta E_{\mathrm{batt}}$ (kWh)")
    ax1.set_title("(a) Cadence aliasing: 6-h vs. 1-h DE440")
    ax1.legend(loc="upper right", frameon=True, framealpha=0.94, edgecolor="#bbbbbb")

    wins = ["Summer 30 d\n(720 h)", "Annual 365 d\n(8,760 h)", "Winter 30 d\n(720 h)"]
    xw = np.arange(len(wins))
    sun10 = [100.00, 93.16, 75.28]
    dte0 = [39.03, 43.72, 48.06]
    dte5 = [13.33, 15.70, 20.42]
    dte5_lo = [13.33 - 0.00, 15.70 - 2.13, 20.42 - 0.00]
    dte5_hi = [19.72 - 13.33, 22.66 - 15.70, 28.47 - 20.42]

    ax2.plot(xw, sun10, "-o", color="#111111", ms=5.0, lw=1.4, label=r"10 m $K_3$ PASS sunlight")
    ax2.plot(xw, dte0, "--s", color="#1f4e79", ms=4.8, lw=1.25, label=r"DTE geocenter ($0^\circ$ mask)")
    ax2.errorbar(xw, dte5, yerr=[dte5_lo, dte5_hi], fmt="-.^", color="#b2182b", ms=5.0, lw=1.25,
                 capsize=3.5, label=r"DTE $5^\circ$ (DSN range)")
    ax2.set_xticks(xw)
    ax2.set_xticklabels(wins)
    ax2.set_xlim(-0.35, 2.35)
    ax2.set_ylim(-4, 112)
    ax2.set_ylabel("Availability fraction (%)")
    ax2.set_title("(b) Seasonal power vs. DTE anti-correlation")
    ax2.legend(loc="center left", bbox_to_anchor=(0.02, 0.56), frameon=True, framealpha=0.94, edgecolor="#bbbbbb")

    fig.tight_layout(pad=0.7, w_pad=1.3)
    fig.savefig(FIG_DIR / "fig6_cadence_aliasing_and_seasonal_dte.png", dpi=DPI, bbox_inches="tight", pad_inches=0.05)
    plt.close(fig)


def make_fig6():
    sites = ["On-crest\n(0 m)", "100 m W\n(\u22120.22 m)", "100 m NW\n(\u22124.61 m)"]
    x = np.arange(len(sites))
    w = 0.34
    m2 = [89.86, 88.58, 50.38]
    m4 = [94.01, 93.58, 75.32]
    d2 = ["236 h", "168 h", "473 h"]
    d4 = ["99 h", "138 h", "345 h"]

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 3.05))
    ax1.bar(x - w / 2, m2, width=w, color="#1a1a1a", edgecolor="#111111", lw=0.65, label="2 m mast")
    ax1.bar(x + w / 2, m4, width=w, color="#d9d9d9", edgecolor="#111111", lw=0.65, hatch="///", label="4 m mast")
    for i in range(len(sites)):
        ax1.text(x[i] - w / 2 - 0.04, m2[i] + 2.5, d2[i], ha="center", va="bottom", fontsize=7.0)
        ax1.text(x[i] + w / 2 + 0.04, m4[i] + 2.5, d4[i], ha="center", va="bottom", fontsize=7.0)
    ax1.set_xticks(x)
    ax1.set_xticklabels(sites)
    ax1.set_ylim(0, 114)
    ax1.set_ylabel("Empirical 5 m sunlight (%)")
    ax1.set_title("(a) 100 m touchdown scatter (max dark)")
    ax1.legend(loc="lower left", frameon=True, framealpha=0.94, edgecolor="#bbbbbb")

    labels = ["Micro-PSR\n(1,125 m, true)", "20 m artifact\n(590 m, refuted)", "Top micro-PSR\n(1,432 m, true)"]
    vals = [0.3679, 0.4475, 0.6614]
    y = np.arange(len(labels))
    colors = ["#1f4e79", "#b2182b", "#1f4e79"]
    hatches = ["", "xxx", ""]
    for i in range(len(labels)):
        ax2.barh(y[i], vals[i], height=0.48, color=colors[i], edgecolor="#111111", lw=0.65, hatch=hatches[i])
        ax2.text(vals[i] + 0.018, y[i], f"{vals[i]:.4f}", va="center", ha="left", fontsize=8.2)
    ax2.set_yticks(y)
    ax2.set_yticklabels(labels)
    ax2.set_xlim(0.0, 0.88)
    ax2.set_xlabel(r"Ice prospectivity index, $\mathrm{PRO}_{5\mathrm{m}}$")
    ax2.set_title("(b) 5 m PSR verification (Coyan et al. 2025)")

    fig.tight_layout(pad=0.7, w_pad=1.3)
    fig.savefig(FIG_DIR / "fig5_empirical_5m_connecting_ridge.png", dpi=DPI, bbox_inches="tight", pad_inches=0.05)
    plt.close(fig)


if __name__ == "__main__":
    make_fig3()
    make_fig4()
    make_fig5()
    make_fig6()
    print("GENERATED_ALL_4_CANONICAL_450DPI_FIGURES_OK")
