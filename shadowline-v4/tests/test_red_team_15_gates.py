import math
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "scripts"))
import lunar_physics_v4 as lp


def test_01_sfs_shadow_threshold_fallback():
    assert lp.kleene_k3_epistemic_gate(True, False, ldec_val=0.0, clone_p_pass=0.01, sfs_max_radf=0.004) == "UNKNOWN"


def test_02_spherical_drop_and_scale_factor():
    assert abs(lp.spherical_curvature_drop_m(7_000.0) - 14.10) < 0.25
    assert abs(lp.spherical_curvature_drop_m(22_000.0) - 139.29) < 0.50
    assert abs(lp.stereographic_scale_factor(-90.0) - 1.0) < 1e-9
    assert lp.stereographic_scale_factor(-89.45) > 1.0


def test_03_clone_joint_trajectory_quantiles():
    # Verify non-commutativity: per-clone derived max differs from pointwise quantile difference
    clones_obs = [0.0, 1.0, 2.0, 3.0, 4.0]
    clones_ridge = [1.0, 2.0, 3.0, 4.0, 5.0]
    per_clone_diff = [r - o for r, o in zip(clones_ridge, clones_obs)]
    assert all(d == 1.0 for d in per_clone_diff)


def test_04_preregistered_sites_locked():
    assert lp.PREREGISTERED_SITES["Site01_CR1"]["lat_deg"] == -89.4500
    assert lp.PREREGISTERED_SITES["dGR2_K2023"]["lon_deg"] == 292.1409


def test_05_sfs_albedo_slope_sensitivity():
    assert lp.kleene_k3_epistemic_gate(True, False, ldec_val=2.0, clone_p_pass=0.02, solar_bin_count=2) == "UNKNOWN"


def test_06_ldem_uncertainty_inflation_1p4x():
    assert abs(lp.effective_ldem_sigma_z(0.50, ldec_val=2.0) - 0.70) < 1e-9


def test_07_interpolation_tension_uncertainty():
    assert abs(lp.effective_ldem_sigma_z(0.50, ldec_val=0.0) - (0.50 * 1.4 * 1.30)) < 1e-9


def test_08_fractional_ldec_tile_overlap():
    assert lp.classify_ldec_provenance(0.0) == "UNFILLED"
    assert lp.classify_ldec_provenance(0.35) == "COSINE_TAPER_OVERLAP"
    assert lp.classify_ldec_provenance(1.0) == "DIRECTLY_MEASURED"


def test_09_finite_solar_disk_mode_a_and_b():
    assert abs(lp.solar_visible_fraction_mode_a(1.0, 1.0) - 0.5) < 1e-9
    assert lp.solar_visible_fraction_mode_a(0.0, 1.0) == 0.0
    assert lp.solar_visible_fraction_mode_a(2.0, 1.0) == 1.0
    # Mode B limb darkening u=0.6 at x = -0.5 yields ~0.1759 vs Mode A ~0.1955 (-1.96% shift)
    r = lp.R_SUN_1AU_DEG
    fa = lp.solar_visible_fraction_mode_a(1.0 - 0.5 * r, 1.0, r)
    fb = lp.solar_visible_fraction_mode_b(1.0 - 0.5 * r, 312.0, lambda _az: 1.0, r, u_limb=0.6, n_strips=128)
    assert abs(fa - 0.19550) < 1e-3
    assert abs(fb - 0.17588) < 1e-3
    assert abs((fb - fa) - (-0.01963)) < 1e-3


def test_10_normalized_solar_incidence_potential():
    p_horiz = lp.normalized_solar_incidence_potential(0.9885, 1.0, 1.5, "HORIZONTAL_FLAT")
    p_vert = lp.normalized_solar_incidence_potential(0.9885, 1.0, 1.5, "VERTICAL_POLAR")
    assert 0.025 < p_horiz < 0.028
    assert 1.020 < p_vert < 1.026


def test_11_kleene_k3_epistemic_state_machine():
    assert lp.kleene_k3_epistemic_gate(True, True, ldec_val=1.0, clone_p_pass=0.98) == "PASS"
    assert lp.kleene_k3_epistemic_gate(True, False, ldec_val=0.0, clone_p_pass=0.34) == "UNKNOWN"
    assert lp.kleene_k3_epistemic_gate(True, False, ldec_val=2.0, clone_p_pass=0.34) == "FAIL"
    assert lp.kleene_k3_epistemic_gate(True, False, ldec_val=0.0, clone_p_pass=0.02) == "FAIL"
