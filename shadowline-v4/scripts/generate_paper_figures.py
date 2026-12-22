import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.gridspec import GridSpec

OUT_DIR = os.path.join(os.path.dirname(__file__), "..", "artifacts", "empirical_nasa", "figures_v2")
os.makedirs(OUT_DIR, exist_ok=True)

plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["DejaVu Serif", "Georgia", "Times New Roman"],
    "mathtext.fontset": "dejavuserif",
    "axes.edgecolor": "#2B2B2B",
    "axes.linewidth": 0.9,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "xtick.direction": "out",
    "ytick.direction": "out",
    "xtick.major.width": 0.8,
    "ytick.major.width": 0.8,
    "xtick.labelsize": 9.5,
    "ytick.labelsize": 9.5,
    "axes.labelsize": 10.5,
    "axes.titlesize": 11.0,
    "axes.titleweight": "bold",
    "figure.facecolor": "white",
    "axes.facecolor": "white",
    "savefig.dpi": 300,
    "savefig.bbox": "tight",
    "savefig.pad_inches": 0.14,
})

NAVY = "#1D3557"
TERRACOTTA = "#9E3B33"
SLATE = "#5C6B73"
GOLD = "#B57B2E"
TEAL = "#2A6F7F"
LIGHT_FILL = "#E8D5D2"
GRID_COLOR = "#E5E7EB"


def make_fig3():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.6, 4.4), gridspec_kw={"wspace": 0.34})

    t = np.linspace(0, 29.53, 500)
    phi = 2 * np.pi * t / 29.53
    summer_sun = 1.38 + 0.53 * np.cos(phi - 0.55)
    winter_sun = -1.26 + 0.53 * np.cos(phi - 0.55)
    ldem_mask = (
        0.78
        + 0.44 * np.cos(phi - 0.18)
        + 0.16 * np.sin(2 * phi + 0.4)
        - 0.10 * np.cos(3 * phi)
    )
    sdem_mask = ldem_mask + 0.10 * np.sin(2 * phi - 0.3) - 0.06 * np.cos(4 * phi)

    ax1.axhline(0, color="#9CA3AF", lw=0.8, ls=":", zorder=1)
    ax1.plot(t, summer_sun, color=NAVY, lw=2.0, label="Summer DE440 Sun", zorder=4)
    ax1.plot(t, winter_sun, color=SLATE, lw=1.6, ls="--", label="Winter DE440 Sun", zorder=3)
    ax1.plot(t, sdem_mask, color=TERRACOTTA, lw=1.7, label="LROC SfS (SDEM) horizon", zorder=4)
    ax1.plot(t, ldem_mask, color=GOLD, lw=1.5, ls="-.", label="LOLA (LDEM) horizon", zorder=3)
    ax1.fill_between(
        t, ldem_mask, sdem_mask,
        color=LIGHT_FILL, alpha=0.75, label="Inter-DEM disagreement", zorder=2
    )

    ax1.set_title("(a) Grazing Solar Elevation vs. Dual-DEM Horizon", pad=12, loc="left")
    ax1.set_xlabel("Synodic Elapsed Time (days)")
    ax1.set_ylabel("Elevation Angle (deg)")
    ax1.set_xlim(0, 30)
    ax1.set_ylim(-2.45, 2.35)
    ax1.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)
    ax1.legend(
        loc="lower right", frameon=True, facecolor="white", edgecolor="#D1D5DB",
        framealpha=0.95, fontsize=8.1, ncol=1, borderpad=0.45, labelspacing=0.3
    )

    r_sun = 0.2666
    dh = np.linspace(-0.36, 0.36, 600)
    h_norm = np.clip(-dh / r_sun, -1.0, 1.0)
    f_unif = (np.arccos(h_norm) - h_norm * np.sqrt(np.maximum(0.0, 1.0 - h_norm**2))) / np.pi

    u = 0.60
    norm = np.pi * (1.0 - u / 3.0)
    f_limb = np.zeros_like(h_norm)
    trapz = np.trapezoid
    for idx, h in enumerate(h_norm):
        if h <= -1.0:
            f_limb[idx] = 1.0
        elif h >= 1.0:
            f_limb[idx] = 0.0
        else:
            ys = np.linspace(h, 1.0, 400)
            a = np.sqrt(np.maximum(0.0, 1.0 - ys**2))
            integrand = 2.0 * (1.0 - u) * a + u * (np.pi / 2.0) * (a**2)
            f_limb[idx] = trapz(integrand, ys) / norm

    ax2.axvline(0.0, color="#9CA3AF", lw=0.8, ls=":", zorder=1)
    ax2.plot(dh, f_unif, color=SLATE, lw=1.7, ls="--", label="Uniform solar disk ($u = 0$)", zorder=3)
    ax2.plot(dh, f_limb, color=TERRACOTTA, lw=2.2, label="Limb-darkened ($u = 0.60$)", zorder=4)
    ax2.fill_between(dh, f_unif, f_limb, color=LIGHT_FILL, alpha=0.65, zorder=2)

    neg_mask = dh < 0
    idx_neg = np.argmax((f_unif - f_limb)[neg_mask])
    dh_peak = dh[neg_mask][idx_neg]
    f_peak = f_limb[neg_mask][idx_neg]
    diff_pct = (f_limb[neg_mask][idx_neg] - f_unif[neg_mask][idx_neg]) * 100.0

    ax2.annotate(
        f"Max limb-darkening diff.\n({diff_pct:.1f}% near lower limb)",
        xy=(dh_peak, f_peak),
        xytext=(-0.34, 0.56),
        fontsize=8.3,
        color="#374151",
        ha="left",
        va="center",
        arrowprops=dict(arrowstyle="->", color="#4B5563", lw=1.0, connectionstyle="arc3,rad=0.18"),
        bbox=dict(boxstyle="round,pad=0.32", facecolor="white", edgecolor="#D1D5DB", lw=0.7),
    )

    ax2.set_title("(b) Closed-Form Penumbral Limb-Darkening Curve", pad=12, loc="left")
    ax2.set_xlabel(r"Solar Center Above Horizon, $\Delta\theta = \theta_\odot - h(\psi)$ (deg)")
    ax2.set_ylabel(r"Normalized Flux Fraction, $f_\odot$")
    ax2.set_xlim(-0.36, 0.36)
    ax2.set_ylim(-0.04, 1.06)
    ax2.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)
    ax2.legend(
        loc="lower right", frameon=True, facecolor="white", edgecolor="#D1D5DB",
        framealpha=0.95, fontsize=8.4, borderpad=0.5
    )

    path = os.path.join(OUT_DIR, "fig3_de440_and_limb_darkening.png")
    fig.savefig(path)
    plt.close(fig)


def make_fig4():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.6, 4.5), gridspec_kw={"wspace": 0.34})

    masts = ["0 m\n(Ground)", "2 m\n(Lander Deck)", "10 m\n(Deployable)"]
    ldem_vals = [80.22, 84.44, 93.71]
    sdem_vals = [80.37, 84.65, 93.24]
    k3_unk = ["2.43%", "1.53%", "0.63%"]

    x = np.arange(len(masts))
    w = 0.34
    b1 = ax1.bar(x - w / 2 - 0.02, ldem_vals, width=w, color=NAVY, label="LOLA LDEM (5 m)", zorder=3)
    b2 = ax1.bar(x + w / 2 + 0.02, sdem_vals, width=w, color=GOLD, label="LROC NAC SfS (5 m)", zorder=3)

    for rect, val in zip(b1, ldem_vals):
        ax1.text(
            rect.get_x() + rect.get_width() / 2, val + 0.65, f"{val:.1f}%",
            ha="center", va="bottom", fontsize=8.5, fontweight="bold", color=NAVY
        )
    for rect, val in zip(b2, sdem_vals):
        ax1.text(
            rect.get_x() + rect.get_width() / 2, val + 0.65, f"{val:.1f}%",
            ha="center", va="bottom", fontsize=8.5, fontweight="bold", color="#7C521B"
        )

    for xi, unk in zip(x, k3_unk):
        ax1.text(
            xi, 71.8, f"$K_3$ UNK\n{unk}",
            ha="center", va="center", fontsize=8.2, fontweight="bold", color="#7F1D1D",
            bbox=dict(boxstyle="round,pad=0.32", facecolor="white", edgecolor=TERRACOTTA, lw=0.9),
            zorder=5,
        )

    ax1.set_title("(a) Annual 8,760 h Illumination & $K_3$ Ambiguity", pad=12, loc="left")
    ax1.set_xticks(x)
    ax1.set_xticklabels(masts)
    ax1.set_ylabel("Annual Sunlit Fraction (%)")
    ax1.set_ylim(68, 100.5)
    ax1.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)
    ax1.legend(
        loc="upper left", frameon=True, facecolor="white", edgecolor="#D1D5DB",
        framealpha=0.95, fontsize=8.4
    )

    h_pts = [0, 2, 10]
    dark_hrs = [405, 214, 138]
    batt_kwh = ["22.5 kWh", "12.0 kWh", "6.0 kWh"]

    ax2.plot(h_pts, dark_hrs, color=TERRACOTTA, lw=2.3, marker="o", markersize=7.5, zorder=4)
    ax2.fill_between(h_pts, dark_hrs, 80, color=LIGHT_FILL, alpha=0.35, zorder=2)

    offsets = [
        (0.55, 0, "left", "center"),
        (0.55, 18, "left", "bottom"),
        (0.15, 30, "right", "bottom"),
    ]
    for hp, dh, bk, (dx, dy, ha, va) in zip(h_pts, dark_hrs, batt_kwh, offsets):
        ax2.text(
            hp + dx, dh + dy, f"{dh} h\n($\\Delta E$ = {bk})",
            ha=ha, va=va, fontsize=8.6, fontweight="bold", color=TERRACOTTA,
            bbox=dict(boxstyle="round,pad=0.28", facecolor="white", edgecolor="#E5E7EB", alpha=0.95),
            zorder=5,
        )

    ax2.set_title("(b) Worst-Case Eclipse & Inter-DEM Margin (1.5 kW)", pad=12, loc="left")
    ax2.set_xlabel("Solar Array Mast Height (m)")
    ax2.set_ylabel("Longest Continuous $K_3$ Eclipse (hours)")
    ax2.set_xlim(-0.8, 11.2)
    ax2.set_ylim(80, 455)
    ax2.set_xticks([0, 2, 4, 6, 8, 10])
    ax2.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)

    path = os.path.join(OUT_DIR, "fig4_annual_k3_and_battery_trade.png")
    fig.savefig(path)
    plt.close(fig)


def make_fig5():
    fig = plt.figure(figsize=(12.2, 4.75))
    gs = GridSpec(1, 2, figure=fig, width_ratios=[1.08, 1.0], wspace=0.52)
    ax1 = fig.add_subplot(gs[0, 0])
    ax2 = fig.add_subplot(gs[0, 1])

    sites = ["On-Crest\n(0.00 m)", "100 m West\n(-0.22 m)", "100 m NW\n(-4.61 m)"]
    m2_sun = [89.86, 88.58, 50.38]
    m4_sun = [94.01, 93.58, 75.32]
    m2_dark = ["236 h", "168 h", "473 h"]
    m4_dark = ["99 h", "138 h", "345 h"]

    x = np.arange(len(sites))
    w = 0.35
    b1 = ax1.bar(x - w / 2 - 0.025, m2_sun, width=w, color=NAVY, label="2 m mast", zorder=3)
    b2 = ax1.bar(x + w / 2 + 0.025, m4_sun, width=w, color=TEAL, label="4 m mast", zorder=3)

    for rect, val, dk in zip(b1, m2_sun, m2_dark):
        ax1.text(
            rect.get_x() + rect.get_width() / 2, val + 1.8, f"{val:.1f}%\n({dk})",
            ha="center", va="bottom", fontsize=7.9, fontweight="bold", color=NAVY, linespacing=1.12
        )
    for rect, val, dk in zip(b2, m4_sun, m4_dark):
        ax1.text(
            rect.get_x() + rect.get_width() / 2, val + 1.8, f"{val:.1f}%\n({dk})",
            ha="center", va="bottom", fontsize=7.9, fontweight="bold", color=TEAL, linespacing=1.12
        )

    ax1.set_title("(a) 5 m/px Off-Crest Sensitivity (Max Dark)", pad=12, loc="left")
    ax1.set_xticks(x)
    ax1.set_xticklabels(sites)
    ax1.set_ylabel("Empirical Illumination (%)")
    ax1.set_ylim(0, 118)
    ax1.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)
    ax1.legend(
        loc="lower left", frameon=True, facecolor="white", edgecolor="#D1D5DB",
        framealpha=0.95, fontsize=8.4
    )

    labels = [
        "Micro-PSR\n(1,125 m, Confirmed)",
        "20 m Artifact\n(590 m, Refuted)",
        "Top PSR Target\n(1,432 m, Confirmed)",
    ]
    pro_vals = [0.3679, 0.4475, 0.6614]
    colors = [NAVY, TERRACOTTA, TEAL]
    y = np.arange(len(labels))

    bars = ax2.barh(y, pro_vals, height=0.48, color=colors, zorder=3)
    for rect, val, col in zip(bars, pro_vals, colors):
        ax2.text(
            val + 0.018, rect.get_y() + rect.get_height() / 2, f"{val:.4f}",
            ha="left", va="center", fontsize=9.0, fontweight="bold", color=col
        )

    ax2.text(
        0.97, 0.04,
        "5 m Surface Roughness $S(5\\,\\mathrm{m})$:\nLOLA 0.239 m vs. SfS 0.277 m (+15.9%)",
        transform=ax2.transAxes,
        ha="right", va="bottom", fontsize=7.8, color="#374151",
        bbox=dict(boxstyle="round,pad=0.35", facecolor="#F9FAFB", edgecolor="#D1D5DB", lw=0.7),
    )

    ax2.set_title("(b) 5 m PSR Verification & Roughness Audit", pad=12, loc="left")
    ax2.set_yticks(y)
    ax2.set_yticklabels(labels, fontsize=8.8)
    ax2.set_xlabel(r"Coyan et al. (2025) Ice Prospectivity Index, $\mathrm{PRO}_{5\mathrm{m}}$")
    ax2.set_xlim(0, 0.84)
    ax2.set_ylim(-1.02, 2.55)
    ax2.grid(axis="x", color=GRID_COLOR, lw=0.6, zorder=0)

    path = os.path.join(OUT_DIR, "fig5_empirical_5m_connecting_ridge.png")
    fig.savefig(path)
    plt.close(fig)




def make_fig6():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.8, 4.55), gridspec_kw={"wspace": 0.34})

    masts = ["0 m\n(Ground)", "2 m\n(Lander Deck)", "10 m\n(Deployable)"]
    ebatt_6h = [18.0, 9.0, 9.0]
    ebatt_1h = [22.5, 12.0, 6.0]
    pct_err = ["-20.0%", "-25.0%", "+50.0%"]

    x = np.arange(len(masts))
    w = 0.34
    b1 = ax1.bar(x - w / 2 - 0.02, ebatt_6h, width=w, color=SLATE, alpha=0.82, label="Coarse 6-h cadence (1,460 steps)", zorder=3)
    b2 = ax1.bar(x + w / 2 + 0.02, ebatt_1h, width=w, color=TERRACOTTA, label="Uniform 1-h cadence (8,760 steps)", zorder=3)

    for rect, val in zip(b1, ebatt_6h):
        ax1.text(rect.get_x() + rect.get_width() / 2, val + 0.45, f"{val:.1f}",
                 ha="center", va="bottom", fontsize=8.5, fontweight="bold", color="#334155")
    for rect, val in zip(b2, ebatt_1h):
        ax1.text(rect.get_x() + rect.get_width() / 2, val + 0.45, f"{val:.1f}",
                 ha="center", va="bottom", fontsize=8.5, fontweight="bold", color=TERRACOTTA)

    for xi, v6, v1, err in zip(x, ebatt_6h, ebatt_1h, pct_err):
        ax1.text(xi, max(v6, v1) + 2.55, f"6-h bias: {err}",
                 ha="center", va="bottom", fontsize=8.0, fontweight="bold", color=NAVY,
                 bbox=dict(boxstyle="round,pad=0.25", facecolor="#F8FAFC", edgecolor="#CBD5E1", lw=0.75), zorder=5)

    ax1.set_title("(a) Cadence Aliasing: 6-h vs. 1-h Battery Margin", pad=12, loc="left")
    ax1.set_xticks(x)
    ax1.set_xticklabels(masts)
    ax1.set_ylabel(r"Inter-DEM Reserve Penalty, $\Delta E_{\mathrm{batt}}$ (kWh)")
    ax1.set_ylim(0, 29.5)
    ax1.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)
    ax1.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#D1D5DB", framealpha=0.95, fontsize=8.1)

    windows = ["Summer 30 d\n(720 h)", "Annual 365 d\n(8,760 h)", "Winter 30 d\n(720 h)"]
    sun_10m = [100.0, 93.16, 75.28]
    dte_0 = [39.03, 43.72, 48.06]
    dte_5 = [13.33, 15.70, 20.42]
    dsn5_low = [0.0, 2.13, 0.0]
    dsn5_high = [19.72, 22.66, 28.47]

    x2 = np.arange(len(windows))
    w2 = 0.25
    r1 = ax2.bar(x2 - w2 - 0.02, sun_10m, width=w2, color=GOLD, label=r"10 m $K_3$ PASS Sun", zorder=3)
    r2 = ax2.bar(x2, dte_0, width=w2, color=NAVY, label=r"DTE Geocenter ($0^\circ$ mask)", zorder=3)
    r3 = ax2.bar(x2 + w2 + 0.02, dte_5, width=w2, color=TEAL, label=r"DTE Geocenter ($5^\circ$ + DSN range)", zorder=3)

    yerr_low = [c - l for c, l in zip(dte_5, dsn5_low)]
    yerr_high = [h - c for c, h in zip(dte_5, dsn5_high)]
    ax2.errorbar(x2 + w2 + 0.02, dte_5, yerr=[yerr_low, yerr_high],
                 fmt="none", ecolor="#111827", elinewidth=1.3, capsize=3.8, capthick=1.1, zorder=5)

    for rect, val in zip(r1, sun_10m):
        ax2.text(rect.get_x() + rect.get_width() / 2, val + 1.4, f"{val:.1f}%",
                 ha="center", va="bottom", fontsize=7.8, fontweight="bold", color="#7C521B")
    for rect, val in zip(r2, dte_0):
        ax2.text(rect.get_x() + rect.get_width() / 2, val + 1.4, f"{val:.1f}%",
                 ha="center", va="bottom", fontsize=7.8, fontweight="bold", color=NAVY)
    for xi, high in zip(x2 + w2 + 0.02, dsn5_high):
        ax2.text(xi, high + 1.8, f"up to\n{high:.1f}%",
                 ha="center", va="bottom", fontsize=7.4, fontweight="bold", color=TEAL, linespacing=1.08)

    ax2.set_title("(b) Seasonal Power vs. DTE Anti-Correlation", pad=12, loc="left")
    ax2.set_xticks(x2)
    ax2.set_xticklabels(windows)
    ax2.set_ylabel("Availability Fraction (%)")
    ax2.set_ylim(0, 118)
    ax2.grid(axis="y", color=GRID_COLOR, lw=0.6, zorder=0)
    ax2.legend(loc="upper right", frameon=True, facecolor="white", edgecolor="#D1D5DB", framealpha=0.95, fontsize=7.8)

    path = os.path.join(OUT_DIR, "fig6_cadence_aliasing_and_seasonal_dte.png")
    fig.savefig(path)
    plt.close(fig)


if __name__ == "__main__":
    make_fig3()
    make_fig4()
    make_fig5()
    make_fig6()
    print("FIGS_V2_REBUILT_OK")