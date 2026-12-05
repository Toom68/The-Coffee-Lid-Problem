#!/usr/bin/env python3
"""
Lightweight first-order fluid/thermal preparation calculations for the coffee-lid run.

Purpose
-------
This module prepares screening numbers and case plans only.  It does not represent,
mesh, simulate, print, or validate any proposed lid geometry.  All cup dimensions are
provisional assumptions from the parent run because the shared reference-cup file is
unmeasured (null fields).

Inputs are explicit constants in this file; no hidden input files are required.
Lengths in input geometry are millimetres unless a field name says otherwise.  All
calculation outputs use SI units, with selected convenience columns in mm, mL/s,
mm water column, kPa, or minutes as named.  The script writes:

  - hydrostatic_head.csv
  - flow_air_scaling.csv
  - capillary_pressure.csv
  - thermal_results.csv
  - structural_thermal_inputs.csv
  - cfd_structural_case_plan.json
  - first_order_summary.json

First-order models implemented
------------------------------
1.  Quasi-static hydrostatics in a linearly tapered circular-frustum cup.  The cup is
    tilted about a transverse horizontal axis.  A horizontal free-surface plane is
    found by bisection so that the volume of the submerged part of the frustum matches
    the specified liquid volume.  Reported heads are vertical distances from that free
    surface to idealised rim/center points at the cup top plane.  This excludes waves,
    impact, slosh amplification, cup deformation, foam, and valve dynamics.
2.  Drinking openings and vents as short orifices plus an optional first-order laminar
    passage-length loss.  For flow Q, aperture area A, hydraulic diameter Dh, length L:

        DeltaP = K Q^2 + R Q
        K = rho / [2 (Cd A)^2]
        R = shape_factor * 32 mu L / (A Dh^2)

    For a circular tube shape_factor=1, giving the exact circular Hagen-Poiseuille
    coefficient 128 mu L/(pi d^4).  For rectangular slots shape_factor=1.5 is used as
    a transparent approximation to thin-slit correction; real edge geometry is unknown.
3.  Liquid volume removed during drinking is replaced by approximately the same volume
    of gas, neglecting gas compressibility, vapor generation, and dynamic liquid blocking.
4.  Capillary pressure for circular and rectangular passages:

        circular diameter d:       DeltaP_c = 4 gamma cos(theta) / d
        rectangle a x b:           DeltaP_c = 2 gamma cos(theta) (1/a + 1/b)

    The sign follows cos(theta).  Positive values here are capillary suction into a
    wetting passage; negative values are entry resistance for a non-wetting passage.
5.  Steam/trapped-air screening with ideal dry air plus equilibrium water vapour at
    saturation pressure.  Two bounding scenarios are computed: cold sealing followed by
    heating, and hot sealing followed by cooling.  Real lids vent, leak, deform, and have
    non-equilibrium humidity/condensation, so these are not predictions of opening force.
6.  Lumped heat-loss sanity estimates Qdot=UA(Tliquid-Tambient), plus separate latent-heat
    powers for prescribed evaporation-rate sensitivities.  The evaporation rates are not
    derived from a validated mass-transfer correlation.
7.  No CFD or structural solver is run.  The emitted case plan records what a later
    OpenFOAM 14 incompressibleVoF case must measure and what inputs a later retention/
    creep model requires.

Usage
-----
    python fluid_thermal_prep.py
    python fluid_thermal_prep.py --output-dir . --slice-count 480

The default output directory is the directory containing this script.  Runtime is
intended to be a few seconds or less.  Only Python's standard library is used.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import platform
import sys
import time
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Dict, Iterable, List, Sequence, Tuple

# -----------------------------------------------------------------------------
# Explicit input parameters
# -----------------------------------------------------------------------------

GRAVITY_M_S2 = 9.81
ATMOSPHERIC_PRESSURE_PA = 101_325.0
AMBIENT_C = 22.0
INITIAL_HEADSPACE_RH = 0.50

# Parent-run provisional cup envelope.  These are not measured McCafe dimensions.
CUP = {
    "bottom_inner_radius_mm": 29.0,       # 58 mm bottom inner diameter assumption
    "rim_inner_radius_mm": 41.0,          # 82 mm rim inner opening assumption
    "inner_height_mm": 110.0,
    "usable_fill_plane_mm": 95.0,         # 15 mm below rim
    "usable_volume_ml": 350.0,            # parent assumption; not measured
}

TEMPERATURES_C = [22.0, 60.0, 75.0, 90.0]
FILL_FRACTIONS = [0.50, 0.80, 0.95]
TILT_ANGLES_DEG = [0.0, 30.0, 45.0, 60.0, 90.0]
CONTRACT_SLOSH_ACCEL_AMPLITUDE_M_S2 = 1.5
CONTRACT_SLOSH_FREQUENCY_HZ = 2.0

# Compact property table for liquid water, linearly interpolated.  Values are
# representative pure-water values, not coffee/milk measurements.
# Columns: T C, density kg/m3, dynamic viscosity mPa s, surface tension mN/m,
# cp kJ/(kg K), latent heat of vaporisation kJ/kg.
WATER_PROPERTY_TABLE = [
    (20.0, 998.21, 1.0016, 72.817, 4.1851, 2453.5),
    (60.0, 983.20, 0.4660, 66.308, 4.1850, 2357.7),
    (75.0, 974.83, 0.3774, 63.634, 4.1917, 2321.4),
    (90.0, 965.30, 0.3142, 60.843, 4.2051, 2283.2),
]

# NIST Chemistry WebBook Antoine coefficients: log10(P/bar)=A-B/(T/K+C).
# Piecewise sets overlap slightly.  The set whose published midpoint is closest
# to the requested temperature is selected; screening uncertainty remains a few percent.
ANTOINE_SETS = [
    (273.0, 303.0, 5.40221, 1838.675, -31.737),
    (304.0, 333.0, 5.20389, 1733.926, -39.485),
    (334.0, 363.0, 5.07680, 1659.793, -45.854),
    (344.0, 373.0, 5.08354, 1663.125, -45.622),
]

# Passage length is a placeholder lid thickness only.  No lid geometry exists yet.
PASSAGE_LENGTH_MM = 2.0
LIQUID_DISCHARGE_COEFFICIENT = 0.62
AIR_DISCHARGE_COEFFICIENT = 0.65
TARGET_DRINKING_FLOWS_ML_S = [2.0, 5.0, 8.0]
PRESSURE_HEADS_MM_WATER = [10.0, 25.0, 50.0]

DRINKING_PASSAGES = [
    {"id": "circle_d3", "shape": "circle", "diameter_mm": 3.0},
    {"id": "circle_d4", "shape": "circle", "diameter_mm": 4.0},
    {"id": "circle_d6", "shape": "circle", "diameter_mm": 6.0},
    {"id": "circle_d8", "shape": "circle", "diameter_mm": 8.0},
    {"id": "slot_3x8", "shape": "rectangle", "minor_mm": 3.0, "major_mm": 8.0},
    {"id": "slot_4x10", "shape": "rectangle", "minor_mm": 4.0, "major_mm": 10.0},
]

VENT_PASSAGES = [
    {"id": "vent_circle_d0p5", "shape": "circle", "diameter_mm": 0.5},
    {"id": "vent_circle_d1", "shape": "circle", "diameter_mm": 1.0},
    {"id": "vent_circle_d1p5", "shape": "circle", "diameter_mm": 1.5},
    {"id": "vent_circle_d2", "shape": "circle", "diameter_mm": 2.0},
    {"id": "vent_circle_d3", "shape": "circle", "diameter_mm": 3.0},
    {"id": "vent_slot_1x5", "shape": "rectangle", "minor_mm": 1.0, "major_mm": 5.0},
    {"id": "vent_slot_2x8", "shape": "rectangle", "minor_mm": 2.0, "major_mm": 8.0},
]

CAPILLARY_PASSAGES = [
    {"id": "crevice_circle_d0p2", "shape": "circle", "diameter_mm": 0.2},
    {"id": "crevice_circle_d0p5", "shape": "circle", "diameter_mm": 0.5},
    {"id": "crevice_circle_d1", "shape": "circle", "diameter_mm": 1.0},
    {"id": "crevice_circle_d2", "shape": "circle", "diameter_mm": 2.0},
    {"id": "crevice_circle_d3", "shape": "circle", "diameter_mm": 3.0},
    {"id": "crevice_circle_d4", "shape": "circle", "diameter_mm": 4.0},
    {"id": "slot_width0p2_len8", "shape": "rectangle", "minor_mm": 0.2, "major_mm": 8.0},
    {"id": "slot_width0p5_len8", "shape": "rectangle", "minor_mm": 0.5, "major_mm": 8.0},
    {"id": "slot_width1_len8", "shape": "rectangle", "minor_mm": 1.0, "major_mm": 8.0},
    {"id": "slot_width2_len8", "shape": "rectangle", "minor_mm": 2.0, "major_mm": 8.0},
]
CONTACT_ANGLES_DEG = [40.0, 70.0, 90.0, 110.0]

# Representative dry-air values at 60 C.  Warm humid headspace air will differ modestly.
AIR_REFERENCE = {
    "temperature_c": 60.0,
    "density_kg_m3": 1.060,
    "dynamic_viscosity_pa_s": 1.97e-5,
}
VENT_PRESSURE_BUDGETS_PA = [25.0, 50.0, 100.0, 200.0]

# Thermal screening inputs.  The additional gas volume is a placeholder for unknown
# lid cavity/headspace, not a proposed geometry.
ADDITIONAL_LID_GAS_VOLUME_ML = 10.0
HEAT_UP_RAMP_TIMES_S = [60.0, 300.0, 1800.0]
LUMPED_U_W_M2K = [2.0, 4.0, 8.0]
EVAPORATION_RATES_G_MIN = [0.1, 0.5, 1.0]
THERMAL_HOLD_SECONDS = 30.0 * 60.0

ACCESS_DATE = "2026-12-05"

SOURCES = [
    {
        "id": "local_contract",
        "title": "Draft experiment contract, shared input snapshot",
        "path_or_url": "models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/contract.json",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "local_assumptions",
        "title": "Parent-run assumptions and unknowns",
        "path_or_url": "models/swe-2-1-max/runs/20261205T064144Z-d5d31d/assumptions.md",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "openfoam_incompressiblevof",
        "title": "OpenFOAM 14 incompressibleVoF class reference",
        "path_or_url": "https://cpp.openfoam.org/v14/classFoam_1_1solvers_1_1incompressibleVoF.html",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "openfoam_units",
        "title": "Units in OpenFOAM / foamUnits",
        "path_or_url": "https://cfd.direct/openfoam/free-software/units/",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "openfoam_postprocessing",
        "title": "OpenFOAM v14 User Guide: post-processing functionality",
        "path_or_url": "https://doc.cfd.direct/openfoam/user-guide-v14/post-processing-functionality",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "openfoam_alpha_contact_angle",
        "title": "OpenFOAM 14 alphaContactAngle boundary condition reference",
        "path_or_url": "https://cpp.openfoam.org/v14/classFoam_1_1alphaContactAngleFvPatchScalarField.html",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "openfoam_acceleration_source",
        "title": "OpenFOAM 14 fv::acceleration source implementation and usage comment",
        "path_or_url": "https://github.com/OpenFOAM/OpenFOAM-14/blob/master/src/fvModels/general/acceleration/acceleration.H",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "nist_water_antoine",
        "title": "NIST Chemistry WebBook SRD 69: water Antoine equation parameters",
        "path_or_url": "https://webbook.nist.gov/cgi/cbook.cgi?ID=C7732185&Mask=4&Type=ANTOINE",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "iapws_surface_tension",
        "title": "IAPWS R1-76(2014), Surface Tension of Ordinary Water Substance",
        "path_or_url": "https://iapws.org/public/documents/CH-L9/Surf-H2O-2014.pdf",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "water_properties_table",
        "title": "Anton Paar Wiki water density/viscosity table based on IAPWS 2008",
        "path_or_url": "https://wiki.anton-paar.com/en/water/",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "water_cp_thermal_table",
        "title": "Graz University of Technology physical properties of water table",
        "path_or_url": "https://www.tugraz.at/fileadmin/user_upload/Institute/ISW/Lehre/Downloads/Physical_Properties.pdf",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "saturated_water_table",
        "title": "UPM saturated water/steam table used for latent-heat screening values",
        "path_or_url": "http://imartinez.etsiae.upm.es/~isidoro/dat1/eSatwater.pdf",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "capillarity_caltech",
        "title": "Caltech fluid statics capillarity notes, circular-tube capillary pressure",
        "path_or_url": "http://brennen.caltech.edu/fluidbook/fluidstatics/capillarity.pdf",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "orifice_reference",
        "title": "Orifice/nozzle Bernoulli flow equation and discharge-coefficient discussion",
        "path_or_url": "https://neutrium.net/articles/fluid-flow/calculation-of-flow-through-nozzles-and-orifices/",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "controlled_flow_cup",
        "title": "Controlled-flow cup model with example aperture dimensions and free-flow rate",
        "path_or_url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC8108080/",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "printed_contact_angle",
        "title": "Water contact angles measured on 3D-printed PETG/PLA dental matrices",
        "path_or_url": "https://www.degruyterbrill.com/document/doi/10.1515/bmt-2023-0229/html?lang=en",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "petg_tds",
        "title": "Polymaker PolyLite PETG technical data sheet V6.0",
        "path_or_url": "https://polymaker.com/wp-content/uploads/TDS_Polymaker_PolyLite-PETG_V6.0_2026-06-09_EN.pdf",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "petg_resin_thermal_tds",
        "title": "Example PETG datasheet with thermal conductivity, heat capacity and thermal expansion values",
        "path_or_url": "https://www.vexmatech.com/assets/datasheets/fdm/PETG.pdf",
        "accessed": ACCESS_DATE,
    },
    {
        "id": "cup_heat_transfer_study",
        "title": "Experimental airflow and heat transfer above a hot liquid surface simulating a cup of drink",
        "path_or_url": "https://hal.inrae.fr/hal-01555733",
        "accessed": ACCESS_DATE,
    },
]

# -----------------------------------------------------------------------------
# General utilities
# -----------------------------------------------------------------------------


def interpolation_value(temp_c: float, column_index: int) -> float:
    """Linearly interpolate one water-property column; clamp at table ends."""
    table = sorted(WATER_PROPERTY_TABLE)
    if temp_c <= table[0][0]:
        return table[0][column_index]
    if temp_c >= table[-1][0]:
        return table[-1][column_index]
    for lower, upper in zip(table[:-1], table[1:]):
        if lower[0] <= temp_c <= upper[0]:
            fraction = (temp_c - lower[0]) / (upper[0] - lower[0])
            return lower[column_index] + fraction * (upper[column_index] - lower[column_index])
    raise ValueError(f"Temperature {temp_c} outside interpolation table")


def water_properties(temp_c: float) -> Dict[str, float]:
    return {
        "temperature_c": temp_c,
        "density_kg_m3": interpolation_value(temp_c, 1),
        "dynamic_viscosity_pa_s": interpolation_value(temp_c, 2) * 1e-3,
        "surface_tension_n_m": interpolation_value(temp_c, 3) * 1e-3,
        "cp_j_kgk": interpolation_value(temp_c, 4) * 1e3,
        "latent_heat_j_kg": interpolation_value(temp_c, 5) * 1e3,
    }


def saturation_pressure_water_pa(temp_c: float) -> float:
    """Water vapour saturation pressure from NIST piecewise Antoine coefficients."""
    temp_k = temp_c + 273.15
    centres = [(0.5 * (lo + hi), lo, hi, a, b, c) for lo, hi, a, b, c in ANTOINE_SETS]
    centre, lo, hi, a, b, c = min(centres, key=lambda item: abs(item[0] - temp_k))
    pressure_bar = 10.0 ** (a - b / (temp_k + c))
    return pressure_bar * 100_000.0


def write_csv(path: Path, rows: List[Dict[str, Any]]) -> None:
    if not rows:
        raise ValueError(f"No rows supplied for {path}")
    fieldnames: List[str] = []
    for row in rows:
        for key in row:
            if key not in fieldnames:
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        for row in rows:
            clean = {key: ("" if row.get(key) is None else row.get(key)) for key in fieldnames}
            writer.writerow(clean)


def rounded(value: float, digits: int = 6) -> float:
    """Stable rounding for compact JSON/CSV output without hiding significant values."""
    if value == 0:
        return 0.0
    return round(value, digits)


# -----------------------------------------------------------------------------
# Hydrostatics in a tilted tapered circular cup
# -----------------------------------------------------------------------------


def cup_radius_mm(z_mm: float) -> float:
    return CUP["bottom_inner_radius_mm"] + (
        CUP["rim_inner_radius_mm"] - CUP["bottom_inner_radius_mm"]
    ) * z_mm / CUP["inner_height_mm"]


def upright_frustum_volume_ml(height_mm: float) -> float:
    z = max(0.0, min(height_mm, CUP["inner_height_mm"]))
    r0 = CUP["bottom_inner_radius_mm"]
    rz = cup_radius_mm(z)
    return math.pi * z * (r0 * r0 + r0 * rz + rz * rz) / 3.0 / 1000.0


def solve_upright_fill_height(target_volume_ml: float) -> float:
    lo, hi = 0.0, CUP["inner_height_mm"]
    for _ in range(80):
        mid = 0.5 * (lo + hi)
        if upright_frustum_volume_ml(mid) < target_volume_ml:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def circular_segment_area_high_x_mm2(radius_mm: float, cut_x_mm: float) -> float:
    """Area of the part of a circle radius r with x >= cut_x."""
    r = radius_mm
    a = cut_x_mm
    if a <= -r:
        return math.pi * r * r
    if a >= r:
        return 0.0
    return r * r * math.acos(a / r) - a * math.sqrt(max(0.0, r * r - a * a))


def tilted_volume_below_plane_ml(theta_deg: float, plane_offset_mm: float, slice_count: int) -> float:
    """
    Volume in the cup below a world-horizontal plane.

    Body coordinates: z is cup axial distance upward from bottom centre; x points to
    the side towards which the cup is tilted.  World-up coordinate is
    u = z cos(theta) - x sin(theta), so larger x is lower at positive tilt.  Liquid is
    u <= plane_offset_mm.  Integration is trapezoidal along z and exact in each circular
    cross-section.  At zero tilt the exact frustum volume is used.
    """
    height = CUP["inner_height_mm"]
    theta = math.radians(theta_deg)
    c = math.cos(theta)
    s = math.sin(theta)
    if abs(s) < 1e-14:
        z_surface = plane_offset_mm / max(c, 1e-15)
        return upright_frustum_volume_ml(z_surface)

    dz = height / slice_count
    total_mm3 = 0.0
    for i in range(slice_count + 1):
        z = i * dz
        radius = cup_radius_mm(z)
        # z c - x s <= plane  =>  x >= (z c - plane)/s
        cut_x = (z * c - plane_offset_mm) / s
        area_mm2 = circular_segment_area_high_x_mm2(radius, cut_x)
        weight = 1.0 if i in (0, slice_count) else 2.0
        total_mm3 += 0.5 * weight * area_mm2 * dz
    return total_mm3 / 1000.0


def solve_tilted_free_surface(theta_deg: float, target_volume_ml: float, slice_count: int) -> float:
    # Broad bracket in world-up millimetres around the compact cup envelope.
    lo, hi = -250.0, 250.0
    if tilted_volume_below_plane_ml(theta_deg, lo, slice_count) > target_volume_ml:
        raise RuntimeError("Lower bisection bracket already contains too much volume")
    if tilted_volume_below_plane_ml(theta_deg, hi, slice_count) < target_volume_ml:
        raise RuntimeError("Upper bisection bracket contains too little volume")
    for _ in range(70):
        mid = 0.5 * (lo + hi)
        if tilted_volume_below_plane_ml(theta_deg, mid, slice_count) < target_volume_ml:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def make_hydrostatic_rows(slice_count: int) -> List[Dict[str, Any]]:
    rows: List[Dict[str, Any]] = []
    surface_cache: Dict[Tuple[float, float], Tuple[float, float]] = {}
    upright_height_cache: Dict[float, float] = {}
    fill_plane_volume_ml = upright_frustum_volume_ml(CUP["usable_fill_plane_mm"])

    for fill in FILL_FRACTIONS:
        liquid_volume_ml = fill * CUP["usable_volume_ml"]
        upright_height_cache[fill] = solve_upright_fill_height(liquid_volume_ml)
        for tilt in TILT_ANGLES_DEG:
            plane = solve_tilted_free_surface(tilt, liquid_volume_ml, slice_count)
            volume_check = tilted_volume_below_plane_ml(tilt, plane, slice_count)
            surface_cache[(fill, tilt)] = (plane, volume_check)

    for temp_c in TEMPERATURES_C:
        props = water_properties(temp_c)
        rho = props["density_kg_m3"]
        for fill in FILL_FRACTIONS:
            liquid_volume_ml = fill * CUP["usable_volume_ml"]
            upright_height = upright_height_cache[fill]
            for tilt in TILT_ANGLES_DEG:
                plane, volume_check = surface_cache[(fill, tilt)]
                theta = math.radians(tilt)
                z_top = CUP["inner_height_mm"]
                r_top = CUP["rim_inner_radius_mm"]
                downstream_rim_u = z_top * math.cos(theta) - r_top * math.sin(theta)
                centre_lid_u = z_top * math.cos(theta)
                rim_head_mm = max(0.0, plane - downstream_rim_u)
                centre_head_mm = max(0.0, plane - centre_lid_u)
                rim_pressure_pa = rho * GRAVITY_M_S2 * rim_head_mm / 1000.0
                centre_pressure_pa = rho * GRAVITY_M_S2 * centre_head_mm / 1000.0
                valve_area_m2 = math.pi * (0.010 ** 2) / 4.0
                slosh_scale_pa = (
                    rho
                    * CONTRACT_SLOSH_ACCEL_AMPLITUDE_M_S2
                    * (2.0 * CUP["rim_inner_radius_mm"] / 1000.0)
                )
                rows.append(
                    {
                        "case_id": f"hydro_T{temp_c:g}_F{fill:.2f}_tilt{tilt:g}",
                        "temperature_c": temp_c,
                        "fill_fraction": fill,
                        "tilt_deg": tilt,
                        "liquid_volume_ml": rounded(liquid_volume_ml, 4),
                        "upright_fill_height_mm": rounded(upright_height, 4),
                        "free_surface_offset_mm": rounded(plane, 5),
                        "downstream_rim_head_mm": rounded(rim_head_mm, 5),
                        "downstream_rim_pressure_pa": rounded(rim_pressure_pa, 5),
                        "center_lid_head_mm": rounded(centre_head_mm, 5),
                        "center_lid_pressure_pa": rounded(centre_pressure_pa, 5),
                        "force_on_10mm_patch_at_rim_n": rounded(rim_pressure_pa * valve_area_m2, 7),
                        "slosh_accel_pressure_scale_pa": rounded(slosh_scale_pa, 5),
                        "volume_integration_error_percent": rounded(
                            100.0 * (volume_check - liquid_volume_ml) / liquid_volume_ml, 8
                        ),
                        "geometric_volume_to_95mm_fill_plane_ml": rounded(fill_plane_volume_ml, 4),
                        "requirement_ids": "R01;R02;R05;R06;R08;R11;R16",
                        "notes": (
                            "quasi-static frustum model; positive-tilt downstream rim point; "
                            "waves/dynamic amplification/passage protrusion excluded"
                        ),
                    }
                )
    return rows


# -----------------------------------------------------------------------------
# Orifice/slot flow and air replacement
# -----------------------------------------------------------------------------


def passage_geometry(passage: Dict[str, Any]) -> Dict[str, float]:
    if passage["shape"] == "circle":
        d_mm = float(passage["diameter_mm"])
        return {
            "area_mm2": math.pi * d_mm * d_mm / 4.0,
            "hydraulic_diameter_mm": d_mm,
            "dimension_label": f"d={d_mm:g}",
            "shape_factor": 1.0,
        }
    minor = float(passage["minor_mm"])
    major = float(passage["major_mm"])
    return {
        "area_mm2": minor * major,
        "hydraulic_diameter_mm": 2.0 * minor * major / (minor + major),
        "dimension_label": f"{minor:g}x{major:g}",
        # A thin-slit exact pressure coefficient is about 1.5 times the simple
        # hydraulic-diameter pipe expression.  Edge shape remains uncertain.
        "shape_factor": 1.5,
    }


def resistance_coefficients(
    area_mm2: float,
    hydraulic_diameter_mm: float,
    passage_length_mm: float,
    density_kg_m3: float,
    viscosity_pa_s: float,
    discharge_coefficient: float,
    shape_factor: float,
) -> Tuple[float, float]:
    area_m2 = area_mm2 * 1e-6
    dh_m = hydraulic_diameter_mm * 1e-3
    length_m = passage_length_mm * 1e-3
    k_pa_per_q2 = density_kg_m3 / (2.0 * (discharge_coefficient * area_m2) ** 2)
    r_pa_per_q = shape_factor * 32.0 * viscosity_pa_s * length_m / (area_m2 * dh_m * dh_m)
    return k_pa_per_q2, r_pa_per_q


def pressure_required_pa(q_m3_s: float, k_pa_per_q2: float, r_pa_per_q: float) -> float:
    return k_pa_per_q2 * q_m3_s * q_m3_s + r_pa_per_q * q_m3_s


def flow_for_pressure_m3_s(delta_p_pa: float, k_pa_per_q2: float, r_pa_per_q: float) -> float:
    if delta_p_pa <= 0.0:
        return 0.0
    discriminant = r_pa_per_q * r_pa_per_q + 4.0 * k_pa_per_q2 * delta_p_pa
    return (-r_pa_per_q + math.sqrt(discriminant)) / (2.0 * k_pa_per_q2)


def ideal_orifice_area_mm2(q_m3_s: float, delta_p_pa: float, rho_kg_m3: float, cd: float) -> float:
    if delta_p_pa <= 0.0 or q_m3_s <= 0.0:
        return 0.0
    area_m2 = q_m3_s / (cd * math.sqrt(2.0 * delta_p_pa / rho_kg_m3))
    return area_m2 * 1e6


def make_flow_air_rows() -> List[Dict[str, Any]]:
    rows: List[Dict[str, Any]] = []
    for temp_c in TEMPERATURES_C:
        props = water_properties(temp_c)
        rho = props["density_kg_m3"]
        mu = props["dynamic_viscosity_pa_s"]
        for passage in DRINKING_PASSAGES:
            geom = passage_geometry(passage)
            k, r = resistance_coefficients(
                geom["area_mm2"],
                geom["hydraulic_diameter_mm"],
                PASSAGE_LENGTH_MM,
                rho,
                mu,
                LIQUID_DISCHARGE_COEFFICIENT,
                geom["shape_factor"],
            )
            for target_ml_s in TARGET_DRINKING_FLOWS_ML_S:
                q = target_ml_s * 1e-6
                dp_orifice = k * q * q
                dp_viscous = r * q
                dp_total = dp_orifice + dp_viscous
                head_mm = 1000.0 * dp_total / (rho * GRAVITY_M_S2)
                row: Dict[str, Any] = {
                    "section": "liquid_drinking_opening",
                    "case_id": f"drink_T{temp_c:g}_{passage['id']}_Q{target_ml_s:g}",
                    "passage_id": passage["id"],
                    "shape": passage["shape"],
                    "dimensions_mm": geom["dimension_label"],
                    "temperature_c": temp_c,
                    "target_liquid_flow_ml_s": target_ml_s,
                    "area_mm2": rounded(geom["area_mm2"], 5),
                    "hydraulic_diameter_mm": rounded(geom["hydraulic_diameter_mm"], 5),
                    "mean_velocity_m_s": rounded(q / (geom["area_mm2"] * 1e-6), 5),
                    "required_orifice_pa": rounded(dp_orifice, 5),
                    "required_viscous_pa": rounded(dp_viscous, 5),
                    "required_total_pa": rounded(dp_total, 5),
                    "required_total_mm_water": rounded(head_mm, 5),
                    "requirement_ids": "R05;R06;R08;R16",
                    "notes": "short-orifice plus first-order passage-length loss; not a suction/ergonomics threshold",
                }
                for head in PRESSURE_HEADS_MM_WATER:
                    dp_available = rho * GRAVITY_M_S2 * head / 1000.0
                    q_at_head = flow_for_pressure_m3_s(dp_available, k, r) * 1e6
                    req_area = ideal_orifice_area_mm2(q, dp_available, rho, LIQUID_DISCHARGE_COEFFICIENT)
                    row[f"flow_at_{head:g}mmH2O_ml_s"] = rounded(q_at_head, 5)
                    row[f"orifice_area_required_at_{head:g}mmH2O_mm2"] = rounded(req_area, 5)
                rows.append(row)

    rho_air = AIR_REFERENCE["density_kg_m3"]
    mu_air = AIR_REFERENCE["dynamic_viscosity_pa_s"]
    rho_water_ref = water_properties(60.0)["density_kg_m3"]
    for passage in VENT_PASSAGES:
        geom = passage_geometry(passage)
        k, r = resistance_coefficients(
            geom["area_mm2"],
            geom["hydraulic_diameter_mm"],
            PASSAGE_LENGTH_MM,
            rho_air,
            mu_air,
            AIR_DISCHARGE_COEFFICIENT,
            geom["shape_factor"],
        )
        for target_ml_s in TARGET_DRINKING_FLOWS_ML_S:
            q = target_ml_s * 1e-6
            dp_orifice = k * q * q
            dp_viscous = r * q
            dp_total = dp_orifice + dp_viscous
            row = {
                "section": "air_replacement_vent",
                "case_id": f"air60_{passage['id']}_Qliq{target_ml_s:g}",
                "passage_id": passage["id"],
                "shape": passage["shape"],
                "dimensions_mm": geom["dimension_label"],
                "temperature_c": AIR_REFERENCE["temperature_c"],
                "target_liquid_flow_ml_s": target_ml_s,
                "area_mm2": rounded(geom["area_mm2"], 5),
                "hydraulic_diameter_mm": rounded(geom["hydraulic_diameter_mm"], 5),
                "mean_velocity_m_s": rounded(q / (geom["area_mm2"] * 1e-6), 5),
                "required_orifice_pa": rounded(dp_orifice, 5),
                "required_viscous_pa": rounded(dp_viscous, 5),
                "required_total_pa": rounded(dp_total, 5),
                "required_total_mm_water": rounded(1000.0 * dp_total / (rho_water_ref * GRAVITY_M_S2), 5),
                "requirement_ids": "R02;R06;R11;R16",
                "notes": (
                    "gas ingress volume set equal to liquid removal; compressibility and dynamic "
                    "vent blocking ignored; humid-air properties uncertain"
                ),
            }
            for budget in VENT_PRESSURE_BUDGETS_PA:
                capacity = flow_for_pressure_m3_s(budget, k, r) * 1e6
                row[f"air_capacity_at_{budget:g}Pa_ml_s"] = rounded(capacity, 5)
            rows.append(row)
    return rows


# -----------------------------------------------------------------------------
# Capillary pressure
# -----------------------------------------------------------------------------


def capillary_pressure_pa(
    passage: Dict[str, Any], surface_tension_n_m: float, contact_angle_deg: float
) -> float:
    gamma = surface_tension_n_m
    cos_theta = math.cos(math.radians(contact_angle_deg))
    if passage["shape"] == "circle":
        diameter_m = float(passage["diameter_mm"]) * 1e-3
        return 4.0 * gamma * cos_theta / diameter_m
    minor_m = float(passage["minor_mm"]) * 1e-3
    major_m = float(passage["major_mm"]) * 1e-3
    return 2.0 * gamma * cos_theta * (1.0 / minor_m + 1.0 / major_m)


def make_capillary_rows() -> List[Dict[str, Any]]:
    rows: List[Dict[str, Any]] = []
    for temp_c in TEMPERATURES_C:
        props = water_properties(temp_c)
        gamma = props["surface_tension_n_m"]
        rho = props["density_kg_m3"]
        for passage in CAPILLARY_PASSAGES:
            geom = passage_geometry(passage)
            for angle in CONTACT_ANGLES_DEG:
                dp = capillary_pressure_pa(passage, gamma, angle)
                rows.append(
                    {
                        "case_id": f"cap_T{temp_c:g}_{passage['id']}_theta{angle:g}",
                        "temperature_c": temp_c,
                        "passage_id": passage["id"],
                        "shape": passage["shape"],
                        "dimensions_mm": geom["dimension_label"],
                        "minor_or_diameter_mm": (
                            passage.get("diameter_mm", passage.get("minor_mm"))
                        ),
                        "contact_angle_deg": angle,
                        "surface_tension_mN_m": rounded(gamma * 1000.0, 5),
                        "signed_capillary_pressure_pa": rounded(dp, 5),
                        "abs_capillary_head_mm_water": rounded(
                            1000.0 * abs(dp) / (rho * GRAVITY_M_S2), 5
                        ),
                        "requirement_ids": "R01;R02;R05;R06;R08;R16",
                        "notes": (
                            "pure-water surface tension; printed roughness, contamination, hysteresis, "
                            "coffee/milk surfactants and dynamic contact angle unresolved"
                        ),
                    }
                )
    return rows


# -----------------------------------------------------------------------------
# Steam/trapped air and heat-loss screening
# -----------------------------------------------------------------------------


def add_thermal_metric(
    rows: List[Dict[str, Any]],
    section: str,
    case_id: str,
    temperature_c: float,
    fill_fraction: float,
    parameter: str,
    metric: str,
    value: float,
    unit: str,
    requirement_ids: str,
    notes: str,
) -> None:
    rows.append(
        {
            "section": section,
            "case_id": case_id,
            "temperature_c": temperature_c,
            "fill_fraction": fill_fraction,
            "parameter": parameter,
            "metric": metric,
            "value": rounded(value, 7),
            "unit": unit,
            "requirement_ids": requirement_ids,
            "notes": notes,
        }
    )


def cup_lateral_bottom_lid_area_m2() -> float:
    rb = CUP["bottom_inner_radius_mm"] / 1000.0
    rt = CUP["rim_inner_radius_mm"] / 1000.0
    height = CUP["inner_height_mm"] / 1000.0
    slant = math.sqrt(height * height + (rt - rb) * (rt - rb))
    lateral = math.pi * (rb + rt) * slant
    bottom = math.pi * rb * rb
    lid_plane = math.pi * rt * rt
    return lateral + bottom + lid_plane


def make_thermal_rows() -> List[Dict[str, Any]]:
    rows: List[Dict[str, Any]] = []
    total_cup_volume_ml = upright_frustum_volume_ml(CUP["inner_height_mm"])
    gas_reference_volume_ml = total_cup_volume_ml + ADDITIONAL_LID_GAS_VOLUME_ML
    lid_plane_area_m2 = math.pi * (CUP["rim_inner_radius_mm"] / 1000.0) ** 2
    t0_k = AMBIENT_C + 273.15
    psat0 = saturation_pressure_water_pa(AMBIENT_C)
    dry_air0 = ATMOSPHERIC_PRESSURE_PA - INITIAL_HEADSPACE_RH * psat0

    for temp_c in TEMPERATURES_C:
        props = water_properties(temp_c)
        temp_k = temp_c + 273.15
        psat = saturation_pressure_water_pa(temp_c)
        dry_air_heated = dry_air0 * temp_k / t0_k
        heated_total = dry_air_heated + psat
        heated_gauge = heated_total - ATMOSPHERIC_PRESSURE_PA
        dry_air_when_hot_sealed = ATMOSPHERIC_PRESSURE_PA - psat
        cooled_total = dry_air_when_hot_sealed * t0_k / temp_k + psat0
        cooled_gauge = cooled_total - ATMOSPHERIC_PRESSURE_PA

        for fill in FILL_FRACTIONS:
            liquid_volume_ml = fill * CUP["usable_volume_ml"]
            gas_volume_ml = gas_reference_volume_ml - liquid_volume_ml
            gas_volume_m3 = gas_volume_ml * 1e-6
            case_base = f"thermal_T{temp_c:g}_F{fill:.2f}"
            section = "steam_trapped_air"
            common_notes = (
                "ideal gas plus saturated pure-water vapour in fixed gas volume; leakage, compliance, "
                "non-equilibrium condensation and beverage chemistry excluded"
            )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "headspace", "gas_volume_ml",
                gas_volume_ml, "mL", "R02;R11", common_notes,
            )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "cold_sealed_then_heated", "total_pressure_kpa",
                heated_total / 1000.0, "kPa(abs)", "R02;R11", common_notes,
            )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "cold_sealed_then_heated", "gauge_pressure_kpa",
                heated_gauge / 1000.0, "kPa(gauge)", "R02;R11", common_notes,
            )
            excess_ml = max(0.0, heated_gauge / ATMOSPHERIC_PRESSURE_PA * gas_volume_ml)
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "cold_sealed_then_heated", "constant_pressure_excess_gas_volume_ml",
                excess_ml, "mL_at_final_T_1atm", "R02;R11", common_notes,
            )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "cold_sealed_then_heated", "full_lid_plane_outward_force_n",
                heated_gauge * lid_plane_area_m2, "N", "R04;R11;R13",
                "force if the entire idealised 82 mm opening saw the unvented gauge pressure; real venting/leakage prevents this bound",
            )
            for ramp_s in HEAT_UP_RAMP_TIMES_S:
                add_thermal_metric(
                    rows, section, case_base, temp_c, fill, f"heat_ramp_{ramp_s:g}s", "mean_vent_flow_to_hold_1atm_ml_s",
                    excess_ml / ramp_s, "mL/s", "R02;R06;R11",
                    "average final-temperature gas volume rate; excludes liquid displacement, boiling transients and water-dragout",
                )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "hot_sealed_then_cooled_to_22C", "total_pressure_kpa",
                cooled_total / 1000.0, "kPa(abs)", "R02;R06;R11", common_notes,
            )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "hot_sealed_then_cooled_to_22C", "gauge_pressure_kpa",
                cooled_gauge / 1000.0, "kPa(gauge)", "R02;R06;R11", common_notes,
            )
            add_thermal_metric(
                rows, section, case_base, temp_c, fill, "hot_sealed_then_cooled_to_22C", "full_lid_plane_inward_force_n",
                -cooled_gauge * lid_plane_area_m2, "N", "R04;R06;R11;R13",
                "inward force bound if the whole 82 mm opening saw the vacuum; real ingress/leakage reduces it",
            )

            liquid_mass_kg = props["density_kg_m3"] * liquid_volume_ml * 1e-6
            heat_capacity_j_k = liquid_mass_kg * props["cp_j_kgk"]
            surface_area_m2 = cup_lateral_bottom_lid_area_m2()
            for u_value in LUMPED_U_W_M2K:
                ua = u_value * surface_area_m2
                power = ua * (temp_c - AMBIENT_C)
                tau_s = heat_capacity_j_k / ua if ua > 0 else float("inf")
                temp_after = AMBIENT_C + (temp_c - AMBIENT_C) * math.exp(-THERMAL_HOLD_SECONDS / tau_s)
                param = f"U={u_value:g}W_m2K"
                add_thermal_metric(
                    rows, "lumped_conduction_only", case_base, temp_c, fill, param, "surface_area_m2",
                    surface_area_m2, "m2", "R12",
                    "frustum side plus bottom plus one flat 82 mm lid-plane area; lid/cup layering not resolved",
                )
                add_thermal_metric(
                    rows, "lumped_conduction_only", case_base, temp_c, fill, param, "heat_loss_power_w",
                    power, "W", "R12",
                    "Qdot=UA DeltaT sensitivity coefficient only; U is not measured and evaporation is excluded",
                )
                add_thermal_metric(
                    rows, "lumped_conduction_only", case_base, temp_c, fill, param, "liquid_cooling_time_constant_min",
                    tau_s / 60.0, "min", "R12",
                    "liquid-only lumped capacitance; cup/lid thermal mass and evaporation excluded",
                )
                add_thermal_metric(
                    rows, "lumped_conduction_only", case_base, temp_c, fill, param, "temperature_after_30min_c",
                    temp_after, "degC", "R12",
                    "exponential lumped result for conduction-only sensitivity, not a baseline comparison",
                )
            for evap_g_min in EVAPORATION_RATES_G_MIN:
                evap_kg_s = evap_g_min / 1000.0 / 60.0
                evap_power = evap_kg_s * props["latent_heat_j_kg"]
                equivalent_drop = evap_power * THERMAL_HOLD_SECONDS / heat_capacity_j_k
                param = f"evap={evap_g_min:g}g_min"
                add_thermal_metric(
                    rows, "evaporation_sensitivity", case_base, temp_c, fill, param, "latent_heat_power_w",
                    evap_power, "W", "R12",
                    "prescribed evaporation sensitivity; mass-transfer coefficient/open area not validated",
                )
                add_thermal_metric(
                    rows, "evaporation_sensitivity", case_base, temp_c, fill, param, "constant_power_equivalent_drop_30min_c",
                    equivalent_drop, "degC", "R12",
                    "simple energy-equivalent temperature drop over 30 min, superposed only for sanity scale",
                )
    return rows


# -----------------------------------------------------------------------------
# Structural/thermal input matrix and CFD case plan
# -----------------------------------------------------------------------------


def structural_input_rows() -> List[Dict[str, Any]]:
    return [
        {
            "input_id": "S01",
            "input": "measured rim outer/inner profile, ovality, seam step and axial/radial datum",
            "current_status": "missing; shared reference-cup fields are null",
            "screening_value_or_uncertainty": "82 mm inner opening/90 mm outer rim are provisional only",
            "units": "mm",
            "why_needed": "seal land, retention interference, mesh geometry and tolerance regeneration",
            "linked_requirements": "R03;R04;R17;R21",
            "preferred_evidence": "multi-sample caliper/profile measurement with uncertainty",
        },
        {
            "input_id": "S02",
            "input": "wet/hot paper rim compliance, relaxation and friction against candidate polymer",
            "current_status": "missing",
            "screening_value_or_uncertainty": "friction coefficient only broad provisional 0.25-0.45",
            "units": "MPa, N/mm, dimensionless",
            "why_needed": "retention force, leakage contact pressure and crush avoidance",
            "linked_requirements": "R03;R04;R13;R19",
            "preferred_evidence": "temperature/wetness-conditioned coupon and rim compression/friction tests",
        },
        {
            "input_id": "S03",
            "input": "temperature- and time-dependent printed-material modulus, creep compliance and stress relaxation by print orientation",
            "current_status": "missing for actual filament/print process",
            "screening_value_or_uncertainty": "PETG room-temperature modulus order 2 GPa is only generic; HDT/Tg data are not creep curves",
            "units": "MPa, MPa^-1, s",
            "why_needed": "seal force decay and permanent deformation during 75/90 C thermal hold",
            "linked_requirements": "R03;R04;R13;R19",
            "preferred_evidence": "printed-specimen DMA/creep/stress-relaxation data in X-Y and Z orientations",
        },
        {
            "input_id": "S04",
            "input": "candidate polymer thermal conductivity, heat capacity, density and coefficient of thermal expansion as printed",
            "current_status": "base-resin/datasheet values only; printed porosity/orientation unresolved",
            "screening_value_or_uncertainty": "PETG datasheet thermal conductivity about 0.21 W/mK and CTE about 5.1e-5/K for one resin, not design data",
            "units": "W/(m K), J/(kg K), kg/m3, 1/K",
            "why_needed": "thermal soak time, lid temperature, expansion/interference and heat-loss partitioning",
            "linked_requirements": "R12;R13;R17",
            "preferred_evidence": "actual filament datasheet plus printed-part calibration",
        },
        {
            "input_id": "S05",
            "input": "water/coffee/milk contact angle, advancing/receding hysteresis and surface roughness on printed passages",
            "current_status": "missing for actual print/material/beverage",
            "screening_value_or_uncertainty": "screening uses 40/70/90/110 deg because published smooth PETG/PLA values around 70 deg vary with process",
            "units": "deg",
            "why_needed": "capillary retention, vent blocking, after-sip drainage and CFD wall boundary condition",
            "linked_requirements": "R01;R02;R05;R06;R08;R16",
            "preferred_evidence": "sessile-drop measurements on actual printed surfaces, clean and residue-contaminated",
        },
        {
            "input_id": "S06",
            "input": "beverage density, viscosity, surface tension and foam/residue behaviour at 22/60/75/90 C",
            "current_status": "missing; pure water used here",
            "screening_value_or_uncertainty": "milk proteins/surfactants can lower surface tension and clog small passages",
            "units": "kg/m3, Pa s, N/m",
            "why_needed": "drinking flow, glugging, capillarity, CFD phase properties and residue sensitivity",
            "linked_requirements": "R05;R06;R08;R11;R12;R16",
            "preferred_evidence": "measure representative black coffee and milk beverage, not just water",
        },
        {
            "input_id": "S07",
            "input": "valve/seal opening pressure, reseat pressure, hysteresis and effective leakage area",
            "current_status": "not defined because no final mechanism exists",
            "screening_value_or_uncertainty": "hydrostatic and steam tables supply pressure scales only",
            "units": "Pa, mm water, mm2",
            "why_needed": "closed-state leak resistance, controlled venting and pressure equalisation",
            "linked_requirements": "R01;R02;R06;R11;R22",
            "preferred_evidence": "bench pressure-decay/flow test of printed/assembly specimens",
        },
        {
            "input_id": "S08",
            "input": "user suction/effort envelope and acceptable drinking-flow trace",
            "current_status": "no acceptance threshold frozen",
            "screening_value_or_uncertainty": "2/5/8 mL/s are sensitivity rates, not pass criteria",
            "units": "Pa, mL/s",
            "why_needed": "distinguish controlled flow from jetting and vacuum-lock/glugging",
            "linked_requirements": "R05;R06;R07;R09",
            "preferred_evidence": "human-factors literature plus instrumented prototype tests",
        },
        {
            "input_id": "S09",
            "input": "as-printed dimensional variability, layer orientation, surface roughness and cleaning-induced wear",
            "current_status": "contract has only provisional dimensional-error envelope -0.2/0/+0.2 mm",
            "screening_value_or_uncertainty": "sub-mm crevices are especially uncertain with a 0.4 mm nozzle",
            "units": "mm",
            "why_needed": "minimum passage size, clogging margin, cleanability, seal repeatability and slicing validation",
            "linked_requirements": "R03;R15;R16;R17;R19;R21",
            "preferred_evidence": "A1 mini printed coupon metrology in final orientation/material",
        },
        {
            "input_id": "S10",
            "input": "baseline stock-lid mass/geometry/heat loss/leakage and cup-lid retention",
            "current_status": "missing; baseline not characterised",
            "screening_value_or_uncertainty": "no numerical superiority or comparative heat-retention claim possible",
            "units": "mixed",
            "why_needed": "R12 comparative heat retention and all baseline-difference metrics",
            "linked_requirements": "R01;R02;R03;R04;R05;R06;R08;R12",
            "preferred_evidence": "same-market physical baseline measurements under frozen protocol",
        },
        {
            "input_id": "S11",
            "input": "food-contact status, migration/surface contamination, cleaning chemistry and print-process additives",
            "current_status": "unresolved; no safe claim made",
            "screening_value_or_uncertainty": "outside fluid/thermal calculation scope",
            "units": "qualitative/compliance evidence",
            "why_needed": "finished-article suitability assessment and cleaning constraints",
            "linked_requirements": "R14;R15;R20",
            "preferred_evidence": "material manufacturer documentation plus independent food-contact assessment",
        },
    ]


def cfd_structural_case_plan() -> Dict[str, Any]:
    gravity_examples = []
    for angle in [0.0, 30.0, 45.0, 60.0, 90.0]:
        theta = math.radians(angle)
        gravity_examples.append(
            {
                "tilt_deg_from_upright_toward_positive_x": angle,
                "gravity_vector_m_s2_body_frame": [
                    rounded(GRAVITY_M_S2 * math.sin(theta), 6),
                    0.0,
                    rounded(-GRAVITY_M_S2 * math.cos(theta), 6),
                ],
                "note": "assumes z is cup-axis upward and positive x is the downward tilt side; mirror x for opposite tilt",
            }
        )

    return {
        "schema": "coffee-lid-fluid-thermal-case-plan-v1",
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "solver_run_performed": False,
        "reason": "preparation only; no final lid geometry exists and heavy solver jobs were forbidden in this worker brief",
        "openfoam14_incompressiblevof": {
            "can_establish_when_given_exact_geometry_and_validated_inputs": [
                "time-resolved macro-scale liquid/gas distribution and free-surface motion for an isothermal, incompressible two-fluid approximation",
                "signed liquid and gas fluxes through separately named sip, vent, rim-seal and other outlet patches",
                "relative design comparisons under identical mesh, boundary conditions, fluid properties and acceleration histories",
                "glugging/air-ingress intermittency and jetting only insofar as the resolved geometry, contact-angle model and boundary conditions represent them",
                "mass-balance error and mesh/time-step sensitivity when liquid inventory and cumulative patch fluxes are both recorded",
            ],
            "cannot_establish_by_itself": [
                "steam generation, evaporation/condensation, temperature-dependent material softening or heat retention because the solver is incompressible and isothermal",
                "paper-cup rim compliance, seal deformation, retention force, creep or incomplete mechanical closure",
                "sub-layer-scale roughness, print porosity, residue/foam chemistry and food-contact suitability",
                "physical McCafe fit or superiority while cup/baseline geometry and acceptance thresholds remain unmeasured/unfrozen",
                "a validation claim for a guessed final lid; each result is tied only to the exact exported geometry and inputs run",
            ],
            "source_notes": [
                "OpenFOAM documents incompressibleVoF as two incompressible, isothermal, immiscible fluids with a VOF phase-fraction method and a single mixture momentum equation.",
                "The solver source forms mixture mass flux rhoPhi from phase fluxes and densities; phase-specific flux names must be verified in the generated case output.",
            ],
        },
        "unit_conversion_requirements": {
            "base_solver_units": "SI internally: m, s, kg, Pa, m3/s even when OpenFOAM 14 accepts annotated input units",
            "examples": [
                {"quantity": "rim outer diameter", "cad_value": "90 mm", "si_value": 0.09, "si_unit": "m"},
                {"quantity": "small vent diameter", "cad_value": "1 mm", "si_value": 0.001, "si_unit": "m"},
                {"quantity": "usable volume", "cad_value": "350 mL", "si_value": 0.00035, "si_unit": "m3"},
                {"quantity": "drinking flow", "cad_value": "5 mL/s", "si_value": 5e-6, "si_unit": "m3/s"},
                {"quantity": "surface tension", "cad_value": "63.6 mN/m", "si_value": 0.0636, "si_unit": "N/m"},
            ],
            "checks_before_run": [
                "prefer explicit v14 units such as [mm]/[ml] or blockMesh units [mm]; otherwise use scale/convertToMeters 0.001 exactly once",
                "run foamUnits for any non-SI input and inspect checkMesh bounding boxes/volume against CAD values",
                "record whether viscosity is dynamic Pa s or kinematic m2/s; do not mix them",
            ],
        },
        "liquid_outlet_flux_and_mass_balance_plan": {
            "phase_inventory": "compute liquid volume inventory as sum(alpha.<liquid> * cellVolume) at every write/control interval; multiply by constant liquid density for mass",
            "patch_liquid_volume_flux": "orientedSum the phase flux field (expected alphaPhi.<liquid>, exact generated name to verify) on each outlet patch; phi alone is mixture volume flux and rhoPhi alone is mixture mass flux, so neither is sufficient for escaped liquid alone",
            "cumulative_escape": "trapezoidally integrate signed positive outward liquid volume flux separately for sip, vent, rim/seal and other patches; report mL and mg",
            "mass_balance_error_percent": "100*abs(initial_liquid_volume - final_liquid_volume - cumulative_outlet_volume + cumulative_inlet_volume)/initial_liquid_volume",
            "quality_target_from_contract": "0.5 percent of initial liquid mass for numerical screening, plus last-two-refinements metric change target 5 percent; these are not physical pass thresholds",
            "sign_control": "orient patches outward from cup/lid and run a trivial one-phase or static drainage sign test before production cases",
        },
        "contact_angle_plan": {
            "screening_angles_deg": CONTACT_ANGLES_DEG,
            "reason": "published printed/smooth PETG/PLA water contact angles are process-dependent, so a single 70-degree value is not defensible",
            "implementation": "use the installed OpenFOAM 14-compatible contact-angle boundary condition (alphaContactAngle/contactAngle as validated in a minimal case), starting with constant angle and then dynamic advancing/receding data if measured",
            "required_measurement": "advancing/receding angles for actual beverage on actual printed material after cleaning and residue exposure",
        },
        "tilt_and_acceleration_plan": {
            "static_tilt": "for a fixed cup mesh, rotate gravity in the body frame rather than remeshing; verify sign with a hydrostatic free-surface test",
            "gravity_vector_examples": gravity_examples,
            "slosh_input_from_contract": {
                "x_or_y_acceleration_m_s2": "a=1.5*min(t/0.5,1)*sin(2*pi*2*t), duration 10 s",
                "implementation_options": [
                    "OpenFOAM 14 fvModels acceleration model driven by a velocity function whose time derivative reproduces the prescribed frame acceleration",
                    "tabulated acceleration/moving-frame or moving-mesh approach if validated; record exact implementation because sign and mean-velocity drift errors are easy",
                ],
                "validation_before_candidate": "simple rectangular/cylindrical tank test comparing initial free-surface slope scale tan(theta) approximately a/g and checking mass conservation",
            },
        },
        "future_case_matrix": [
            {
                "case_id": "carry-upright",
                "requirements": ["R01", "R02"],
                "state": "closed/carry geometry",
                "duration_s": 30,
                "outputs": ["patch liquid fluxes", "inventory", "pressure at valve/seal probes"],
                "first_order_anchor": "zero static head at rim in the ideal upright model; nonzero leakage requires defects/dynamics/pressure",
            },
            {
                "case_id": "carry-slosh-x/y",
                "requirements": ["R01", "R02", "R04"],
                "state": "closed/carry geometry",
                "duration_s": 10,
                "outputs": ["escaped mass by path", "peak escape rate", "pressure/force probes", "mass balance"],
                "first_order_anchor": "rho*a*D pressure scale is about 100-125 Pa for water-like density across 82 mm at 1.5 m/s2, before amplification",
            },
            {
                "case_id": "tilt-hold-45",
                "requirements": ["R01", "R02", "R03"],
                "state": "closed/carry geometry",
                "duration_s": 10,
                "outputs": ["leakage by path", "wetted vent/seal time", "static pressure probes"],
                "first_order_anchor": "use hydrostatic_head.csv rows at 45 deg for quiescent head bounds",
            },
            {
                "case_id": "tip-over-90",
                "requirements": ["R01", "R02", "R03", "R04"],
                "state": "closed/carry geometry",
                "duration_s": 10,
                "outputs": ["escaped mass", "rim/vent exposure", "retention-load pressure probes"],
                "first_order_anchor": "use hydrostatic_head.csv rows at 90 deg; impact acceleration still missing",
            },
            {
                "case_id": "drink-30-45-60",
                "requirements": ["R05", "R06", "R08"],
                "state": "declared drinking geometry",
                "duration_s": "2 s ramp plus 5 s hold",
                "outputs": ["liquid flow trace", "air ingress continuity", "minimum pressure", "glug events", "peak velocity"],
                "first_order_anchor": "flow_air_scaling.csv shows area/pressure scaling, but user suction and passage submergence must be explicit",
            },
            {
                "case_id": "after-sip",
                "requirements": ["R08", "R15", "R16"],
                "state": "actual after-drinking geometry",
                "duration_s": "1 s return plus 5 s hold",
                "outputs": ["external drip mass", "retained puddle volume", "drainage time", "residue-prone low spots"],
                "first_order_anchor": "capillary_pressure.csv gives retention scales; CFD mesh cannot resolve unrepresented microtexture",
            },
        ],
        "structural_case_requirements": {
            "needed_solver_inputs_file": "structural_thermal_inputs.csv",
            "minimum_later_cases": [
                "cold and hot/wet rim compression/seal contact sensitivity",
                "retention/removal force at dimensional-error extremes without cup crush",
                "pressure/vacuum load deformation using vented pressure envelopes rather than unvented upper bounds",
                "thermal soak plus creep/stress relaxation at 60/75/90 C for final material/orientation",
                "repeat-cycle wear/incomplete-closure sensitivity",
            ],
            "uncertainty_rule": "do not use resin datasheet HDT/Tg alone as printed-part creep acceptance evidence",
        },
    }


def make_summary(
    hydro_rows: List[Dict[str, Any]],
    flow_rows: List[Dict[str, Any]],
    capillary_rows: List[Dict[str, Any]],
    thermal_rows: List[Dict[str, Any]],
) -> Dict[str, Any]:
    max_hydro = max(hydro_rows, key=lambda row: row["downstream_rim_pressure_pa"])
    max_tip = max(
        (row for row in hydro_rows if row["tilt_deg"] == 90.0),
        key=lambda row: row["downstream_rim_pressure_pa"],
    )

    def find_flow(passage: str, temp: float, q: float) -> Dict[str, Any]:
        return next(
            row
            for row in flow_rows
            if row["section"] == "liquid_drinking_opening"
            and row["passage_id"] == passage
            and row["temperature_c"] == temp
            and row["target_liquid_flow_ml_s"] == q
        )

    def find_air(passage: str, q: float) -> Dict[str, Any]:
        return next(
            row
            for row in flow_rows
            if row["section"] == "air_replacement_vent"
            and row["passage_id"] == passage
            and row["target_liquid_flow_ml_s"] == q
        )

    cap_example = next(
        row
        for row in capillary_rows
        if row["passage_id"] == "crevice_circle_d0p5"
        and row["temperature_c"] == 75.0
        and row["contact_angle_deg"] == 70.0
    )

    def thermal_metric(section: str, parameter: str, metric: str, temp: float, fill: float) -> float:
        row = next(
            item
            for item in thermal_rows
            if item["section"] == section
            and item["parameter"] == parameter
            and item["metric"] == metric
            and item["temperature_c"] == temp
            and item["fill_fraction"] == fill
        )
        return float(row["value"])

    key_examples = {
        "maximum_downstream_rim_static_head_in_matrix": {
            "case_id": max_hydro["case_id"],
            "head_mm": max_hydro["downstream_rim_head_mm"],
            "pressure_pa": max_hydro["downstream_rim_pressure_pa"],
        },
        "maximum_tipover90_downstream_rim_static_head": {
            "case_id": max_tip["case_id"],
            "head_mm": max_tip["downstream_rim_head_mm"],
            "pressure_pa": max_tip["downstream_rim_pressure_pa"],
        },
        "drinking_pressure_required_at_5ml_s_60C_pa": {
            passage: find_flow(passage, 60.0, 5.0)["required_total_pa"]
            for passage in ["circle_d3", "circle_d4", "circle_d6", "slot_3x8"]
        },
        "air_vent_pressure_required_when_replacing_5ml_s_pa": {
            passage: find_air(passage, 5.0)["required_total_pa"]
            for passage in ["vent_circle_d1", "vent_circle_d2", "vent_slot_1x5"]
        },
        "capillary_example_d0p5mm_theta70_75C": {
            "signed_pressure_pa": cap_example["signed_capillary_pressure_pa"],
            "abs_head_mm_water": cap_example["abs_capillary_head_mm_water"],
        },
        "sealed_heating_gauge_at_90C_kpa": thermal_metric(
            "steam_trapped_air", "cold_sealed_then_heated", "gauge_pressure_kpa", 90.0, 0.8
        ),
        "hot_sealed_cooling_vacuum_from_90C_kpa": thermal_metric(
            "steam_trapped_air", "hot_sealed_then_cooled_to_22C", "gauge_pressure_kpa", 90.0, 0.8
        ),
        "lumped_heat_loss_U4_90C_fill0p8_w": thermal_metric(
            "lumped_conduction_only", "U=4W_m2K", "heat_loss_power_w", 90.0, 0.8
        ),
        "evaporation_power_0p5g_min_90C_fill0p8_w": thermal_metric(
            "evaporation_sensitivity", "evap=0.5g_min", "latent_heat_power_w", 90.0, 0.8
        ),
    }

    return {
        "schema": "coffee-lid-fluid-thermal-first-order-summary-v1",
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "python": sys.version,
        "platform": platform.platform(),
        "scope": "lightweight first-order preparation only; no CFD/structural solver, final geometry, print or physical validation",
        "inputs": {
            "cup": CUP,
            "temperatures_c": TEMPERATURES_C,
            "fill_fractions": FILL_FRACTIONS,
            "tilt_angles_deg": TILT_ANGLES_DEG,
            "passage_length_mm": PASSAGE_LENGTH_MM,
            "liquid_discharge_coefficient": LIQUID_DISCHARGE_COEFFICIENT,
            "air_discharge_coefficient": AIR_DISCHARGE_COEFFICIENT,
            "target_drinking_flows_ml_s": TARGET_DRINKING_FLOWS_ML_S,
            "pressure_heads_mm_water": PRESSURE_HEADS_MM_WATER,
            "contact_angles_deg": CONTACT_ANGLES_DEG,
            "air_reference": AIR_REFERENCE,
            "ambient_c": AMBIENT_C,
            "initial_headspace_rh": INITIAL_HEADSPACE_RH,
            "additional_lid_gas_volume_ml": ADDITIONAL_LID_GAS_VOLUME_ML,
            "lumped_u_w_m2k": LUMPED_U_W_M2K,
            "evaporation_rates_g_min": EVAPORATION_RATES_G_MIN,
        },
        "key_examples": key_examples,
        "critical_uncertainties": [
            "reference cup and baseline lid are unmeasured; dimensions are provisional",
            "coffee/milk fluid properties, foam, residue and printed contact-angle hysteresis are unknown",
            "user suction, lip sealing, passage submergence and valve geometry are undefined",
            "dynamic slosh/impact amplification and cup/lid compliance are outside the quasi-static model",
            "steam model is an ideal fixed-volume bound, not a prediction of real vented pressure",
            "PETG/PLA hot creep and food-contact suitability remain unresolved; material selection is open",
        ],
        "sources": SOURCES,
    }


def write_json(path: Path, payload: Dict[str, Any]) -> None:
    with path.open("w", encoding="utf-8") as handle:
        json.dump(payload, handle, indent=2, sort_keys=False)
        handle.write("\n")


def run(output_dir: Path, slice_count: int) -> List[Path]:
    output_dir.mkdir(parents=True, exist_ok=True)
    started = time.perf_counter()

    hydro_rows = make_hydrostatic_rows(slice_count)
    flow_rows = make_flow_air_rows()
    capillary_rows = make_capillary_rows()
    thermal_rows = make_thermal_rows()
    structural_rows = structural_input_rows()
    case_plan = cfd_structural_case_plan()
    summary = make_summary(hydro_rows, flow_rows, capillary_rows, thermal_rows)

    outputs = {
        "hydrostatic_head.csv": hydro_rows,
        "flow_air_scaling.csv": flow_rows,
        "capillary_pressure.csv": capillary_rows,
        "thermal_results.csv": thermal_rows,
        "structural_thermal_inputs.csv": structural_rows,
    }
    written: List[Path] = []
    for filename, rows in outputs.items():
        path = output_dir / filename
        write_csv(path, rows)
        written.append(path)

    case_plan_path = output_dir / "cfd_structural_case_plan.json"
    write_json(case_plan_path, case_plan)
    written.append(case_plan_path)

    summary["runtime_seconds"] = rounded(time.perf_counter() - started, 6)
    summary["output_files"] = [path.name for path in written] + ["first_order_summary.json"]
    summary_path = output_dir / "first_order_summary.json"
    write_json(summary_path, summary)
    written.append(summary_path)
    return written


def parse_args(argv: Sequence[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Compute lightweight first-order coffee-lid fluid/thermal screening tables."
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path(__file__).resolve().parent,
        help="Directory for CSV/JSON outputs (default: script directory).",
    )
    parser.add_argument(
        "--slice-count",
        type=int,
        default=480,
        help="Axial integration slices for tilted hydrostatics (default: 480).",
    )
    return parser.parse_args(argv)


def main(argv: Sequence[str] | None = None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    if args.slice_count < 100:
        raise ValueError("slice-count must be at least 100 for a useful hydrostatic integration")
    written = run(args.output_dir, args.slice_count)
    print(f"wrote {len(written)} lightweight preparation output files:")
    for path in written:
        print(f"  {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
