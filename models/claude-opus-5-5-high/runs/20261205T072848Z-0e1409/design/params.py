"""Authoritative parameters for candidate CL-1 "Twist-Lock Slide Lid".

All lengths in millimetres, angles in degrees.

z = 0 is the top of the cup's rolled rim (bead crown). +z points up, away
from the liquid. The cup axis is the z axis. The drinking spout sits on +x;
the vent sits on -x.

PROVISIONAL CUP FIXTURE: every CUP_* value is an ASSUMPTION. No McCafe cup has
been measured for this run (benchmark/reference-cup.json status
"not-yet-measured"). Values were chosen to resemble a generic 90-series hot
paper cup only so that the geometry can be built and screened. Replace them
with measured values from benchmark/MEASUREMENTS.md before any fit claim.
"""

# ---------------------------------------------------------------- cup (assumed)
CUP_RIM_OD = 90.0            # bead outer diameter, nominal (assumed)
CUP_RIM_OD_RANGE = (89.0, 91.0)  # sample/ovality screening envelope (assumed)
CUP_BEAD_H = 3.0             # rolled bead axial height (assumed)
CUP_BEAD_RADIAL = 2.8        # bead radial width from inner wall to bead OD (assumed)
CUP_WALL_T = 0.45            # paper wall thickness (assumed)
CUP_TOP_ID = CUP_RIM_OD - 2 * CUP_BEAD_RADIAL   # 84.4 inner opening at z=0
CUP_NECK_OD = CUP_TOP_ID + 2 * CUP_WALL_T       # 85.3 outside neck under bead
CUP_HEIGHT = 108.0           # overall height (assumed)
CUP_BOTTOM_ID = 56.0         # inner diameter at floor (assumed)
CUP_FLOOR_RECESS = 0.0       # bottom treated as flat at z=-CUP_HEIGHT (assumed)

# -------------------------------------------------------------- printing
NOZZLE = 0.4
LAYER = 0.2
MIN_WALL = 0.8               # two perimeters
PRINT_ERR = (-0.2, 0.0, 0.2) # contract screening envelope

# -------------------------------------------------------------- lid body
DECK_T = 1.6                 # deck plate thickness
DECK_Z = 4.0                 # top of deck at centre (recessed behind mouth rim)
DECK_SLOPE_DEG = 3.0         # deck falls toward the spout (+x) for drain-back
MOUTH_RIM_Z = 12.0           # top of raised drinking rim (front, +x)
MOUTH_RIM_W = 6.0            # radial width of drinking rim crown
MOUTH_ARC_DEG = 110.0        # angular extent of the raised mouth rim
ROOF_T = 1.6                 # roof of bead channel (sits on bead crown)
SKIRT_T = 1.4                # outer skirt / finger thickness
SKIRT_CLEAR = 0.35           # radial clearance skirt ID to bead OD (max cup)

PLUG_DEPTH = 9.0             # plug wall extends below z=0
PLUG_T = 1.2                 # plug wall thickness
PLUG_CLEAR = 0.6             # radial clearance plug OD to nominal cup ID at z=0
SEAL_LIP_T = 0.8             # flexible flared seal lip thickness (2 perimeters)
SEAL_LIP_LEN = 4.0           # lip length (axial projection)
SEAL_LIP_INTERF = 0.9        # radial interference vs nominal cup ID at lip contact
SEAL_LIP_Z = -6.5            # lip contact plane

FINGER_N = 16                # cantilever retention fingers
FINGER_SLOT = 1.6            # slot width between fingers
FINGER_LEN = 9.0             # free length below the roof underside
HOOK_DEPTH = 1.3             # inward hook protrusion when locked (under bead)
HOOK_H = 1.6                 # axial height of hook
FINGER_FREE_FLARE = 1.6      # outward radial tip offset in the unlocked rest state

# -------------------------------------------------------------- cam ring
RING_T = 2.4                 # radial wall thickness at cam valleys
RING_H = 7.0                 # axial height
RING_CLEAR = 0.3             # running clearance on skirt land
CAM_LIFT = FINGER_FREE_FLARE + 0.15  # inward push of finger tips at lobe
CAM_TWIST_DEG = 9.0          # rotation valley -> locked lobe flat (360/16 = 22.5 pitch)
CAM_DETENT_DEPTH = 0.15      # dip on lobe flat to resist back-off
RING_GRIP_N = 24             # knurl ribs

# -------------------------------------------------------------- spout / vent
SPOUT_W = 24.0               # chord width of drinking slot
SPOUT_L = 5.0                # radial length of drinking slot
SPOUT_R = 36.0               # radial position of slot centre
VENT_D = 1.2                 # printed vent hole (ream to 1.0 optional)
VENT_R = 30.0                # radial position (on -x)
VENT_STANDPIPE = 6.0         # vent chimney length below deck (anti-slosh)

# -------------------------------------------------------------- slider shutter
SLIDER_W = 30.0
SLIDER_T = 2.0
SLIDER_TRAVEL = 8.0          # closed (+x) -> open (-x)
SLIDER_LEN = 34.0
RAIL_CLEAR = 0.3
SEAL_RIDGE_H = 0.4           # raised ridge around spout pressed by slider

# -------------------------------------------------------------- materials (screening)
# Values are placeholders for screening; sources and temperature dependence
# are documented in research.md / assumptions.md.
DENSITY_PETG = 1.27e-3       # g/mm^3
