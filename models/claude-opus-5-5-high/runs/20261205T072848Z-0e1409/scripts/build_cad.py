"""Build CL-1, run geometry checks and export STEP/STL/assembly + section plots.

Run from the repository root:
  wsl --distribution Ubuntu-24.04 --exec coffee-engineering python \
      models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/build_cad.py
Outputs: RR/exports/*, RR/evidence/cad/*. Exit code 1 if a hard check fails.
"""
import hashlib
import json
import math
import os
import sys

import cadquery as cq
import numpy as np
import trimesh
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RR, "design"))
import params as P  # noqa: E402
import cl1_cad as C  # noqa: E402

EXP = os.path.join(RR, "exports")
EVD = os.path.join(RR, "evidence", "cad")
os.makedirs(EXP, exist_ok=True)
os.makedirs(EVD, exist_ok=True)
TOL, ATOL = 0.01, 0.1   # STL linear (mm) / angular (rad) tolerance


def sha(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        h.update(f.read())
    return h.hexdigest()


def solid_info(wp):
    shp = wp.val()
    solids = wp.solids().vals()
    bb = shp.BoundingBox()
    return {"valid": bool(shp.isValid()), "n_solids": len(solids),
            "volume_mm3": round(shp.Volume(), 2),
            "bbox_mm": [round(v, 3) for v in (bb.xmin, bb.ymin, bb.zmin, bb.xmax, bb.ymax, bb.zmax)]}


def inter_vol(a, b):
    try:
        return round(a.intersect(b).val().Volume(), 3)
    except Exception as e:  # empty intersection raises in some OCC builds
        return 0.0 if "Null" in str(e) or "empty" in str(e).lower() else f"error: {e}"


def mesh_check(stl):
    m = trimesh.load(stl)
    return {"faces": int(len(m.faces)), "watertight": bool(m.is_watertight),
            "winding_consistent": bool(m.is_winding_consistent),
            "volume_mm3": round(float(m.volume), 2), "euler": int(m.euler_number),
            "bodies": int(len(trimesh.graph.connected_components(
                m.face_adjacency, nodes=np.arange(len(m.faces)), engine="scipy")))}


def main():
    report = {"revision": P.REVISION, "units": "mm", "frame": "z=0 at assumed rim crown; CARRY state (ring locked, shutter closed)"}
    body = C.build_body()
    ring_unlocked = C.build_ring(0.0)
    ring_locked = C.build_ring(P.CAM_TWIST_DEG)
    shutter_closed = C.build_shutter(0.0)
    shutter_open = C.build_shutter(P.SHUTTER_OPEN_DEG)
    cup = C.build_cup_fixture()

    parts = {"cl1_body": body, "cl1_cam_ring": ring_unlocked, "cl1_shutter": shutter_closed,
             "cup_fixture_ASSUMED": cup}
    report["parts"] = {}
    hard_fail = []
    for name, wp in parts.items():
        info = solid_info(wp)
        step = os.path.join(EXP, f"{name}.step")
        stl = os.path.join(EXP, f"{name}.stl")
        cq.exporters.export(wp, step)
        cq.exporters.export(wp, stl, tolerance=TOL, angularTolerance=ATOL)
        info["mesh"] = mesh_check(stl)
        info["step_sha256"], info["stl_sha256"] = sha(step), sha(stl)
        if name != "cup_fixture_ASSUMED":
            dens = P.DENSITY_PETG
            info["mass_g_petg_solid"] = round(info["volume_mm3"] * dens, 2)
            info["mass_g_pp_solid"] = round(info["volume_mm3"] * P.DENSITY_PP, 2)
            if not (info["valid"] and info["n_solids"] == 1 and info["mesh"]["watertight"]
                    and info["mesh"]["winding_consistent"]):
                hard_fail.append(name)
            bb = info["bbox_mm"]
            info["fits_A1_mini_180"] = all(bb[i + 3] - bb[i] < 180 for i in range(3))
        report["parts"][name] = info

    # print-orientation STLs (body + shutter flipped so their flat top face is on the bed)
    flips = {"cl1_body_print": body.rotate((0, 0, 0), (1, 0, 0), 180),
             "cl1_shutter_print": shutter_closed.rotate((0, 0, 0), (1, 0, 0), 180),
             "cl1_cam_ring_print": ring_unlocked}
    report["print_stl"] = {}
    for name, wp in flips.items():
        bb = wp.val().BoundingBox()
        wp = wp.translate((0, 0, -bb.zmin))
        stl = os.path.join(EXP, f"{name}.stl")
        cq.exporters.export(wp, stl, tolerance=TOL, angularTolerance=ATOL)
        report["print_stl"][name] = {"sha256": sha(stl), "height_mm": round(bb.zlen, 2), **mesh_check(stl)}

    # interference / clearance checks (volumes in mm^3)
    report["interference_mm3"] = {
        "body_vs_cup (expected: seal-skirt tip interference only)": inter_vol(body, cup),
        "body_vs_ring_unlocked (expected 0)": inter_vol(body, ring_unlocked),
        "body_vs_ring_locked (expected >0: rigid-CAD overlap = finger deflection demand)": inter_vol(body, ring_locked),
        "body_vs_shutter_closed (expected ~0)": inter_vol(body, shutter_closed),
        "body_vs_shutter_open (expected ~0)": inter_vol(body, shutter_open),
        "ring_locked_vs_cup (expected 0)": inter_vol(ring_locked, cup),
    }
    # analytic geometry facts
    deck_bot = P.DECK_Z - P.DECK_T
    r_tip = P.cup_inner_r(P.SEAL_LIP_Z) + P.SEAL_LIP_INTERF
    report["key_dimensions_mm"] = {
        "overall_OD": round(2 * (P.RING_OD_R + 0.6), 2),
        "height_above_rim_crown": P.DECK_Z + P.SEAL_RIDGE_H + P.SHUTTER_T,
        "seal_skirt_tip_r": round(r_tip, 3),
        "cup_inner_r_at_seal": round(P.cup_inner_r(P.SEAL_LIP_Z), 3),
        "hook_inner_r_rest": P.HOOK_INNER_R_REST,
        "hook_inner_r_locked": P.HOOK_INNER_R_LOCKED,
        "hook_engagement_locked_nominal": round(P.CUP_RIM_OD / 2 - P.HOOK_INNER_R_LOCKED, 3),
        "hook_engagement_locked_min_rim": round(P.CUP_RIM_OD_RANGE[0] / 2 - P.HOOK_INNER_R_LOCKED, 3),
        "hook_engagement_locked_max_rim": round(P.CUP_RIM_OD_RANGE[1] / 2 - P.HOOK_INNER_R_LOCKED, 3),
        "finger_inner_face_locked_r_vs_max_bead_r": [P.FINGER_INNER_R - P.CAM_LIFT, P.CUP_RIM_OD_RANGE[1] / 2],
        "hook_to_neck_clearance_locked": round(P.HOOK_INNER_R_LOCKED - P.CUP_NECK_OD / 2, 3),
        "insertion_clearance_rest_vs_max_rim": round(P.HOOK_INNER_R_REST - P.CUP_RIM_OD_RANGE[1] / 2, 3),
        "finger_free_length": P.FINGER_LEN,
        "finger_width": P.FINGER_W,
        "finger_root_bending_strain_pct_cantilever_estimate": round(100 * 1.5 * P.FINGER_T * P.CAM_LIFT /
                                                                   (deck_bot - (P.FINGER_BOTTOM_Z + 1.5)) ** 2, 2),
        "spout_area_mm2": round(math.radians(P.SPOUT_SPAN_DEG) / 2 * (P.SPOUT_R_OUT ** 2 - P.SPOUT_R_IN ** 2), 2),
        "vent_area_mm2": round(math.pi * P.VENT_D ** 2 / 4, 3),
        "slot_to_lid_edge": round(P.RING_OD_R - P.SPOUT_R_OUT, 2),
        "slot_to_cup_rim_outer": round(P.CUP_RIM_OD / 2 - P.SPOUT_R_OUT, 2),
    }
    # internal volume displaced below the rim crown by lid parts inside the cup (approx.)
    report["hard_fail"] = hard_fail

    # assembly exports (carry state, drink state, exploded)
    def assy(state):
        a = cq.Assembly(name=f"CL1_{state}")
        ring = ring_locked if state != "unlocked" else ring_unlocked
        sh = shutter_open if state == "drink" else shutter_closed
        a.add(cup, name="cup_fixture_ASSUMED", color=cq.Color(0.9, 0.85, 0.7, 0.4))
        a.add(body, name="cl1_body", color=cq.Color(0.2, 0.4, 0.8))
        a.add(ring, name="cl1_cam_ring", color=cq.Color(0.9, 0.4, 0.1))
        a.add(sh, name="cl1_shutter", color=cq.Color(0.2, 0.7, 0.3))
        return a
    for st in ("carry", "drink", "unlocked"):
        p = os.path.join(EXP, f"cl1_assembly_{st}.step")
        assy(st).save(p)
        report.setdefault("assemblies", {})[st] = sha(p)
    ex = cq.Assembly(name="CL1_exploded")
    ex.add(cup, name="cup_fixture_ASSUMED", color=cq.Color(0.9, 0.85, 0.7, 0.4))
    ex.add(ring_unlocked.translate((0, 0, 30)), name="cl1_cam_ring", color=cq.Color(0.9, 0.4, 0.1))
    ex.add(body.translate((0, 0, 55)), name="cl1_body", color=cq.Color(0.2, 0.4, 0.8))
    ex.add(shutter_closed.translate((0, 0, 80)), name="cl1_shutter", color=cq.Color(0.2, 0.7, 0.3))
    p = os.path.join(EXP, "cl1_assembly_exploded.step")
    ex.save(p)
    report["assemblies"]["exploded"] = sha(p)

    # section plots through the spout/vent plane (y = 0) and through a finger
    sections(body, ring_locked, ring_unlocked, shutter_closed, shutter_open, cup)
    exploded_plot(body, ring_unlocked, shutter_closed, cup)

    with open(os.path.join(EVD, "cad_report.json"), "w") as f:
        json.dump(report, f, indent=2)
    print(json.dumps(report, indent=2))
    return 1 if hard_fail else 0


def tm(wp):
    v, t = wp.val().tessellate(0.02, 0.2)
    return trimesh.Trimesh(np.array([[p.x, p.y, p.z] for p in v]), np.array(t), process=True)


def plot_section(ax, mesh, origin, normal, color, label, axis_dirs):
    sec = mesh.section(plane_origin=origin, plane_normal=normal)
    if sec is None:
        return
    u, w = axis_dirs
    for ent in sec.entities:
        pts = sec.vertices[ent.points]
        ax.plot(pts @ u, pts @ w, color=color, lw=0.8)
    ax.plot([], [], color=color, label=label)


def sections(body, ring_l, ring_u, sh_c, sh_o, cup):
    meshes = {"body": (tm(body), "tab:blue"), "ring (locked)": (tm(ring_l), "tab:orange"),
              "shutter (closed)": (tm(sh_c), "tab:green"), "cup fixture (ASSUMED)": (tm(cup), "0.5")}
    fig, axs = plt.subplots(1, 2, figsize=(16, 6))
    ax = axs[0]
    for lab, (m, c) in meshes.items():
        plot_section(ax, m, [0, 0, 0], [0, 1, 0], c, lab, (np.array([1, 0, 0]), np.array([0, 0, 1])))
    ax.set_aspect("equal"); ax.set_xlim(-55, 55); ax.set_ylim(-20, 22)
    ax.set_title(f"CL-1 {P.REVISION} section y=0 (spout +x, vent -x), CARRY state, mm"); ax.legend(fontsize=7, loc="lower center")
    ax.grid(alpha=0.3)
    ax = axs[1]
    a = math.radians(C.finger_angles()[0])
    n = np.array([-math.sin(a), math.cos(a), 0.0])
    u = np.array([math.cos(a), math.sin(a), 0.0])
    for lab, (m, c) in meshes.items():
        plot_section(ax, m, [0, 0, 0], n, c, lab, (u, np.array([0, 0, 1])))
    mu = tm(ring_u)
    plot_section(ax, mu, [0, 0, 0], n, "tab:red", "ring (UNLOCKED)", (u, np.array([0, 0, 1])))
    ax.set_aspect("equal"); ax.set_xlim(38, 54); ax.set_ylim(-9, 19)
    ax.set_title("Detail through finger centre: rigid CAD (finger not deflected); locked lobe overlaps finger by CAM_LIFT")
    ax.legend(fontsize=7); ax.grid(alpha=0.3)
    fig.tight_layout(); fig.savefig(os.path.join(EVD, "section_views.png"), dpi=140); plt.close(fig)

    # top view of shutter states
    fig, axs = plt.subplots(1, 2, figsize=(12, 6))
    for ax, sh, ttl in ((axs[0], sh_c, "CARRY: shutter closed"), (axs[1], sh_o, "DRINK: shutter open (+50 deg)")):
        for lab, (m, c) in {"body": (tm(body), "tab:blue"), "shutter": (tm(sh), "tab:green")}.items():
            plot_section(ax, m, [0, 0, P.DECK_Z - 0.3], [0, 0, 1], c, lab + " @ z=7.7", (np.array([1, 0, 0]), np.array([0, 1, 0])))
            plot_section(ax, m, [0, 0, P.DECK_Z + 1.0], [0, 0, 1], c, lab + " @ z=9.0", (np.array([1, 0, 0]), np.array([0, 1, 0])))
        ax.set_aspect("equal"); ax.set_title(ttl + " (top view sections, mm)"); ax.grid(alpha=0.3); ax.legend(fontsize=7)
    fig.tight_layout(); fig.savefig(os.path.join(EVD, "top_views.png"), dpi=130); plt.close(fig)


def exploded_plot(body, ring, sh, cup):
    fig = plt.figure(figsize=(8, 9))
    ax = fig.add_subplot(111, projection="3d")
    for wp, dz, c in ((cup, 0, "0.7"), (ring, 30, "tab:orange"), (body, 55, "tab:blue"), (sh, 80, "tab:green")):
        m = tm(wp)
        m.apply_translation([0, 0, dz])
        if len(m.faces) > 60000:
            m = m.simplify_quadric_decimation(face_count=60000) if hasattr(m, "simplify_quadric_decimation") else m
        ax.plot_trisurf(m.vertices[:, 0], m.vertices[:, 1], m.faces, m.vertices[:, 2], color=c, alpha=0.6, lw=0)
    ax.set_box_aspect((1, 1, 1.9)); ax.set_title("CL-1 exploded (cup = ASSUMED fixture), mm")
    ax.view_init(elev=18, azim=-60)
    fig.savefig(os.path.join(EVD, "exploded_view.png"), dpi=120); plt.close(fig)


if __name__ == "__main__":
    sys.exit(main())
