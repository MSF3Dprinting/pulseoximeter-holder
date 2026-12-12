#!/usr/bin/env python3
"""t18_ums_socket_check.py — interface identity of the copied UMS V1 socket (T18) and the clash test against the
UMS V1 back parts, for the pulse oximeter holder V3.

  1. fit dimensions measured by ray casting on both meshes: slot width at 5 depths, slot floor, ramp, block
     underside, block width (fillet zone), detent dimple (chord centre and length at 3 depths, deepest point);
  2. plan and side sections round the socket: area of the difference and the largest boundary deviation;
  3. every back part STL in a folder (e.g. a clone of MSF3Dprinting/Universal-Mounting-System, "3D files/STLs/
     Back parts" and "Back parts - no support"), seated as installed (bump in the dimple, plate on the block's
     outer face — see seat()): volume shared with UMS V1 and with V3; for a back part whose lock reaches over the
     front part's top (the wall mount's safety lock), how far the catch overlaps the flat top of each socket.

Usage
  python3 t18_ums_socket_check.py <v3.stl> <ums_v1_front.stl> [--back-parts DIR ...] [--json out.json]
The V3 mesh is moved so its top meets the reference top (z = 120); both sockets are centred on x = 46 at the
default pocket width.
"""
import argparse, glob, json, os
import numpy as np
import trimesh
from shapely.geometry import Polygon, box
from shapely import affinity


def hits(m, origin, d):
    loc, _, _ = m.ray.intersects_location([origin], [d])
    return sorted(float(np.dot(p - np.array(origin), d)) for p in loc)


def fit_dims(m, top=120.0, xc=46.0):
    out, z = {}, top - 20
    for y in (52.2, 53.0, 54.0, 55.0, 55.8):
        out[f"slot width at y={y}"] = hits(m, [xc, y, z], np.array([1.0, 0, 0]))[0] + hits(m, [xc, y, z], np.array([-1.0, 0, 0]))[0]
    out["slot floor y"] = 60.0 - hits(m, [xc, 60.0, z], np.array([0, -1.0, 0]))[0]
    for y in (52.2, 55.8):
        out[f"ramp below top at y={y}"] = 15 - hits(m, [xc, y, top - 15], np.array([0, 0, 1.0]))[0]
        out[f"block underside below top at y={y}"] = 50 - hits(m, [26.0, y, top - 50], np.array([0, 0, 1.0]))[0]
    out["block width at y=54 (fillet zone)"] = 80 - hits(m, [10.0, 54.0, z], np.array([1.0, 0, 0]))[0] - hits(m, [90.0, 54.0, z], np.array([-1.0, 0, 0]))[0]
    deep = min(60.0 - hits(m, [xc, 60.0, top + dz], np.array([0, -1.0, 0]))[0] for dz in np.arange(-34.5, -31.5, 0.02))
    out["dimple deepest y"] = deep
    for yd in (51.95, 51.6, 51.3):
        zs = [dz for dz in np.arange(-35.5, -30.5, 0.01)
              if 60.0 - hits(m, [xc, 60.0, top + dz], np.array([0, -1.0, 0]))[0] < yd]
        out[f"dimple chord centre below top (y<{yd})"] = -(min(zs) + max(zs)) / 2 if zs else float("nan")
        out[f"dimple chord length (y<{yd})"] = (max(zs) - min(zs)) if zs else float("nan")
    return {k: round(v, 3) for k, v in out.items()}


def region(m, axis, val, win):
    o = [0, 0, 0]; o[axis] = val; n = [0, 0, 0]; n[axis] = 1
    s = m.section(plane_origin=o, plane_normal=n)
    if s is None:
        return Polygon()
    keep = [i for i in range(3) if i != axis]
    res = None
    for l in s.discrete:
        p = Polygon(l[:, keep]).buffer(0)
        res = p if res is None else res.symmetric_difference(p)
    return res.intersection(box(*win))


def sections(ref, new):
    rows = []
    for dz in (-37.0, -35.5, -33.0, -30.0, -20.0, -10.0, -5.0, -3.0, -1.5):
        a, b = region(ref, 2, 120 + dz, (15, 51.5, 77, 57)), region(new, 2, 120 + dz, (15, 51.5, 77, 57))
        rows.append({"section": f"z top{dz:+.1f}", "xor_mm2": round(a.symmetric_difference(b).area, 3),
                     "max_dev_mm": round(a.boundary.hausdorff_distance(b.boundary), 3)})
    for x in (26.0, 30.0, 40.0, 46.0, 52.0, 62.0, 66.0):
        a, b = region(ref, 0, x, (50, 78, 57, 121)), region(new, 0, x, (50, 78, 57, 121))
        rows.append({"section": f"x {x:.1f}", "xor_mm2": round(a.symmetric_difference(b).area, 3),
                     "max_dev_mm": round(a.boundary.hausdorff_distance(b.boundary), 3)})
    return rows


def seat(b, top=120.0, stop=True):
    """Place a back part as it sits when installed: its detent bump centred on the dimple (x = 46, z = top - 33),
    then slid towards the front part until the bump tip reaches the dimple floor (y = 51.2) or, with stop, its
    plate meets the socket block's outer face (y = 56), whichever comes first. The repository's STLs are not all
    in one assembly frame (the wall mount sits about 31 mm away in y), so every part is placed this way. Returns
    the extra shift the plate forced (> 0: the plate, not the bump, stops it)."""
    v = b.vertices
    ymin = v[:, 1].min()
    c = v[v[:, 1] < ymin + 0.4].mean(axis=0)                             # the detent bump
    b.apply_translation([46.0 - c[0], 51.2 - ymin, top - 33.0 - c[2]])
    if not stop:
        return 0.0
    v = b.vertices
    plate = v[(((v[:, 0] > 24.5) & (v[:, 0] < 32.0)) | ((v[:, 0] > 60.0) & (v[:, 0] < 67.5)))
              & (v[:, 2] > top - 33.0) & (v[:, 2] < top - 1.0) & (v[:, 1] > 54.5) & (v[:, 1] < 60.0)]
    shift = max(0.0, 56.0 - float(plate[:, 1].min())) if len(plate) else 0.0
    if shift > 0:
        b.apply_translation([0.0, shift, 0.0])
    return round(shift, 3)


def lock_engagement(front, b, top=120.0):
    """For a back part whose lock reaches over the front part's top (the wall mount's safety lock): how far its
    catch overlaps the flat top of the socket (narrowest over the catch's width) and the lift before it catches."""
    v = b.vertices
    over = v[(v[:, 2] > top - 0.1) & (v[:, 1] < 56.0)]
    if not len(over):
        return None
    yb, zu = float(over[:, 1].min()), float(over[:, 2].min())
    eng = []
    for x in np.arange(over[:, 0].min() + 1.0, over[:, 0].max() - 0.99, 1.0):
        flat = [y for y in np.arange(yb, 56.0, 0.02) if (h := hits(front, [x, y, top + 15.0], np.array([0, 0, -1.0])))
                and top + 15.0 - h[0] >= top - 0.05]
        eng.append(len(flat) * 0.02)
    return {"catch_front_y": round(yb, 2), "catch_underside_above_top_mm": round(zu - top, 2),
            "catch_width_mm": round(float(over[:, 0].max() - over[:, 0].min()), 1),
            "engagement_on_flat_top_mm_min": round(min(eng), 2), "engagement_on_flat_top_mm_max": round(max(eng), 2)}


def clash(ref, new, folders):
    """A part with built-in print supports is seated like its "no support" version: the supports are removed
    after printing and must not decide where the part sits."""
    files = [(d, p) for d in folders for p in sorted(glob.glob(os.path.join(d, "*.stl")))]
    key = lambda p: os.path.basename(p)[:-4].replace(" - no support", "")
    clean = {key(p): seat(trimesh.load(p, force="mesh")) for d, p in files if "no support" in os.path.basename(p)}
    rows = []
    for d, p in files:
        b = trimesh.load(p, force="mesh")
        if "no support" in os.path.basename(p) or key(p) not in clean:
            shift = seat(b)
        else:
            seat(b, stop=False)
            shift = clean[key(p)]
            b.apply_translation([0.0, shift, 0.0])
        def vol(front):
            i = trimesh.boolean.intersection([front, b], engine="manifold")
            return 0.0 if i.is_empty else round(float(abs(i.volume)), 3)
        row = {"back_part": os.path.basename(p)[:-4], "folder": os.path.basename(d.rstrip("/")),
               "plate_stop_shift_mm": shift,
               "shared_with_UMS_V1_mm3": vol(ref), "shared_with_V3_mm3": vol(new)}
        lr, ln = lock_engagement(ref, b), lock_engagement(new, b)
        if lr:
            row["safety_lock_UMS_V1"], row["safety_lock_V3"] = lr, ln
        rows.append(row)
    return rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("v3"); ap.add_argument("ref")
    ap.add_argument("--back-parts", nargs="*", default=[])
    ap.add_argument("--json")
    a = ap.parse_args()
    ref = trimesh.load(a.ref, force="mesh")
    new = trimesh.load(a.v3, force="mesh")
    new.apply_translation([0, 0, 120.0 - new.bounds[1][2]])
    dr, dn = fit_dims(ref), fit_dims(new)
    dims = [{"dimension": k, "ums_v1": dr[k], "v3": dn[k], "diff": round(dn[k] - dr[k], 3)} for k in dr]
    secs = sections(ref, new)
    cl = clash(ref, new, a.back_parts)
    print("%-42s %9s %9s %8s" % ("fit dimension", "UMS V1", "V3", "diff"))
    for r in dims:
        print("%-42s %9.3f %9.3f %8.3f" % (r["dimension"], r["ums_v1"], r["v3"], r["diff"]))
    print("\n%-14s %10s %10s" % ("section", "xor mm2", "max dev"))
    for r in secs:
        print("%-14s %10.3f %10.3f" % (r["section"], r["xor_mm2"], r["max_dev_mm"]))
    if cl:
        print("\n%-42s %9s %12s %12s" % ("back part (seated)", "shift mm", "UMS V1 mm3", "V3 mm3"))
        for r in cl:
            print("%-42s %9.3f %12.3f %12.3f" % (r["back_part"][:42], r["plate_stop_shift_mm"],
                                               r["shared_with_UMS_V1_mm3"], r["shared_with_V3_mm3"]))
            if "safety_lock_V3" in r:
                for k in ("UMS_V1", "V3"):
                    print("    safety lock over the %-6s top: %s" % (k, r["safety_lock_" + k]))
    if a.json:
        json.dump({"fit_dimensions": dims, "sections": secs, "back_parts": cl}, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    main()
