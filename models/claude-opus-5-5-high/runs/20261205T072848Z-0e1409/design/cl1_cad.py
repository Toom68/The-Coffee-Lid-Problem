"""Parametric CadQuery model of CL-1 (body, cam ring, shutter) and the
ASSUMED cup fixture. Units: mm. Import params from params.py beside this file.

Functions return cadquery.Workplane solids positioned in the cup frame
(z = 0 at the assumed rim crown) in the CARRY state: ring LOCKED, shutter CLOSED.
"""
import math
import os
import sys

import cadquery as cq

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import params as P  # noqa: E402


# ----------------------------------------------------------------- helpers
def revolve_profile(pts, angle=360.0):
    return cq.Workplane("XZ").polyline(pts).close().revolve(angle, (0, 0, 0), (0, 1, 0))


def seal_skirt_outer_r(z):
    """Outer-face radius of the conical seal skirt (as designed, undeflected)."""
    z_root = P.DECK_Z - P.DECK_T
    r_tip = P.cup_inner_r(P.SEAL_LIP_Z) + P.SEAL_LIP_INTERF
    s = (z_root - z) / (z_root - P.SEAL_LIP_Z)
    return P.SEAL_SKIRT_ROOT_R + s * (r_tip - P.SEAL_SKIRT_ROOT_R)


def finger_angles():
    return [k * 360.0 / P.FINGER_N + 180.0 / P.FINGER_N for k in range(P.FINGER_N)]


def finger_half_span_deg():
    return math.degrees(P.FINGER_W / ((P.FINGER_INNER_R + P.FINGER_OUTER_R) / 2)) / 2


# ----------------------------------------------------------------- body
def build_body():
    deck_bot = P.DECK_Z - P.DECK_T
    body = cq.Workplane("XY").circle(P.RING_OD_R).extrude(P.DECK_T).translate((0, 0, deck_bot))

    # conical seal skirt hanging from the deck (tip interferes with the cup wall)
    zr, zt, t = deck_bot + 0.2, P.SEAL_LIP_Z, P.SEAL_SKIRT_T
    pts = [(seal_skirt_outer_r(zr) - t, zr), (seal_skirt_outer_r(zr), zr),
           (seal_skirt_outer_r(zt), zt), (seal_skirt_outer_r(zt) - t, zt)]
    body = body.union(revolve_profile(pts))

    # stop ribs hanging from the deck; their underside (z = 0) sits on the bead crown
    for k in range(P.STOP_RIB_N):
        a = k * 360.0 / P.STOP_RIB_N
        rib = (cq.Workplane("XY").box(P.STOP_RIB_R_OUT - P.STOP_RIB_R_IN, P.STOP_RIB_W, deck_bot + 0.2,
                                       centered=(False, True, False))
               .translate((P.STOP_RIB_R_IN, 0, 0)).rotate((0, 0, 0), (0, 0, 1), a))
        body = body.union(rib)

    # fingers, hooks and ring-retention bumps
    hs = finger_half_span_deg()
    for a in finger_angles():
        f = sector(P.FINGER_INNER_R, P.FINGER_OUTER_R, P.FINGER_BOTTOM_Z, deck_bot + 0.2, a - hs, a + hs)
        h = sector(P.HOOK_INNER_R_REST, P.FINGER_INNER_R + 0.05, P.HOOK_TOP_Z - P.HOOK_H, P.HOOK_TOP_Z, a - hs, a + hs)
        bump_pts = [(P.FINGER_OUTER_R - 0.05, P.FINGER_BOTTOM_Z),
                    (P.FINGER_OUTER_R + 0.4, P.FINGER_BOTTOM_Z),
                    (P.FINGER_OUTER_R + P.RING_BUMP_OUT, P.FINGER_BOTTOM_Z + 0.4),
                    (P.FINGER_OUTER_R + P.RING_BUMP_OUT, P.FINGER_BOTTOM_Z + P.RING_BUMP_H),
                    (P.FINGER_OUTER_R - 0.05, P.FINGER_BOTTOM_Z + P.RING_BUMP_H)]
        b = (cq.Workplane("XZ").polyline(bump_pts).close()
             .revolve(2 * hs, (0, 0, 0), (0, 1, 0)))
        b = orient_like(b, a - hs, a + hs)
        body = body.union(f).union(h).union(b)

    # spout arc slot + drain-back countersink
    slot = sector(P.SPOUT_R_IN, P.SPOUT_R_OUT, deck_bot - 0.5, P.DECK_Z + 0.5,
                  -P.SPOUT_SPAN_DEG / 2, P.SPOUT_SPAN_DEG / 2)
    c = P.SPOUT_CHAMFER
    cs_pts = [(P.SPOUT_R_IN, P.DECK_Z - c), (P.SPOUT_R_OUT, P.DECK_Z - c),
              (P.SPOUT_R_OUT + c, P.DECK_Z), (P.SPOUT_R_OUT + c, P.DECK_Z + 0.5),
              (P.SPOUT_R_IN - c, P.DECK_Z + 0.5), (P.SPOUT_R_IN - c, P.DECK_Z)]
    cs = cq.Workplane("XZ").polyline(cs_pts).close().revolve(P.SPOUT_SPAN_DEG, (0, 0, 0), (0, 1, 0))
    cs = orient_like(cs, -P.SPOUT_SPAN_DEG / 2, P.SPOUT_SPAN_DEG / 2)
    body = body.cut(slot).cut(cs)

    # vent stand-pipe and bore (permanently open)
    vx = -P.VENT_R
    pipe = (cq.Workplane("XY").center(vx, 0).circle(P.VENT_PIPE_OD / 2)
            .extrude(P.VENT_STANDPIPE + 0.2).translate((0, 0, deck_bot - P.VENT_STANDPIPE)))
    body = body.union(pipe)
    bore = (cq.Workplane("XY").center(vx, 0).circle(P.VENT_D / 2)
            .extrude(P.VENT_STANDPIPE + P.DECK_T + 2).translate((0, 0, deck_bot - P.VENT_STANDPIPE - 1)))
    body = body.cut(bore)

    # pivot hole and shutter detent dimples (closed at 0 deg, open at SHUTTER_OPEN_DEG)
    body = body.cut(cq.Workplane("XY").circle(P.PIVOT_HOLE_D / 2).extrude(P.DECK_T + 2)
                    .translate((0, 0, deck_bot - 1)))
    for a in (0.0, P.SHUTTER_OPEN_DEG):
        r = 25.0
        d = (cq.Workplane("XY").center(r * math.cos(math.radians(a)), r * math.sin(math.radians(a)))
             .circle(0.9).extrude(P.DETENT_BUMP_H + 0.5).translate((0, 0, P.DECK_Z - P.DETENT_BUMP_H)))
        body = body.cut(d)
    return body


def orient_like(shape, a0, a1):
    """Rotate a solid produced by an XZ revolve of (a1-a0) degrees into [a0, a1] CCW."""
    bb = shape.val().BoundingBox()
    if bb.ymax < 1e-6:          # swept clockwise (towards -y)
        shape = shape.mirror("XZ")
    return shape.rotate((0, 0, 0), (0, 0, 1), a0)


def sector(r_in, r_out, z0, z1, a0_deg, a1_deg):
    """Annular sector solid between radii, heights and angles (deg, CCW from +x)."""
    prof = (cq.Workplane("XZ").moveTo(r_in, z0).lineTo(r_out, z0)
            .lineTo(r_out, z1).lineTo(r_in, z1).close())
    s = prof.revolve(a1_deg - a0_deg, (0, 0, 0), (0, 1, 0))
    return orient_like(s, a0_deg, a1_deg)


# ----------------------------------------------------------------- cam ring
def cam_profile_r(theta_deg):
    """Inner radius of the cam band at ring-frame angle theta (deg).
    In the UNLOCKED ring position valleys are centred on the finger angles;
    lobes sit half a pitch away, so a twist of CAM_TWIST_DEG = pitch/2 in either
    direction puts a lobe (with a shallow detent dip) on every finger."""
    pitch = 360.0 / P.FINGER_N
    f0 = 180.0 / P.FINGER_N
    u = (theta_deg - f0) % pitch
    d = abs(u - P.CAM_TWIST_DEG)            # angular distance from lobe centre
    half_lobe = P.CAM_LOBE_DEG / 2
    if d <= half_lobe:
        dip = P.CAM_DETENT_DEPTH * max(0.0, 1 - (d / (half_lobe / 2)) ** 2)
        return P.RING_LOBE_R + dip
    if d <= half_lobe + P.CAM_RAMP_DEG:
        s = (d - half_lobe) / P.CAM_RAMP_DEG
        return P.RING_LOBE_R + s * (P.RING_ID_R - P.RING_LOBE_R)
    return P.RING_ID_R


def build_ring(rotation_deg=0.0):
    h_low = P.CAM_BAND_TOP_Z - P.RING_BOTTOM_Z
    outer = cq.Workplane("XY").circle(P.RING_OD_R).extrude(P.RING_TOP_Z - P.RING_BOTTOM_Z)
    upper_hole = (cq.Workplane("XY").circle(P.RING_ID_R).extrude(P.RING_TOP_Z - P.CAM_BAND_TOP_Z + 1)
                  .translate((0, 0, h_low)))
    n = 720
    pts = []
    for i in range(n):
        th = 360.0 * i / n
        r = cam_profile_r(th)
        pts.append((r * math.cos(math.radians(th)), r * math.sin(math.radians(th))))
    cam_hole = cq.Workplane("XY").polyline(pts).close().extrude(h_low + 0.5).translate((0, 0, -0.25))
    ring = outer.cut(upper_hole).cut(cam_hole)
    for k in range(P.RING_GRIP_N):
        a = 360.0 * k / P.RING_GRIP_N
        rib = (cq.Workplane("XY").box(0.8, 1.2, P.RING_TOP_Z - P.RING_BOTTOM_Z - 0.5, centered=(False, True, False))
               .translate((P.RING_OD_R - 0.2, 0, 0.0)).rotate((0, 0, 0), (0, 0, 1), a))
        ring = ring.union(rib)
    ring = ring.translate((0, 0, P.RING_BOTTOM_Z))
    return ring.rotate((0, 0, 0), (0, 0, 1), rotation_deg)


# ----------------------------------------------------------------- shutter
def build_shutter(rotation_deg=0.0):
    z0 = P.DECK_Z + P.SEAL_RIDGE_H              # underside of plate
    half = P.SHUTTER_SPAN_DEG / 2
    plate = sector(0.01, P.SHUTTER_R_OUT, z0, z0 + P.SHUTTER_T, -half, half)
    hub = cq.Workplane("XY").circle(P.SHUTTER_HUB_R).extrude(P.SHUTTER_T).translate((0, 0, z0))
    s = plate.union(hub)
    # sealing ridge loop around the spout footprint (+ chamfer allowance)
    m = P.SPOUT_CHAMFER + 0.6
    a_in = P.SPOUT_SPAN_DEG / 2 + math.degrees((m) / P.SPOUT_R)
    outer = sector(P.SPOUT_R_IN - m - P.SEAL_RIDGE_W, P.SPOUT_R_OUT + m + P.SEAL_RIDGE_W, P.DECK_Z, z0 + 0.1,
                   -a_in - math.degrees(P.SEAL_RIDGE_W / P.SPOUT_R), a_in + math.degrees(P.SEAL_RIDGE_W / P.SPOUT_R))
    inner = sector(P.SPOUT_R_IN - m, P.SPOUT_R_OUT + m, P.DECK_Z - 1, z0 + 0.05, -a_in, a_in)
    s = s.union(outer.cut(inner))
    # hub bearing ring
    s = s.union(cq.Workplane("XY").circle(P.SHUTTER_HUB_R).circle(P.PIVOT_HOLE_D / 2 + 0.6)
                .extrude(P.SEAL_RIDGE_H + 0.1).translate((0, 0, P.DECK_Z)))
    # detent bump at r = 25 on the centre line
    s = s.union(cq.Workplane("XY").center(25.0, 0).circle(0.7)
                .extrude(P.SEAL_RIDGE_H + P.DETENT_BUMP_H * 0.75 + 0.1)
                .translate((0, 0, P.DECK_Z - P.DETENT_BUMP_H * 0.75)))
    # split snap pin through the pivot hole with barb under the deck
    deck_bot = P.DECK_Z - P.DECK_T
    pin_bot = deck_bot - 1.4
    pin = cq.Workplane("XY").circle(P.PIVOT_PIN_D / 2).extrude(z0 - pin_bot + 0.1).translate((0, 0, pin_bot))
    barb = (cq.Workplane("XZ").polyline([(0, pin_bot), (P.PIVOT_PIN_D / 2 - 0.2, pin_bot),
                                          (P.PIVOT_PIN_D / 2 + P.PIVOT_BARB, deck_bot - 0.15),
                                          (0, deck_bot - 0.15)]).close()
            .revolve(360, (0, 0, 0), (0, 1, 0)))
    pin = pin.union(barb)
    split = cq.Workplane("XY").box(P.PIVOT_PIN_D + 2 * P.PIVOT_BARB + 1, 1.4, 3.6,
                                   centered=(True, True, False)).translate((0, 0, pin_bot - 0.1))
    pin = pin.cut(split)
    s = s.union(pin)
    # thumb grip grooves in the top face (printed face-down on the bed)
    for rr in (30.0, 34.0, 38.0):
        g = sector(rr - 0.5, rr + 0.5, z0 + P.SHUTTER_T - 0.4, z0 + P.SHUTTER_T + 0.1, -half + 4, half - 4)
        s = s.cut(g)
    return s.rotate((0, 0, 0), (0, 0, 1), rotation_deg)


# ----------------------------------------------------------------- cup fixture (ASSUMED)
def build_cup_fixture():
    t = P.CUP_WALL_T
    zf = -P.CUP_HEIGHT
    ri0, rib = P.cup_inner_r(0.0), P.cup_inner_r(zf)
    rmid = P.cup_inner_r(-P.CUP_BEAD_H / 2)
    wall = revolve_profile([(rib, zf), (rib + t, zf), (rmid + t, -P.CUP_BEAD_H / 2), (rmid, -P.CUP_BEAD_H / 2)])
    # rolled bead: elliptical tube section spanning r = ri0 .. ri0 + BEAD_RADIAL, z = -BEAD_H .. 0
    cr, cz = ri0 + P.CUP_BEAD_RADIAL / 2, -P.CUP_BEAD_H / 2
    a, b = P.CUP_BEAD_RADIAL / 2, P.CUP_BEAD_H / 2
    pts = [(cr + a * math.cos(2 * math.pi * i / 48), cz + b * math.sin(2 * math.pi * i / 48)) for i in range(48)]
    bead = revolve_profile(pts)
    floor = cq.Workplane("XY").circle(rib + t).extrude(0.6).translate((0, 0, zf))
    return wall.union(bead).union(floor)
