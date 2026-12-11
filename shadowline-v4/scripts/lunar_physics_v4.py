"""
SHADOWLINE 4.0 — Peer-Reviewed Lunar Polar Illumination Physics & Kleene K3 Epistemic Engine
Implements Deep Research #1, #2, and #3 formulations:
- Spherical curvature drop z'(d) = z(d) - d^2 / (2R) & South Polar Stereographic scale factor k(phi)
- Mode A (Mazarico 2011 uniform solar disc circular-segment intersection, verified sign)
- Mode B (Tong 2023 / Schneegans 2025 2D vertical strip limb-darkening u=0.6 across jagged horizon H(alpha))
- Hardware-independent Normalized Geometric Solar Incidence Potential P_norm(t)
- Kleene K3 Epistemic Gate (PASS | FAIL | UNKNOWN) with sigma_eff = 1.4 * sigma_LDEM, +30% T=0.75 penalty at LDEC=0,
  fractional cosine-taper LDEC (0 < LDEC < 1), and ASP SfS shadow threshold (< 0.005 -> UNKNOWN)
- Pre-registered observer coordinate catalog (Site 01, CR01, dGR2_K2023, Site 11)
"""
from __future__ import annotations

import math
from typing import Callable, Literal

R_MOON_M = 1_737_400.0
R_SUN_1AU_DEG = 0.26645  # IAU 695,700 km at 1.00000 AU

PREREGISTERED_SITES = {
    "Site01_CR1": {"lat_deg": -89.4500, "lon_deg": 222.6900, "region": "A3CLR22_6_Connecting_Ridge"},
    "CR01": {"lat_deg": -89.5270, "lon_deg": 205.4080, "region": "A3CLR22_6_Connecting_Ridge"},
    "dGR2_K2023": {"lat_deg": -88.4500, "lon_deg": 292.1409, "region": "A3CLR22_4_deGerlache_Rim_2"},
    "Site11_GR1": {"lat_deg": -88.4800, "lon_deg": 291.2000, "region": "A3CLR22_9_deGerlache_Rim"},
}


def stereographic_scale_factor(lat_deg: float) -> float:
    phi = math.radians(abs(lat_deg))
    return 2.0 / (1.0 + math.sin(phi))


def spherical_curvature_drop_m(distance_m: float, radius_m: float = R_MOON_M) -> float:
    return (distance_m * distance_m) / (2.0 * radius_m)


def solar_visible_fraction_mode_a(sun_el_deg: float, horizon_el_deg: float, r_sun_deg: float = R_SUN_1AU_DEG) -> float:
    x = (sun_el_deg - horizon_el_deg) / r_sun_deg
    if x <= -1.0:
        return 0.0
    if x >= 1.0:
        return 1.0
    return 0.5 + (x * math.sqrt(1.0 - x * x) + math.asin(x)) / math.pi


def solar_visible_fraction_mode_b(
    sun_el_deg: float,
    sun_az_deg: float,
    horizon_fn: Callable[[float], float],
    r_sun_deg: float = R_SUN_1AU_DEG,
    u_limb: float = 0.6,
    n_strips: int = 64,
) -> float:
    """Azimuth-resolved 2D vertical strip integration with linear limb darkening u=0.6."""
    cos_e = max(1e-6, math.cos(math.radians(sun_el_deg)))
    total = 0.0
    for k in range(1, n_strips + 1):
        X = -1.0 + (2.0 * k - 1.0) / n_strips
        a = math.sqrt(max(0.0, 1.0 - X * X))
        if a <= 1e-12:
            continue
        az_x = (sun_az_deg + X * r_sun_deg / cos_e) % 360.0
        h_x = horizon_fn(az_x)
        y_h = (h_x - sun_el_deg) / r_sun_deg
        y0 = max(-a, min(a, y_h))
        ratio = max(-1.0, min(1.0, y0 / a))
        strip = (1.0 - u_limb) * (a - y0) + 0.5 * u_limb * (
            a * a * (0.5 * math.pi - math.asin(ratio)) - y0 * math.sqrt(max(0.0, a * a - y0 * y0))
        )
        total += strip
    norm = math.pi * (1.0 - u_limb / 3.0)
    return max(0.0, min(1.0, (2.0 / (n_strips * norm)) * total))


def normalized_solar_incidence_potential(
    d_sun_au: float,
    f_sun: float,
    sun_el_deg: float,
    panel_mode: Literal["HORIZONTAL_FLAT", "VERTICAL_POLAR"] = "VERTICAL_POLAR",
) -> float:
    inv_sq = (1.0 / d_sun_au) ** 2
    e_rad = math.radians(sun_el_deg)
    cos_i = max(0.0, math.sin(e_rad)) if panel_mode == "HORIZONTAL_FLAT" else max(0.0, math.cos(e_rad))
    return inv_sq * f_sun * cos_i


def classify_ldec_provenance(ldec_val: float) -> Literal["UNFILLED", "COSINE_TAPER_OVERLAP", "DIRECTLY_MEASURED"]:
    if ldec_val <= 0.0:
        return "UNFILLED"
    if ldec_val < 1.0:
        return "COSINE_TAPER_OVERLAP"
    return "DIRECTLY_MEASURED"


def effective_ldem_sigma_z(sigma_ldem_m: float, ldec_val: float) -> float:
    """Apply Bertone 2026 1.4x uncertainty inflation + Barker 2021 +30% T=0.75 spline penalty at LDEC < 1."""
    sigma_eff = 1.4 * sigma_ldem_m
    if ldec_val < 1.0:
        sigma_eff *= 1.30
    return sigma_eff


def kleene_k3_epistemic_gate(
    ldem_pass: bool,
    sdem_pass: bool,
    ldec_val: float,
    clone_p_pass: float,
    sfs_max_radf: float = 0.05,
    solar_bin_count: int = 3,
) -> Literal["PASS", "FAIL", "UNKNOWN"]:
    """Strong Kleene K3 Epistemic Gate (PASS | FAIL | UNKNOWN) per SHADOWLINE 4.0 Red-Team Spec."""
    if sfs_max_radf < 0.005 or solar_bin_count < 3:
        return "UNKNOWN"
    if ldem_pass and sdem_pass and clone_p_pass >= 0.95:
        return "PASS"
    if (not sdem_pass) and (ldec_val >= 1.0 or clone_p_pass <= 0.05):
        return "FAIL"
    if ldem_pass != sdem_pass and ldec_val < 1.0 and 0.05 < clone_p_pass < 0.95:
        return "UNKNOWN"
    if not ldem_pass and not sdem_pass and clone_p_pass <= 0.05:
        return "FAIL"
    return "UNKNOWN"
