/* ===== DESIGN SUMMARY =====
 * Part / purpose:    UMS V1 front part that holds a Masimo handheld pulse oximeter (Rad-5 / Rad-5v, Rad-G) upright
 *                    in a 92 x 48 x 120 mm pocket, slid onto any UMS V1 back part (bed rail, trolley, pole, wall).
 *                    Version 3 of the UMS V1 "Pulse oximeter holder" and of the requester's V2: open grille floor
 *                    (drainage, a wipe goes straight through), flat-bottomed and 45 degree openings with full-round
 *                    edges, 4 mm walls all round, one continuous top chamfer (the socket's outer top edge stays sharp).
 * Version:           3.0 2026-12-11   Designer: Claude, msf-3dp-design skill v1.5.0
 * Critical part:     yes -> draft for review (UMS V1 item; a falling holder drops the device)
 * Material:          PETG, white / natural / light colour (IPC: soiling and defects stay visible)
 * Environment:       indoor ward; wiped with Surfanios, bleach 1:10 or ethanol 70 % (UMS V1 list), IPA; never autoclaved
 * Loads:             device 0.32 kg standing on the floor bars (bars lie on the bed: bending along the layers);
 *                    the walls carry it up to the UMS socket (vertical walls: load in the layer plane); the socket
 *                    flanks carry the holder as in UMS V1. Hand estimates: DATASHEET, structural review (T24).
 * Print orientation: standing on its floor bars, as UMS V1; supports: none; brim: none
 * Mating hardware:   none - any UMS V1 back part
 * Fits used:         device loose in the pocket (as V2); UMS socket copied (fit as UMS V1)
 * Interfaces:        UMS V1 socket from "3D files/STLs/Front parts/Pulse oximeter holder.stl" (MSF3Dprinting/
 *                    Universal-Mounting-System, read 2026-12-11): block 44 x 4 mm with R2.83 fillets, dovetail 27 / 35 x 4 mm
 *                    open at the bottom, 45 deg underside from 38 mm below the top, 45 deg closing ramp 6 -> 2 mm below the
 *                    top, detent dimple sunk 0.8 mm at 33 mm below the top (ball R1.287 centred 0.4 mm outside the face,
 *                    fitted to contain the reference dimple)
 * Unverified values: none (pocket from V2; device sizes from Masimo data sheets)
 * Flags:             disinfection -> IPC advisor; falling-equipment hazard -> mount away from the patient's head
 * Deviations:        copied UMS dimple steeper than 45 deg (as UMS V1); socket block's side top edges 0.8 mm chamfer (the
 *                    outer top edge, where the wall mount's safety lock catches, sharp as UMS V1); slot floor 0.014 mm
 *                    deeper and block fillets set 0.05 mm into the back face (boolean hygiene); dimple opening 0.06-0.08 mm
 *                    longer (contains the reference); 45 deg underside steepened to 52 deg round the front corners
 * Verified:          see docs/verification/
 * Not verified:      physical print, socket fit on the site's printer and back parts, the wall mount's lock on a print,
 *                    first article with the device, drop and load tests, cleaning trial
 * Approval:          Biomed + IPC
 * ========================== */
include <common.scad>
include <helpers.scad>

/* [Part selection] */
// Part to show or export: the holder in its print position, the UMS socket test piece (print it first), or both on one print plate
part = "holder"; // [holder:Holder - prints standing on its floor, coupon_socket:UMS socket test piece (coupon) - about 41 min, all:Holder and socket test piece - one print plate]

/* [Pocket - the device space] */
// Pocket width inside, mm (V2: 92)
pocket_w = 92; // [80:1:110]
// Pocket depth inside, front to back, mm (V2: 48)
pocket_d = 48; // [36:1:60]
// Pocket height above the floor bars, mm (V2: 120)
pocket_h = 120; // [100:1:140]
// Radius of the vertical inside corners, mm (4 or more wipes easily)
corner_r = 5; // [3:0.5:8]

/* [Walls and floor] */
// Wall thickness all round, mm (every opening edge gets a full round of half this)
wall_t = 4; // [3:0.5:6]
// Number of floor bars
bar_n = 4; // [3:1:6]
// Width of each floor bar, mm
bar_w = 6; // [4:0.5:10]
// Height of the floor bars, mm
floor_t = 4; // [2:0.5:5]

/* [Openings] */
// Front lip height above the floor bars, mm (V2: 21)
lip_h = 21; // [20:1:40]
// Width of the dip in the middle of the lip, mm (V2: 68, 0 = no dip)
dip_w = 68; // [0:1:76]
// Lip height inside the dip, mm (V2: 10)
dip_h = 10; // [5:0.5:11]
// Side cut-outs: how far back they reach, from the inside of the front wall, mm (V2: 30.7)
notch_y = 30.7; // [18:0.1:38]
// Height of the 45 degree underside where it passes the front corners, mm above the floor bars (V2: about 88)
return_z = 88; // [70:1:96]
// Width of the front window between the top returns, mm (V2: 62)
window_w = 62; // [48:1:70]

/* [Preview] */
// Device shown in the preview only (never exported)
ghost = "rad5"; // [rad5:Masimo Rad-5 or Rad-5v, radg:Masimo Rad-G, none:None]

/* [Hidden] */
// UMS V1 socket, read from the reference STL (see the design summary); mm, relative to the back face and the top
ums_blk_w = 44;
ums_blk_t = 4;
ums_fillet_r = 2.828;
ums_slot_root = 35;
ums_slot_mouth = 27;
ums_drop = 38;
ums_ramp = 6;
ums_dimple_r = 1.287;
ums_dimple_c = 0.4;
ums_dimple_sink = 0.8;
ums_dimple_drop = 33;
// Opening outline: in-plane radii, mm
r_dip_bot = 5;
r_dip_top = 4;
r_lip = 6;
r_back = 8;
r_win = 8;
r_kink = 10;
// Concave fillet where a floor bar meets a wall, mm
bar_fillet = 2;
// Longest segment of the opening outline before it is mapped round the corners, mm
edge_seg = 1.2;
// Rounds of the full-round profile across the wall
round_steps = 12;
// Rings of each end cap of the opening cutter
cap_rings = 6;
// Height of the socket test piece, mm
coupon_h = 45;
// Gap between parts on the print plate, mm
plate_gap = 8;

// ===== Derived values =====
t = wall_t;
cx = pocket_w / 2;                       // pocket centre, X
cy = pocket_d / 2;                       // pocket centre, Y (front inside face at Y = 0, back inside face at Y = pocket_d)
H = floor_t + pocket_h;                  // total height
z_f = floor_t;                           // top of the floor bars
Yb = pocket_d + t;                       // back face = UMS slot floor
xs = cx;                                 // socket centre
rm = corner_r + t / 2;                   // corner radius of the wall's mid-line (walls are concentric)
hx = pocket_w / 2 + t / 2;               // mid-line half sizes
hy = pocket_d / 2 + t / 2;
a_f = hx - rm;                           // half of the front straight of the mid-line
a_q = PI * rm / 2;                       // one corner arc of the mid-line
b_s = 2 * (hy - rm);                     // side straight of the mid-line
L2 = 2 * a_f + 2 * a_q + b_s;            // half the mid-line perimeter
s_c = a_f + a_q / 2;                     // middle of the front corner, measured along the mid-line from the front centre
notch_ye = min(notch_y, pocket_d - corner_r - 3);   // adapted: stays on the straight part of the side walls
s_n = a_f + a_q + (notch_ye - (-t / 2 + rm));  // side cut-out back edge
u1 = a_f - 1;                            // the 45 degree line is steeper from u1 to u2 (round the front corners)
u2 = a_f + a_q + 1;
k_c = (rm + t / 2 + 0.2) / rm;           // so that it stays 45 degrees or steeper on the outside of the corners
s_w = min(window_w / 2, u1 - 4.2);       // adapted: the window side stays on the front straight
s_d = min(dip_w / 2, a_f - 3);           // adapted: the dip stays on the front straight
z_lip = z_f + lip_h;
z_db = z_f + dip_h;
// Underside of the returns and side cut-outs, unrolled along the wall: 45 degrees on the straights, steeper (k_c)
// round the front corners, where the outside of the wall is longer than its mid-line
z_c_max = H - r_win * tan(22.5) - 4 - (k_c * (s_c - u1) + (u1 - s_w));
z_c = min(z_f + return_z, z_c_max);      // adapted: the returns come down when the 45 degree line would reach the top
function roof_z(s) = let(u = abs(s), zc = z_c)
    u < u1 ? zc + k_c * (s_c - u1) + (u1 - u) : u <= u2 ? zc + k_c * (s_c - u) : zc - k_c * (u2 - s_c) - (u - u2);
z_a = roof_z(s_n);
z_wc = roof_z(s_w);
z_top_o = H + 6;
rr = t / 2 + 0.05;                       // full round: 0.05 mm wider than half the wall, so it meets the faces at a
                                         // small angle instead of tangentially (boolean hygiene, R15)
function bull(n) = rr - sqrt(rr * rr - n * n);   // how far the wall stands back from the opening at depth n
n_cap_out = t / 2 + 60;                  // outer end cap 60 mm beyond the face: its chords round the corners
                                         // stay clear of the part (inner cap: inside the pocket, chords bow into it)
n_cap_in = -(t / 2 + min(3, corner_r - 0.5));
z_star = z_lip + 0.5 * min(20, z_a - z_lip);   // centre of the cap triangulation (the opening is star-shaped about it)
gap = (pocket_w - bar_n * bar_w) / (bar_n + 1);
fn_open = $preview ? 24 : 48;
x_cross = ums_blk_w / 2 + ums_fillet_r - sqrt(ums_fillet_r * ums_fillet_r - (ums_fillet_r - 0.05) * (ums_fillet_r - 0.05));
cbar = top_chamfer(bar_w);
holder_size = [pocket_w + 2 * t, Yb + ums_blk_t + t];
coupon_size = [60, t + 14 + ums_blk_t];

// Accessors for the context scene (use <...> hides variables, functions reach through)
function pox_size() = [holder_size[0], holder_size[1], H];
function pox_floor_z() = z_f;
function pox_pocket() = [pocket_w, pocket_d, pocket_h];
function pox_socket() = [xs, Yb, H];

// ===== Input validation =====
if (s_w < window_w / 2) echo(str("NOTE: window_w ", window_w, " reduced to ", 2 * s_w, " mm - it must stay on the front straight"));
if (s_d < dip_w / 2) echo(str("NOTE: dip_w ", dip_w, " reduced to ", 2 * s_d, " mm - it must stay on the front straight"));
if (notch_ye < notch_y) echo(str("NOTE: notch_y ", notch_y, " reduced to ", notch_ye, " mm - it must stay on the side walls"));
assert(s_w >= 15, "the window between the top returns is too narrow - widen pocket_w or window_w");
assert(s_n - r_back * tan(22.5) >= u2 + 1, "the side cut-outs reach round the corner - raise notch_y");
assert(z_a - z_lip >= r_lip + r_back * tan(22.5) + 2,
       "the side cut-outs have no straight back edge - raise return_z or lower lip_h");
if (z_c < z_f + return_z) echo(str("NOTE: return_z ", return_z, " lowered to ", round((z_c - z_f) * 10) / 10, " mm - the 45 degree underside must stay below the top"));
assert(dip_w == 0 || (s_d >= r_dip_bot + 2 && s_d + r_dip_top + r_lip + 2 <= s_n),
       "dip_w does not fit between the side cut-outs - change dip_w");
assert(dip_w == 0 || lip_h - dip_h >= r_dip_bot + r_dip_top + 1, "the dip is too shallow for its rounded corners - lower dip_h or raise lip_h");
assert(gap >= 2 * bar_fillet + 3, "the floor bars do not fit - lower bar_n or bar_w");
assert(a_f >= x_cross + 2, "pocket_w is too small for the UMS socket");
if (gap > 18) echo(str("NOTE: the floor gaps are ", gap, " mm - items narrower than that fall through"));
echo(str("NOTE: floor gaps ", round(gap * 10) / 10, " mm between ", bar_n, " bars of ", bar_w, " mm; holder ",
         holder_size[0], " x ", holder_size[1], " x ", H, " mm"));
echo("HARDWARE: none - slides onto any UMS V1 back part");

// ===== Unrolled wall: s along the mid-line from the front centre (+ towards +X), z up, n outward =====
function _ring_half(u) =                 // [x - cx, y - cy, nx, ny] for 0 <= u <= L2
    u <= a_f ? [u, -hy, 0, -1]
  : u <= a_f + a_q ? let(th = -90 + (u - a_f) / rm * 180 / PI) [a_f + rm * cos(th), -hy + rm + rm * sin(th), cos(th), sin(th)]
  : u <= a_f + a_q + b_s ? [hx, -hy + rm + (u - a_f - a_q), 1, 0]
  : u <= a_f + 2 * a_q + b_s ? let(th = (u - a_f - a_q - b_s) / rm * 180 / PI) [a_f + rm * cos(th), hy - rm + rm * sin(th), cos(th), sin(th)]
  : [a_f - (u - a_f - 2 * a_q - b_s), hy, 0, 1];
function ring_pt(s) = let(q = _ring_half(abs(s)), g = s < 0 ? -1 : 1) [cx + g * q[0], cy + q[1], g * q[2], q[3]];
function map3(s, z, n) = let(q = ring_pt(s)) [q[0] + n * q[2], q[1] + n * q[3], z];

// The opening (front window, dip, side cut-outs) as one outline in the unrolled wall, corners [[s, z], r]
function open_outline() = concat(
    dip_w > 0 ? [[[-s_d, z_db], r_dip_bot], [[s_d, z_db], r_dip_bot], [[s_d, z_lip], r_dip_top]] : [],
    [[[s_n, z_lip], r_lip], [[s_n, z_a], r_back], [[u2, roof_z(u2)], r_kink], [[u1, roof_z(u1)], r_kink],
     [[s_w, z_wc], r_win], [[s_w, z_top_o], 0],
     [[-s_w, z_top_o], 0], [[-s_w, z_wc], r_win], [[-u1, roof_z(u1)], r_kink], [[-u2, roof_z(u2)], r_kink],
     [[-s_n, z_a], r_back], [[-s_n, z_lip], r_lip]],
    dip_w > 0 ? [[[-s_d, z_lip], r_dip_top]] : []);

// The outline grown by d, every segment split to at most edge_seg (counts taken from the d = 0 ring, so every ring
// has the same number of points and the rings loft into one polyhedron)
function open_ring(o, d) = let(r0 = outline_ring(o, 0, 0, fn_open), r = outline_ring(o, -d, 0, fn_open), n = len(r0))
    [for (i = [0 : n - 1]) let(j = (i + 1) % n,
         k = max(1, ceil(norm([r0[j][0] - r0[i][0], r0[j][1] - r0[i][1]]) / edge_seg)))
        each [for (m = [0 : k - 1]) [r[i][0] + (r[j][0] - r[i][0]) * m / k, r[i][1] + (r[j][1] - r[i][1]) * m / k]]];

// ===== Part modules =====
function shifted(pts, dx, dy) = [for (c = pts) [[c[0][0] + dx, c[0][1] + dy], c[1]]];
function outer_outline() = shifted(rect_outline([pocket_w + 2 * t, pocket_d + 2 * t], corner_r + t), cx, cy);
function pocket_outline() = shifted(rect_outline([pocket_w, pocket_d], corner_r), cx, cy);

// Opening cutter: the opening outline grown by the full-round profile at each depth n across the wall, lofted over n,
// mapped round the wall's mid-line, closed by caps beyond both faces (radial rings about a centre inside the
// opening; the outer cap lies far out so its chords round the corners never reach the wall). One polyhedron, no hull.
module opening_cutter() {
    o = outline_ccw(open_outline());
    thf = asin((t / 2) / rr);
    lv = concat([[n_cap_in, rr], [-(t / 2 + 0.3), rr]],
                [for (j = [0 : round_steps]) let(th = -thf + 2 * thf * (j + 0.5) / (round_steps + 1)) [rr * sin(th), bull(rr * sin(th))]],
                [[t / 2 + 0.3, rr], [n_cap_out, rr]]);
    rings = [for (l = lv) open_ring(o, l[1])];
    np = len(rings[0]);
    nr = len(lv);
    c = [0, z_star];
    K = cap_rings;
    cap_in = [for (k = [1 : K - 1]) each [for (p = rings[0]) c + (p - c) * k / K]];
    cap_out = [for (k = [1 : K - 1]) each [for (p = rings[nr - 1]) c + (p - c) * k / K]];
    pts = concat([for (k = [0 : nr - 1]) each [for (p = rings[k]) map3(p[0], p[1], lv[k][0])]],
                 [for (p = cap_in) map3(p[0], p[1], lv[0][0])],
                 [for (p = cap_out) map3(p[0], p[1], lv[nr - 1][0])],
                 [map3(c[0], c[1], lv[0][0]), map3(c[0], c[1], lv[nr - 1][0])]);
    b_in = nr * np;                      // first point of the inner cap rings
    b_out = b_in + (K - 1) * np;
    ci = b_out + (K - 1) * np;           // inner cap centre
    co = ci + 1;                         // outer cap centre
    function in_ring(k) = k == K ? 0 : b_in + (k - 1) * np;            // ring k of the inner cap (k = K: the loft's first ring)
    function out_ring(k) = k == K ? (nr - 1) * np : b_out + (k - 1) * np;
    faces = concat(
        [for (k = [0 : nr - 2], i = [0 : np - 1]) let(a = k * np + i, b = k * np + (i + 1) % np)
            each [[a, a + np, b + np], [a, b + np, b]]],
        [for (i = [0 : np - 1]) [ci, in_ring(1) + i, in_ring(1) + (i + 1) % np]],
        [for (k = [1 : K - 1], i = [0 : np - 1]) let(p = in_ring(k), q = in_ring(k + 1), j = (i + 1) % np)
            each [[p + i, q + i, q + j], [p + i, q + j, p + j]]],
        [for (i = [0 : np - 1]) [co, out_ring(1) + (i + 1) % np, out_ring(1) + i]],
        [for (k = [1 : K - 1], i = [0 : np - 1]) let(p = out_ring(k), q = out_ring(k + 1), j = (i + 1) % np)
            each [[p + i, q + j, q + i], [p + i, p + j, q + j]]]);
    polyhedron(points = pts, faces = faces, convexity = 10);
}

// Floor bar from front to back, its ends buried 2.5 mm in the walls, concave fillets where it meets them
function bar_outline(xb) = let(h = bar_w / 2, f = bar_fillet, w = h + f + 1, e = 2.5) [
    [[xb - w, -e], 0], [[xb + w, -e], 0], [[xb + w, -0.05], 0], [[xb + h, -0.05], f],
    [[xb + h, pocket_d + 0.05], f], [[xb + w, pocket_d + 0.05], 0], [[xb + w, pocket_d + e], 0],
    [[xb - w, pocket_d + e], 0], [[xb - w, pocket_d + 0.05], 0], [[xb - h, pocket_d + 0.05], f],
    [[xb - h, -0.05], f], [[xb - w, -0.05], 0]];
module floor_bars() {
    for (i = [0 : bar_n - 1])
        chamfered_outline(bar_outline(gap * (i + 1) + bar_w * i + bar_w / 2), floor_t, chamfer_bottom, cbar);
}

// UMS V1 socket block on the back face (y = Yb), its top at z = top: plan outline with the R2.83 fillets (tangent
// 0.05 mm inside the wall, so they cross the back face at a small angle) and a strip buried 1 mm in the wall
function block_outline() = [
    [[xs - 27, Yb - 1], 0], [[xs + 27, Yb - 1], 0], [[xs + 27, Yb - 0.05], 0],
    [[xs + ums_blk_w / 2, Yb - 0.05], ums_fillet_r], [[xs + ums_blk_w / 2, Yb + ums_blk_t], 0],
    [[xs - ums_blk_w / 2, Yb + ums_blk_t], 0], [[xs - ums_blk_w / 2, Yb - 0.05], ums_fillet_r],
    [[xs - 27, Yb - 0.05], 0]];
module socket_block(top) {
    difference() {
        translate([0, 0, top - ums_drop - 2]) chamfered_outline(block_outline(), ums_drop + 2, 0, 0);
        // 45 degree underside: z = top - ums_drop + (y - Yb)
        translate([xs, 0, 0]) rotate([90, 0, 90]) linear_extrude(60, center = true) polygon([
            [Yb - 1.5, top - ums_drop - 4], [Yb + ums_blk_t + 1, top - ums_drop - 4],
            [Yb + ums_blk_t + 1, top - ums_drop + ums_blk_t + 1], [Yb - 1.5, top - ums_drop - 1.5]]);
    }
}
// Dovetail slot, open at the bottom, closed at the top by the 45 degree ramp; its floor 0.0137 mm inside the back
// face so no cutter face lies on the wall face
module slot_cutter(top) {
    d = 0.0137;
    intersection() {
        translate([0, 0, top - ums_drop - 6]) linear_extrude(ums_drop + 6) polygon([
            [xs - ums_slot_root / 2 - d, Yb - d], [xs + ums_slot_root / 2 + d, Yb - d],
            [xs + ums_slot_mouth / 2 - 0.3, Yb + ums_blk_t + 0.3], [xs - ums_slot_mouth / 2 + 0.3, Yb + ums_blk_t + 0.3]]);
        translate([xs, 0, 0]) rotate([90, 0, 90]) linear_extrude(ums_slot_root + 4, center = true) polygon([
            [Yb - 1, top - ums_drop - 1 - d], [Yb + ums_blk_t + 1, top - ums_drop + ums_blk_t + 1 - d],
            [Yb + ums_blk_t + 1, top - ums_ramp + ums_blk_t + 1], [Yb - 1, top - ums_ramp - 1]]);
    }
}
// Detent dimple: a ball 0.4 mm outside the back face, cut flat 0.8 mm deep. It contains every vertex of the
// reference dimple (fitted to the UMS V1 STL: smallest ball about that centre + 0.01 mm for facets), so no UMS back
// part's bump meets more material than in UMS V1
module dimple(top) {
    translate([xs, Yb + ums_dimple_c, top - ums_dimple_drop]) intersection() {
        rotate([0, 0, 180 / 48]) sphere(r = ums_dimple_r, $fn = 48);
        translate([-2, -(ums_dimple_c + ums_dimple_sink), -2]) cube([4, 2, 4]);
    }
}

// Top outline points (counter-clockwise) of the back face with the socket block, from x = xs + x_cross to
// xs - x_cross: the visible part of each fillet arc (from where it crosses the back face to the block's side).
// The block's outer edge is drawn chamfer_top + 0.05 outside its face, so the top chamfer passes above it: that
// edge stays sharp as in UMS V1 - the catch of the wall mount's safety lock rests on it (1.4 mm on the flat top)
function block_top_pts() = let(fr = ums_fillet_r, cyf = Yb - 0.05 + fr, ac = asin((Yb - cyf) / fr), k = 12,
                               yo = Yb + ums_blk_t + chamfer_top + 0.05)
    concat([for (i = [0 : k]) let(ang = (-180 - ac) + ac * i / k)           // -180 - ac .. -180 (right fillet)
               [xs + ums_blk_w / 2 + fr + fr * cos(ang), cyf + fr * sin(ang)]],
           [[xs + ums_blk_w / 2, yo], [xs - ums_blk_w / 2, yo]],
           [for (i = [0 : k]) let(ang = ac * i / k)                          // 0 .. ac (left fillet)
               [xs - ums_blk_w / 2 - fr + fr * cos(ang), cyf + fr * sin(ang)]]);

// Mid-line positions from u0 to u1 (both ends), at most 1 mm apart; list helpers
function useq(u0, u1) = let(k = max(1, ceil(abs(u1 - u0) / 1.0))) [for (i = [0 : k]) u0 + (u1 - u0) * i / k];
function drop_first(v) = [for (i = [1 : len(v) - 1]) v[i]];
function drop_last(v) = [for (i = [0 : len(v) - 2]) v[i]];
function xy(p) = [p[0], p[1]];

// Holder top outline (counter-clockwise, no repeated points): outer face with the socket block, left window cap,
// inner face all round the pocket, right window cap
function holder_top_pts() = let(
    so = s_w + bull(t / 2),
    ub = a_f + 2 * a_q + b_s + (a_f - x_cross),            // back face, right of the socket block
    capn = [for (j = [0 : 16]) -t / 2 + t * j / 16])
    concat(
        [for (u = drop_last(useq(so, ub))) xy(map3(u, 0, t / 2))],
        block_top_pts(),
        [for (u = drop_first(drop_last(useq(-ub, -so)))) xy(map3(u, 0, t / 2))],
        [for (j = [16 : -1 : 0]) xy(map3(-(s_w + bull(capn[j])), 0, capn[j]))],
        [for (u = drop_first(useq(-so, -L2))) xy(map3(u, 0, -t / 2))],
        [for (u = drop_first(drop_last(useq(L2, so)))) xy(map3(u, 0, -t / 2))],
        [for (j = [0 : 15]) xy(map3(s_w + bull(capn[j]), 0, capn[j]))]);

// Keeps everything below the top chamfer and cuts one 45 degree chamfer c round the whole top outline
module top_trimmer(pts, top, c = chamfer_top) {
    o = [for (p = pts) [p, 0]];
    union() {
        translate([-60, -60, -1]) cube([pocket_w + 2 * t + 120, pocket_d + 2 * t + 120, top - c - 0.1 + 1]);
        loft([outline_ring(o, -0.2, top - c - 0.2), outline_ring(o, c + 0.2, top + 0.2)]);
    }
}

module holder() {
    intersection() {
        difference() {
            union() {
                difference() {
                    chamfered_outline(outer_outline(), H, chamfer_bottom, 0);
                    flared_opening(pocket_outline(), H, chamfer_bottom, 0);
                }
                floor_bars();
                socket_block(H);
            }
            opening_cutter();
            slot_cutter(H);
            dimple(H);
        }
        top_trimmer(holder_top_pts(), H);
    }
}

// Socket test piece: the top of the back wall with the socket, a foot in front so it stands while printing
function arc_pts(cxa, cya, r, a0, a1, k = 6) = [for (i = [0 : k]) [cxa + r * cos(a0 + (a1 - a0) * i / k), cya + r * sin(a0 + (a1 - a0) * i / k)]];
function coupon_top_pts() = let(x0 = xs - 30, x1 = xs + 30, y0 = Yb - t, r = min(2, t / 2 - 0.05))   // as rect_outline()
    concat(arc_pts(x0 + r, y0 + r, r, 180, 270), arc_pts(x1 - r, y0 + r, r, 270, 360), arc_pts(x1 - r, Yb - r, r, 0, 90),
           block_top_pts(), arc_pts(x0 + r, Yb - r, r, 90, 180));
module socket_test() {
    intersection() {
        difference() {
            union() {
                chamfered_outline(shifted(rect_outline([60, t], 2), xs, Yb - t / 2), coupon_h, chamfer_bottom, 0);
                chamfered_outline(shifted(rect_outline([58, 14 + t - 0.6], 2), xs, Yb - t - 14 + (14 + t - 0.6) / 2),
                                  3, chamfer_bottom, top_chamfer(3));
                socket_block(coupon_h);
            }
            slot_cutter(coupon_h);
            dimple(coupon_h);
        }
        top_trimmer(coupon_top_pts(), coupon_h);
    }
}

// ===== Build (print position: Z = 0 is the bed) =====
if (part == "holder") holder();
else if (part == "coupon_socket") socket_test();
else if (part == "all")
    print_plate([holder_size, coupon_size], plate_gap) {
        translate([-cx, -(holder_size[1] / 2 - t), 0]) holder();
        translate([-xs, -(Yb - t - 14 + coupon_size[1] / 2), 0]) socket_test();
    }
else assert(false, str("unknown part: ", part));

if ($preview && ghost != "none" && part == "holder") {
    dev = ghost == "rad5" ? [76, 36, 158] : [74, 25, 198];
    translate([cx, pocket_d - dev[1] / 2 - 1, z_f + 0.5]) ghost_device(dev);
}
