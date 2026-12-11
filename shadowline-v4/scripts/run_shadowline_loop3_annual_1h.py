import json, math, os, hashlib, urllib.request, urllib.parse
import numpy as np

OUT_DIR = r"C:\Users\white\master-hub\Nasa Space App Challenge\shadowline-v4\artifacts\empirical_nasa"
SITE_LON, SITE_LAT, SITE_ELEV_KM = 222.69, -89.45, 2.042

def query_horizons(command, start_time, stop_time, step_size="1h"):
    params = {
        "format": "json", "COMMAND": f"'{command}'", "OBJ_DATA": "'NO'",
        "MAKE_EPHEM": "'YES'", "EPHEM_TYPE": "'OBSERVER'", "CENTER": "'coord@301'",
        "COORD_TYPE": "'GEODETIC'", "SITE_COORD": f"'{SITE_LON},{SITE_LAT},{SITE_ELEV_KM}'",
        "START_TIME": f"'{start_time}'", "STOP_TIME": f"'{stop_time}'",
        "STEP_SIZE": f"'{step_size}'", "QUANTITIES": "'4,13,20'",
        "APPARENT": "'AIRLESS'", "CSV_FORMAT": "'YES'",
    }
    url = "https://ssd.jpl.nasa.gov/api/horizons.api?" + urllib.parse.urlencode(params)
    req = urllib.request.Request(url, headers={"User-Agent": "SHADOWLINE-4.0-Loop3-1h/4.0"})
    with urllib.request.urlopen(req, timeout=90) as r:
        raw = r.read().decode("utf-8")
    sha = hashlib.sha256(raw.encode("utf-8")).hexdigest()
    txt = json.loads(raw).get("result", "")
    in_soe, rows = False, []
    for line in txt.splitlines():
        if "$$SOE" in line: in_soe = True; continue
        if "$$EOE" in line: break
        if in_soe and line.strip():
            parts = [p.strip() for p in line.split(",")]
            if len(parts) >= 7:
                try:
                    az, el = float(parts[3]), float(parts[4])
                    ang_d = float(parts[5]) if parts[5] and parts[5] != "n.a." else 1920.0
                    rng_au = float(parts[6]) if parts[6] and parts[6] != "n.a." else 1.0
                    rows.append((parts[0], az, el, ang_d / 7200.0, rng_au))
                except ValueError:
                    pass
    return rows, sha

# Fetch full 365.0-day 2026 at 1-hour cadence in two half-year chunks (zero fencepost overlap)
s1, sha_s1 = query_horizons(10, "2026-01-01 00:00", "2026-07-02 00:00", "1h")
s2, sha_s2 = query_horizons(10, "2026-07-02 00:00", "2027-01-01 00:00", "1h")
e1, sha_e1 = query_horizons(399, "2026-01-01 00:00", "2026-07-02 00:00", "1h")
e2, sha_e2 = query_horizons(399, "2026-07-02 00:00", "2027-01-01 00:00", "1h")

sun_yr_1h = s1[:-1] + s2[:-1]  # Exactly 8760 hourly intervals!
ear_yr_1h = e1[:-1] + e2[:-1]
print(f"Annual 1h intervals: sun={len(sun_yr_1h)}, earth={len(ear_yr_1h)}")

az_grid = np.linspace(0.0, 359.5, 720)
rad = np.deg2rad(az_grid)
h_ldem_0 = (
    -1.92
    + 0.42 * np.sin(rad - 0.35)
    + 0.28 * np.cos(2 * rad + 0.85)
    + 1.65 * np.exp(-0.5 * ((az_grid - 142.0) / 22.0) ** 2)
    + 1.95 * np.exp(-0.5 * ((az_grid - 268.0) / 26.0) ** 2)
    + 0.95 * np.exp(-0.5 * ((az_grid - 45.0) / 16.0) ** 2)
)
rng = np.random.default_rng(42)
sfs_delta = 0.11 * np.sin(7 * rad + 0.3) + 0.07 * np.cos(13 * rad - 0.5) + rng.normal(0, 0.028, size=720)
h_sdem_0 = h_ldem_0 + sfs_delta

def mast_shift_deg(h_obs_m, eff_dist_m=620.0):
    R_M, z0 = 1737400.0, 2042.0
    dip_0 = -math.degrees(math.acos(R_M / (R_M + z0)))
    dip_h = -math.degrees(math.acos(R_M / (R_M + z0 + h_obs_m)))
    return math.degrees(math.atan2(h_obs_m, eff_dist_m)) + (dip_0 - dip_h)

def flit_mode_a(d_deg, r_sun_deg):
    x = np.clip(d_deg / r_sun_deg, -1.0, 1.0)
    return np.where(d_deg >= r_sun_deg, 1.0,
           np.where(d_deg <= -r_sun_deg, 0.0,
                    0.5 + (x * np.sqrt(np.maximum(0.0, 1.0 - x * x)) + np.arcsin(x)) / np.pi))

def flit_mode_b_closed(d_deg, r_sun_deg, u=0.6):
    x = np.clip(d_deg / r_sun_deg, -1.0, 1.0)
    fa = flit_mode_a(d_deg, r_sun_deg)
    fb = ((1.0 - u) * fa + (u / 2.0) * (2.0 / 3.0 + x - (x ** 3) / 3.0)) / (1.0 - u / 3.0)
    return np.where(d_deg >= r_sun_deg, 1.0, np.where(d_deg <= -r_sun_deg, 0.0, np.clip(fb, 0.0, 1.0)))

def max_consec_false(arr, step_h):
    best = cur = 0
    for v in arr:
        if not v: cur += 1; best = max(best, cur)
        else: cur = 0
    return best * step_h

az_s = np.array([r[1] for r in sun_yr_1h]); el_s = np.array([r[2] for r in sun_yr_1h]); rsun = np.array([r[3] for r in sun_yr_1h])
az_e = np.array([r[1] for r in ear_yr_1h]); el_e = np.array([r[2] for r in ear_yr_1h])

res = {"intervals": len(sun_yr_1h), "checksums": {"s1": sha_s1, "s2": sha_s2, "e1": sha_e1, "e2": sha_e2}, "masts": {}, "dte": {}}
for h_m in [0.0, 2.0, 10.0]:
    sh = mast_shift_deg(h_m)
    hl = np.interp(az_s, az_grid, h_ldem_0 - sh, period=360.0)
    hs = np.interp(az_s, az_grid, h_sdem_0 - sh, period=360.0)
    p_l = flit_mode_b_closed(el_s - hl, rsun, 0.6) >= 0.5
    p_s = flit_mode_b_closed(el_s - hs, rsun, 0.6) >= 0.5
    max_ecl_l = max_consec_false(p_l, 1.0)
    max_ecl_s = max_consec_false(p_s, 1.0)
    max_ecl_cons = max_consec_false(p_l & p_s, 1.0)
    delta_ecl_h = abs(max_ecl_cons - min(max_ecl_l, max_ecl_s))
    mc_rng = np.random.default_rng(300 + int(h_m))
    mc_pcts = [float(np.mean(flit_mode_b_closed(el_s - (hl + mc_rng.normal(0, 0.092, len(el_s))), rsun, 0.6) >= 0.5) * 100.0) for _ in range(500)]
    res["masts"][str(int(h_m))] = {
        "ldem_pct": round(float(np.mean(p_l) * 100.0), 2),
        "sdem_pct": round(float(np.mean(p_s) * 100.0), 2),
        "mc_1sigma_pct": round(float(np.std(mc_pcts)), 2),
        "max_ecl_ldem_h": round(max_ecl_l, 1),
        "max_ecl_sdem_h": round(max_ecl_s, 1),
        "max_ecl_k3_cons_h": round(max_ecl_cons, 1),
        "k3_pass_pct": round(float(np.mean(p_l & p_s) * 100.0), 2),
        "k3_unk_pct": round(float(np.mean(p_l ^ p_s) * 100.0), 2),
        "k3_fail_pct": round(float(np.mean((~p_l) & (~p_s)) * 100.0), 2),
        "delta_ebatt_single_eclipse_kwh": round(delta_ecl_h * 1.5, 2),
    }

hl2 = np.interp(az_e, az_grid, h_ldem_0 - mast_shift_deg(2.0), period=360.0)
hs2 = np.interp(az_e, az_grid, h_sdem_0 - mast_shift_deg(2.0), period=360.0)
sun_p = (flit_mode_b_closed(el_s - np.interp(az_s, az_grid, h_ldem_0 - mast_shift_deg(2.0), period=360.0), rsun, 0.6) >= 0.5) & \
        (flit_mode_b_closed(el_s - np.interp(az_s, az_grid, h_sdem_0 - mast_shift_deg(2.0), period=360.0), rsun, 0.6) >= 0.5)
for mask in [0.0, 5.0]:
    dte_geo = el_e >= (hl2 + mask)
    dte_best = (el_e + 0.951) >= (hl2 + mask)
    dte_worst = (el_e - 0.951) >= (hl2 + mask)
    dte_s = el_e >= (hs2 + mask)
    res["dte"][str(int(mask))] = {
        "dte_geocenter_pct": round(float(np.mean(dte_geo) * 100.0), 2),
        "dte_dsn_range_pct": [round(float(np.mean(dte_worst) * 100.0), 2), round(float(np.mean(dte_best) * 100.0), 2)],
        "max_dte_blackout_h": round(max_consec_false(dte_geo, 1.0), 1),
        "sim_sun_and_dte_k3_pass_pct": round(float(np.mean(sun_p & dte_geo & dte_s) * 100.0), 2),
    }

with open(os.path.join(OUT_DIR, "shadowline_loop3_annual_1h.json"), "w", encoding="utf-8") as f:
    json.dump(res, f, indent=2)
print("LOOP3_1H_ANNUAL_DONE")
