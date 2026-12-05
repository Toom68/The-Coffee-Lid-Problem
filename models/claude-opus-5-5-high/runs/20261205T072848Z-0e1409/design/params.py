"""Authoritative parameters for candidate CL-1 "Twist-Lock Shutter Lid".

REVISION v1 (2026-12-05T07:5xZ). v0 (commit 89e2d61) had a raised mouth rim,
recessed deck, 16 fingers of 9 mm free length and a deck slider. v0 was
rejected before any CAD/solver use: the recessed deck is an unsupported
80 mm ceiling in every print orientation, a deck-top slider needs rails that
cannot be printed on the bed face, and a 9 mm x 1.4 mm finger pushed 1.75 mm
reaches ~4.5 % bending strain (3*t*d/(2*L^2)). See decisions.md D-03..D-05.

All lengths in millimetres, angles in degrees.
z = 0 is the top (crown) of the cup's rolled rim. +z points up, away from the
liquid; the cup axis is z. Drinking spout on +x, vent on -x.

PROVISIONAL CUP FIXTURE: every CUP_* value is an ASSUMPTION, not a McCafe
measurement (benchmark/reference-cup.json is "not-yet-measured").
"""
import math

REVISION = "v2.0"

# ---------------------------------------------------------------- cup (assumed)
CUP_RIM_OD = 90.0                 # bead outer diameter, nominal (assumed)
CUP_RIM_OD_RANGE = (89.0, 91.0)   # sample/ovality screening envelope (assumed)
CUP_BEAD_H = 3.0                  # rolled bead axial height (assumed)
CUP_BEAD_RADIAL = 2.8             # bead radial width, inner wall -> bead OD (assumed)
CUP_WALL_T = 0.45                 # paper wall thickness (assumed)
CUP_TOP_ID = CUP_RIM_OD - 2 * CUP_BEAD_RADIAL   # 84.4 inner opening at z=0
CUP_NECK_OD = CUP_TOP_ID + 2 * CUP_WALL_T       # 85.3 outside neck under bead
CUP_HEIGHT = 108.0                # rim crown to floor (assumed)
CUP_BOTTOM_ID = 56.0              # inner diameter at floor (assumed)


def cup_inner_r(z):
    """Inner radius of the assumed cup wall at height z (z <= 0)."""
    t = min(max(-z / CUP_HEIGHT, 0.0), 1.0)
    return CUP_TOP_ID / 2 - t * (CUP_TOP_ID - CUP_BOTTOM_ID) / 2


# -------------------------------------------------------------- printing
NOZZLE = 0.4
LAYER = 0.2
MIN_WALL = 0.8                    # two perimeters
PRINT_ERR = (-0.2, 0.0, 0.2)      # contract screening envelope

# -------------------------------------------------------------- lid body
DECK_Z = 16.0                     # v2: raised from 8 so the fingers get an 18.5 mm lever (W3: v1.3 root strain 1.85 % > 1.2 % across layers)
DECK_T = 1.6
# v1 seal: a thin conical SEAL SKIRT hangs from the deck underside (replaces the
# v0 rigid plug + lip). Outer face runs from SEAL_SKIRT_ROOT_R at the deck
# underside to (cup_inner_r(SEAL_LIP_Z) + SEAL_LIP_INTERF) at SEAL_LIP_Z.
# Inner liquid pressure pushes it outward onto the paper (self-energising).
SEAL_SKIRT_T = 1.2                # v1.2: 0.8 dropped out and 1.0 became single gap-infill lines in classic-wall slicing (evidence/slicing)
SEAL_SKIRT_ROOT_R = 41.4          # outer-face radius at the deck underside (inner face 40.2 keeps 0.8 mm to the spout)
SEAL_LIP_Z = -6.5                 # skirt tip / contact plane
SEAL_LIP_INTERF = 0.25            # v1.3: 0.6 gave 54-108 N analytic insertion force (dry paper); 0.25 -> ~11-45 N
SEAL_LIP_ROOT_Z = None            # v0 name, unused in v1
PLUG_T = SEAL_SKIRT_T             # v0 aliases for worker scripts
PLUG_CLEAR = None
PLUG_BOTTOM_Z = SEAL_LIP_Z
SEAL_LIP_T = SEAL_SKIRT_T
STOP_RIB_R_IN = 42.4              # ribs hang from the deck only, >=0.8 mm clear of the skirt; seat on crown 42.4..45.3
STOP_RIB_N = 8                    # ribs whose underside (z=0) sits on the bead crown
STOP_RIB_W = 2.0
STOP_RIB_R_OUT = 45.3

FINGER_N = 12                     # cantilever retention fingers, rooted under the deck
FINGER_W = 8.0                    # tangential width (9.6 deg; must fit the 11 deg cam valley)
FINGER_T = 1.2                    # radial thickness
SKIRT_T = FINGER_T                # alias kept for v0 scripts
FINGER_BOTTOM_Z = -6.6
FINGER_LEN = (DECK_Z - DECK_T) - FINGER_BOTTOM_Z    # 13.4 free length
HOOK_DEPTH = 1.8                  # v2: finger face stays outside the largest assumed bead when locked
HOOK_TOP_Z = -3.5                 # v2: 0.5 below assumed bead underside (W3: hook rises ~0.35 mm on locking)
HOOK_H = 1.6
HOOK_INNER_R_REST = CUP_RIM_OD_RANGE[1] / 2 + 0.1   # 45.6: zero-insertion-force for the largest assumed rim
FINGER_INNER_R = HOOK_INNER_R_REST + HOOK_DEPTH     # 46.9
FINGER_OUTER_R = FINGER_INNER_R + FINGER_T          # 48.1
FINGER_FREE_FLARE = 0.0           # v1 fingers are printed straight
RING_BUMP_H = 1.0                 # outward bump at finger foot that retains the ring
RING_BUMP_OUT = 0.8

# -------------------------------------------------------------- cam ring
CAM_LIFT = 1.7                    # v2: lobe acts at hook height so the hook moves ~1:1
RING_CLEAR = 0.3
RING_ID_R = FINGER_OUTER_R + RING_CLEAR             # 48.4 valley radius
RING_LOBE_R = FINGER_OUTER_R - CAM_LIFT             # 46.6 lobe radius
RING_T = 2.4
RING_OD_R = RING_ID_R + RING_T                      # 50.8
RING_BOTTOM_Z = FINGER_BOTTOM_Z + RING_BUMP_H       # -5.6 (= cam band bottom, lobes start on the bed)
RING_TOP_Z = DECK_Z - DECK_T - 0.2                  # 6.2
CAM_BAND_TOP_Z = -3.0             # v2: lobes span z -5.6..-3.0, i.e. behind the hook (-5.1..-3.5)
CAM_TWIST_DEG = 15.0              # unlocked -> locked rotation
CAM_LOBE_DEG = 11.0               # lobe flat angular width
CAM_RAMP_DEG = 4.0
CAM_DETENT_DEPTH = 0.15
RING_GRIP_N = 36
HOOK_INNER_R_LOCKED = HOOK_INNER_R_REST - CAM_LIFT  # 44.1

# -------------------------------------------------------------- spout / vent
SPOUT_R_IN = 35.0                 # arc slot inner radius
SPOUT_R_OUT = 39.4                # arc slot outer radius (skirt inner face at deck = 40.2)
SPOUT_SPAN_DEG = 36.0             # ~24 mm chord
SPOUT_L = SPOUT_R_OUT - SPOUT_R_IN
SPOUT_W = math.radians(SPOUT_SPAN_DEG) * (SPOUT_R_IN + SPOUT_R_OUT) / 2
SPOUT_R = (SPOUT_R_IN + SPOUT_R_OUT) / 2
SPOUT_CHAMFER = 1.0               # drain-back countersink on the top face
VENT_D = 1.2                      # permanently open vent (ream to 1.0 optional)
VENT_R = 30.0
VENT_STANDPIPE = 6.0              # stand-pipe below the deck underside
VENT_PIPE_OD = 4.0

# -------------------------------------------------------------- shutter (sector)
SHUTTER_T = 2.0
SHUTTER_SPAN_DEG = 60.0
SHUTTER_R_OUT = 44.0
SHUTTER_HUB_R = 7.0
SHUTTER_OPEN_DEG = 50.0           # rotation closed -> open (sector 20..80 deg clears slot -18..18)
PIVOT_HOLE_D = 6.0
PIVOT_PIN_D = 5.6
PIVOT_BARB = 0.5                  # radial barb on split pin
SEAL_RIDGE_H = 0.4                # ridge on shutter underside around the spout footprint
SEAL_RIDGE_W = 1.2   
DETENT_BUMP_H = 0.4

# -------------------------------------------------------------- materials (screening)
DENSITY_PETG = 1.27e-3            # g/mm^3 (typical PETG datasheet value)
DENSITY_PP = 0.90e-3
