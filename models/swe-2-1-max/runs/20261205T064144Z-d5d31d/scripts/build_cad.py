#!/usr/bin/env python3
import argparse
import csv
import hashlib
import json
import math
import sys
from pathlib import Path

import cadquery as cq
from cadquery import exporters

RUN_ROOT = Path(__file__).resolve().parents[1]
PARAM_PATH = RUN_ROOT / "design" / "parameters.json"


def load_params():
    return json.loads(PARAM_PATH.read_text(encoding="utf-8"))


def cyl(radius, height, z0=0.0):
    return cq.Workplane("XY").circle(radius).extrude(height).translate((0, 0, z0))


def ring(outer_radius, inner_radius, height, z0=0.0):
    return cyl(outer_radius, height, z0).cut(cyl(inner_radius, height + 2.0, z0 - 1.0))


def box(dx, dy, dz, center, angle_deg=0.0):
    obj = cq.Workplane("XY").box(dx, dy, dz)
    if angle_deg:
        obj = obj.rotate((0, 0, 0), (0, 0, 1), angle_deg)
    return obj.translate(center)


def radial_slot_cut(radius_from_axis, radial_width, tangential_width, z0, height):
    return box(
        radial_width,
        tangential_width,
        height,
        (radius_from_axis, 0.0, z0 + height / 2.0),
    )


def rectangular_frame(center_x, center_y, radial_width, tangential_width, lip_width, height, z0):
    outer = box(radial_width + 2 * lip_width, tangential_width + 2 * lip_width, height, (center_x, center_y, z0 + height / 2))
    inner = box(radial_width, tangential_width, height + 2, (center_x, center_y, z0 + height / 2 - 1))
    return outer.cut(inner)


def union_all(parts):
    out = parts[0]
    for part in parts[1:]:
        out = out.union(part)
    return out.clean()


def make_reference_cup(p):
    c = p["cup"]
    outer_bottom = c["bottom_inner_radius"] + c["wall_thickness"]
    outer_top = c["rim_inner_opening_radius"] + c["wall_thickness"]
    cone = cq.Workplane("XY").add(cq.Solid.makeCone(outer_bottom, outer_top, c["cup_height"])).translate((0, 0, -c["cup_height"]))
    major = (c["rim_outer_radius"] + c["rim_inner_opening_radius"]) / 2.0
    minor = (c["rim_outer_radius"] - c["rim_inner_opening_radius"]) / 2.0
    rim = cq.Workplane("XY").add(cq.Solid.makeTorus(major, minor)).translate((0, 0, -minor))
    return cone.union(rim).clean()


def make_lid_body(p):
    r = p["rim_interface"]
    v = p["valve"]
    deck = cyl(r["body_outer_radius"] - 1.2, v["deck_top_z"], 0.0)
    skirt = ring(
        r["body_outer_radius"],
        r["skirt_inner_radius"],
        r["skirt_depth_below_rim"],
        -r["skirt_depth_below_rim"],
    )
    plug = cyl(r["seal_insert_inner_radius"], 1.0, -1.0)
    bead_inner = p["cup"]["rim_outer_radius"] - r["snap_bead_radial_interference"]
    bead = ring(r["skirt_inner_radius"], bead_inner, r["snap_bead_height"], -4.9)
    body = union_all([deck, skirt, plug, bead])

    for i in range(r["flex_slot_count"]):
        angle = i * 360.0 / r["flex_slot_count"]
        slot = box(
            r["skirt_thickness"] + 1.6,
            r["flex_slot_width"],
            r["skirt_depth_below_rim"] - 0.4,
            (r["body_outer_radius"] - r["skirt_thickness"] / 2.0, 0.0, -r["skirt_depth_below_rim"] / 2.0 - 0.1),
            angle,
        )
        body = body.cut(slot)

    pr = v["port_radius_from_axis"]
    liquid_cut = radial_slot_cut(
        pr,
        v["liquid_slot_radial_width"],
        v["liquid_slot_tangential_width"],
        -0.8,
        v["deck_top_z"] + 1.2,
    )
    body = body.cut(liquid_cut)
    vent_cut = cyl(v["vent_hole_radius"], v["deck_top_z"] + 1.2, -0.8).translate((-pr, 0, 0))
    body = body.cut(vent_cut)

    socket_depth = 3.4
    socket = cyl(v["pilot_socket_clearance_radius"], socket_depth, v["deck_top_z"] - socket_depth)
    body = body.cut(socket)

    tower_x = v["vent_tower_x"]
    tower_h = v["vent_tower_height_above_deck"]
    tower_outer = v["vent_tower_outer_radius"]
    tower_inner = v["vent_tower_inner_radius"]
    tower = cyl(tower_outer, tower_h, v["deck_top_z"]).translate((tower_x, 0, 0))
    cap = cyl(tower_outer + 0.6, 1.1, v["deck_top_z"] + tower_h).translate((tower_x, 0, 0))
    body = body.union(tower).union(cap)
    vent_bore = cyl(tower_inner, v["deck_top_z"] + tower_h + 0.6, -0.8).translate((tower_x, 0, 0))
    body = body.cut(vent_bore)
    side_window = box(
        4.8,
        5.6,
        2.4,
        (tower_x - tower_outer + 0.8, 0, v["deck_top_z"] + tower_h - 1.4),
    )
    body = body.cut(side_window)

    stop_radius = v["dial_radius"] + 2.5
    for stop_angle in (40.0, 95.0):
        theta = math.radians(stop_angle)
        sx = stop_radius * math.cos(theta)
        sy = stop_radius * math.sin(theta)
        stop = box(
            3.5,
            4.0,
            5.0,
            (sx, sy, v["deck_top_z"] + 2.5),
            stop_angle,
        )
        body = body.union(stop)
    return body.clean()


def make_valve_gasket(p):
    v = p["valve"]
    z0 = v["deck_top_z"]
    gasket = ring(v["gasket_radius"], v["pilot_socket_clearance_radius"] + 0.15, v["gasket_thickness"], z0)
    pr = v["port_radius_from_axis"]
    liquid_cut = radial_slot_cut(
        pr,
        v["liquid_slot_radial_width"],
        v["liquid_slot_tangential_width"],
        z0 - 0.4,
        v["gasket_thickness"] + 0.8,
    )
    gasket = gasket.cut(liquid_cut)
    vent_cut = cyl(v["vent_hole_radius"], v["gasket_thickness"] + 0.8, z0 - 0.4).translate((-pr, 0, 0))
    gasket = gasket.cut(vent_cut)

    lip_z = z0 + v["gasket_thickness"]
    liquid_lip = rectangular_frame(
        pr,
        0,
        v["liquid_slot_radial_width"],
        v["liquid_slot_tangential_width"],
        v["gasket_lip_width"],
        v["gasket_lip_height"],
        lip_z,
    )
    vent_lip = ring(
        v["vent_hole_radius"] + v["gasket_lip_width"],
        v["vent_hole_radius"],
        v["gasket_lip_height"],
        lip_z,
    ).translate((-pr, 0, 0))
    return gasket.union(liquid_lip).union(vent_lip).clean()


def make_dial(p):
    v = p["valve"]
    bottom = v["dial_bottom_z"]
    top = bottom + v["dial_thickness"]
    dial = cyl(v["dial_radius"], v["dial_thickness"], bottom)
    hub_height = bottom - v["pilot_hub_bottom_z"]
    hub = cyl(v["pilot_hub_radius"], hub_height, v["pilot_hub_bottom_z"])
    barb = ring(v["pilot_hub_radius"] + 0.55, v["pilot_hub_radius"] - 0.1, 0.5, v["pilot_hub_bottom_z"] + 0.35)
    dial = union_all([dial, hub, barb])

    slot_len = hub_height - 0.7
    for angle in (0.0, 90.0):
        hub_slot = box(
            v["pilot_hub_radius"] * 2 + 1.0,
            0.55,
            slot_len,
            (0, 0, v["pilot_hub_bottom_z"] + slot_len / 2),
            angle,
        )
        dial = dial.cut(hub_slot)

    pr = v["port_radius_from_axis"]
    liquid_cut = radial_slot_cut(
        pr,
        v["liquid_slot_radial_width"],
        v["liquid_slot_tangential_width"],
        bottom - 0.5,
        v["dial_thickness"] + 1.0,
    )
    dial = dial.cut(liquid_cut)
    vent_cut = box(
        6.0,
        8.0,
        v["dial_thickness"] + 1.0,
        (-pr, 0, bottom - 0.5 + (v["dial_thickness"] + 1.0) / 2.0),
    )
    dial = dial.cut(vent_cut)

    trough_length = v["dial_radius"] - v["drinking_trough_start_radius"]
    trough_center_x = v["drinking_trough_start_radius"] + trough_length / 2.0
    trough = box(
        trough_length + 1.0,
        v["drinking_trough_width"],
        v["drinking_trough_depth"],
        (trough_center_x, 0, top - v["drinking_trough_depth"] / 2.0),
    )
    dial = dial.cut(trough)

    tab_radius = v["dial_radius"] + 1.5
    index_tab = box(
        5.0,
        5.0,
        v["dial_thickness"],
        (0, tab_radius, bottom + v["dial_thickness"] / 2.0),
        90.0,
    )
    dial = dial.union(index_tab)
    return dial.clean()


def make_rim_seal_insert(p):
    r = p["rim_interface"]
    base = ring(r["seal_insert_outer_radius"], r["seal_insert_inner_radius"], r["seal_insert_thickness"], -r["seal_insert_thickness"])
    lip_overlap = 0.15
    lip = ring(
        r["seal_insert_inner_radius"],
        r["seal_insert_inner_radius"] - 0.65,
        r["seal_insert_lip_height"] + lip_overlap,
        -r["seal_insert_thickness"] - r["seal_insert_lip_height"] + lip_overlap,
    )
    return base.union(lip).clean()


def make_fit_gauge(p):
    nominal = p["cup"]["rim_outer_radius"] + 0.2
    gauge = ring(nominal + 7.0, nominal, 4.0, -4.0)
    grip_a = box(12.0, 24.0, 4.0, (nominal + 10.0, 0, -2.0))
    grip_b = box(12.0, 24.0, 4.0, (-nominal - 10.0, 0, -2.0))
    return gauge.union(grip_a).union(grip_b).clean()


def transformed(part, dz=0.0, rot_z_deg=0.0):
    out = part
    if rot_z_deg:
        out = out.rotate((0, 0, 0), (0, 0, 1), rot_z_deg)
    if dz:
        out = out.translate((0, 0, dz))
    return out


def print_oriented(part, flip_x=False):
    out = part.rotate((0, 0, 0), (1, 0, 0), 180.0) if flip_x else part
    bb = out.val().BoundingBox()
    return out.translate((0, 0, -bb.zmin))


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def export_part(part, name, outdir, tolerance, angular, export_stl=True):
    step = outdir / f"{name}.step"
    stl = outdir / f"{name}.stl" if export_stl else None
    exporters.export(part, str(step), tolerance=tolerance, angularTolerance=angular, unit="MM")
    if export_stl:
        exporters.export(part, str(stl), tolerance=tolerance, angularTolerance=angular)
    return step, stl


def solid_metrics(name, part, step, stl):
    vals = part.solids().vals() if hasattr(part, "solids") else []
    shape = part.val() if hasattr(part, "val") else part
    bb = shape.BoundingBox()
    return {
        "name": name,
        "solid_count": len(vals),
        "volume_mm3": shape.Volume(),
        "bbox_mm": {
            "x": [bb.xmin, bb.xmax],
            "y": [bb.ymin, bb.ymax],
            "z": [bb.zmin, bb.zmax],
        },
        "step": {"path": step.name, "sha256": sha256(step), "size_bytes": step.stat().st_size},
        "stl": ({"path": stl.name, "sha256": sha256(stl), "size_bytes": stl.stat().st_size} if stl else None),
    }


def build(output_dir=None):
    p = load_params()
    outdir = Path(output_dir) if output_dir else RUN_ROOT / "exports" / "candidate-v01"
    outdir.mkdir(parents=True, exist_ok=True)
    tolerance = p["manufacturing"]["export_linear_tolerance_mm"]
    angular = math.radians(p["manufacturing"]["export_angular_tolerance_deg"])

    parts = {
        "lid_body": make_lid_body(p),
        "valve_gasket_tpu": make_valve_gasket(p),
        "rotary_dial": make_dial(p),
        "rim_seal_insert_tpu": make_rim_seal_insert(p),
        "rim_fit_gauge": make_fit_gauge(p),
        "reference_cup_placeholder_not_measured": make_reference_cup(p),
    }

    manifest = {
        "schema_version": 1,
        "candidate_id": "rotary-planar-twinport-v01",
        "parameter_file_sha256": sha256(PARAM_PATH),
        "coordinate_system": p["coordinate_system"],
        "parameter_status": p["parameter_status"],
        "export_tolerances": {"linear_mm": tolerance, "angular_rad": angular},
        "parts": [],
    }

    exported = {}
    for name, part in parts.items():
        print(f"exporting {name}", flush=True)
        export_stl = name != "reference_cup_placeholder_not_measured"
        step, stl = export_part(part, name, outdir, tolerance, angular, export_stl=export_stl)
        exported[name] = (part, step, stl)
        manifest["parts"].append(solid_metrics(name, part, step, stl))

    print_dir = outdir / "print-oriented"
    print_dir.mkdir(exist_ok=True)
    manifest["print_oriented_stl"] = []
    for name, (part, _step, stl) in exported.items():
        if stl is None or name == "rim_fit_gauge":
            continue
        oriented = print_oriented(part, flip_x=(name == "rotary_dial"))
        out = print_dir / f"{name}.stl"
        exporters.export(oriented, str(out), tolerance=tolerance, angularTolerance=angular)
        manifest["print_oriented_stl"].append({
            "part": name,
            "path": str(out.relative_to(outdir)),
            "sha256": sha256(out),
            "size_bytes": out.stat().st_size,
            "orientation_note": "rotary_dial is flipped so the original top surface is on the bed and the hub points upward; other parts keep assembly orientation and are z-shifted to the bed",
        })

    asm_open = cq.Assembly(name="rotary_planar_twinport_v01_open")
    for key in ("lid_body", "rim_seal_insert_tpu", "valve_gasket_tpu", "rotary_dial"):
        asm_open.add(exported[key][0], name=key)
    asm_open.save(str(outdir / "assembly_open.step"))

    closed_angle = -p["valve"]["closed_rotation_deg"]
    asm_closed = cq.Assembly(name="rotary_planar_twinport_v01_closed")
    asm_closed.add(exported["lid_body"][0], name="lid_body")
    asm_closed.add(exported["rim_seal_insert_tpu"][0], name="rim_seal_insert_tpu")
    asm_closed.add(exported["valve_gasket_tpu"][0], name="valve_gasket_tpu")
    asm_closed.add(transformed(exported["rotary_dial"][0], rot_z_deg=closed_angle), name="rotary_dial_closed_45deg")
    asm_closed.save(str(outdir / "assembly_closed.step"))

    asm_exploded = cq.Assembly(name="rotary_planar_twinport_v01_exploded")
    asm_exploded.add(exported["lid_body"][0], name="lid_body")
    asm_exploded.add(transformed(exported["rim_seal_insert_tpu"][0], dz=-8), name="rim_seal_insert_tpu_exploded")
    asm_exploded.add(transformed(exported["valve_gasket_tpu"][0], dz=10), name="valve_gasket_tpu_exploded")
    asm_exploded.add(transformed(exported["rotary_dial"][0], dz=24), name="rotary_dial_exploded")
    asm_exploded.save(str(outdir / "assembly_exploded.step"))

    for asm_name in ("assembly_open.step", "assembly_closed.step", "assembly_exploded.step"):
        path = outdir / asm_name
        manifest.setdefault("assemblies", []).append({"path": asm_name, "sha256": sha256(path), "size_bytes": path.stat().st_size})

    manifest_path = outdir / "geometry-manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")

    csv_path = outdir / "geometry-metrics.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["part", "solid_count", "volume_mm3", "xmin", "xmax", "ymin", "ymax", "zmin", "zmax", "step_sha256", "stl_sha256"])
        for row in manifest["parts"]:
            writer.writerow([
                row["name"], row["solid_count"], f"{row['volume_mm3']:.3f}",
                *[f"{v:.3f}" for axis in ("x", "y", "z") for v in row["bbox_mm"][axis]],
                row["step"]["sha256"], (row["stl"]["sha256"] if row["stl"] else ""),
            ])

    print(json.dumps({"status": "ok", "output_dir": str(outdir), "parts": len(parts), "manifest": str(manifest_path)}, indent=2))
    return 0


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output-dir", default=None)
    args = parser.parse_args()
    try:
        return build(args.output_dir)
    except Exception as exc:
        print(f"build_cad failed: {type(exc).__name__}: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
