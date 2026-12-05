"""Plot extrusion toolpaths of selected layers from the sliced body/ring/shutter
G-code (PETG projects) to inspect thin walls, gap closure, hooks and the seal skirt.
Output: RR/evidence/slicing/toolpaths_<part>.png

Run: wsl --distribution Ubuntu-24.04 --exec coffee-engineering python \
     models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/plot_toolpaths.py
"""
import os
import re
import zipfile

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(RR, "evidence", "slicing")
os.makedirs(OUT, exist_ok=True)

# print-z heights (mm above bed) to show; body is printed upside down: z_real = 8.0 - print_z
SEL = {"cl1_body_print": [(0.2, "deck first layer"), (3.0, "z_real 5.0 skirt/ribs/fingers"),
                          (8.2, "z_real -0.2 below rib seat"), (12.0, "z_real -4.0 hook"),
                          (14.6, "z_real -6.6 skirt tip / bump")],
       "cl1_cam_ring_print": [(0.2, "first layer cam band"), (2.0, "cam band"), (6.0, "upper band")],
       "cl1_shutter_print": [(0.2, "top face (grooves)"), (2.2, "plate/ridge"), (4.0, "pin")]}


def parse(gcode):
    layers, z, x, y, e_abs, cur, ftype = {}, 0.0, 0.0, 0.0, True, None, ""
    for line in gcode.splitlines():
        if line.startswith("; Z_HEIGHT:") or line.startswith(";Z_HEIGHT:") or line.startswith("; Z:"):
            z = float(line.split(":")[1]); cur = layers.setdefault(round(z, 2), [])
            continue
        if line.startswith("; FEATURE:"):
            ftype = line.split(":", 1)[1].strip(); continue
        if line.startswith("M83"):
            e_abs = False
        if line[:2] in ("G0", "G1", "G2", "G3") and (len(line) == 2 or line[2] == " "):
            d = dict(re.findall(r"([XYZEFIJ])([-\d.]+)", line))
            nx, ny = float(d.get("X", x)), float(d.get("Y", y))
            if "E" in d and float(d["E"]) > 0 and cur is not None and ("X" in d or "Y" in d):
                if line[:2] in ("G2", "G3"):   # arc moves (Bambu arc fitting): interpolate about centre
                    cx, cy = x + float(d.get("I", 0)), y + float(d.get("J", 0))
                    a0, a1 = np.arctan2(y - cy, x - cx), np.arctan2(ny - cy, nx - cx)
                    ccw = line[:2] == "G3"
                    if ccw and a1 <= a0:
                        a1 += 2 * np.pi
                    if not ccw and a1 >= a0:
                        a1 -= 2 * np.pi
                    rr = np.hypot(x - cx, y - cy)
                    aa = np.linspace(a0, a1, max(4, int(abs(a1 - a0) * rr / 0.5)))
                    px, py = cx + rr * np.cos(aa), cy + rr * np.sin(aa)
                    for i in range(len(aa) - 1):
                        cur.append((px[i], py[i], px[i + 1], py[i + 1], ftype))
                else:
                    cur.append((x, y, nx, ny, ftype))
            x, y = nx, ny
    return layers


for part, sel in SEL.items():
    proj = os.path.join(RR, "slicing", "petg", part, f"{part}.a1-mini.3mf")
    with zipfile.ZipFile(proj) as zf:
        g = zf.read(next(n for n in zf.namelist() if n.endswith(".gcode"))).decode("utf-8", "replace")
    layers = parse(g)
    zs = np.array(sorted(layers))
    fig, axs = plt.subplots(1, len(sel), figsize=(5 * len(sel), 5.2))
    for ax, (zq, lab) in zip(axs, sel):
        zl = zs[np.argmin(abs(zs - zq))]
        segs = layers[zl]
        cols = {}
        for x0, y0, x1, y1, ft in segs:
            c = cols.setdefault(ft, plt.cm.tab10(len(cols) % 10))
            ax.plot([x0, x1], [y0, y1], color=c, lw=0.35)
        for ft, c in cols.items():
            ax.plot([], [], color=c, label=ft)
        ax.set_aspect("equal"); ax.set_title(f"{part}\nprint z={zl} mm ({lab})", fontsize=8)
        ax.legend(fontsize=5, loc="upper right")
    fig.tight_layout(); fig.savefig(os.path.join(OUT, f"toolpaths_{part}.png"), dpi=150); plt.close(fig)
    # zoom on one finger/skirt region for the body
    if part == "cl1_body_print":
        fig, axs = plt.subplots(1, 3, figsize=(15, 5))
        allx = [s[0] for s in layers[zs[0]]]; ally = [s[1] for s in layers[zs[0]]]
        cx, cy = (max(allx) + min(allx)) / 2, (max(ally) + min(ally)) / 2
        for ax, zq in zip(axs, (3.0, 12.0, 14.6)):
            zl = zs[np.argmin(abs(zs - zq))]
            for x0, y0, x1, y1, ft in layers[zl]:
                ax.plot([x0 - cx, x1 - cx], [y0 - cy, y1 - cy], color="k" if "wall" in ft.lower() else "tab:red", lw=0.6)
            ax.set_xlim(36, 52); ax.set_ylim(-8, 8); ax.set_aspect("equal"); ax.grid(alpha=0.3)
            ax.set_title(f"body zoom near +x, print z={zl} (z_real={8.0 - zl:.1f})\nblack=walls red=other; centred on part", fontsize=8)
        fig.tight_layout(); fig.savefig(os.path.join(OUT, "toolpaths_body_zoom.png"), dpi=160); plt.close(fig)
    print(part, "layers parsed:", len(layers), "z range", zs.min(), zs.max())
