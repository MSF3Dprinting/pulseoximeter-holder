// pulse_oximeter_holder_context.scad — context-of-use renders for the pulse oximeter holder (preview only)
// The holder hanging on a UMS V1 single hook (MIT, MSF3Dprinting/Universal-Mounting-System, the no-support STL in
// ref/) on a 25 mm bed rail, with the device as a light-blue stand-in. Never exported: the guard below refuses to
// render outside preview mode. Rendered by tools/render_views.py --context.

include <common.scad>
include <helpers.scad>
use <pulse_oximeter_holder.scad>

/* [Scene] */
// Scene to render
scene = "installed"; // [installed:Installed, exploded:Exploded, section:Section]
// Separation between the parts in the exploded view, mm
ctx_explode = 50; // [0:5:100]
// Normal of the section plane
section_axis = "x"; // [x:X - cut from left to right, y:Y - cut from front to back]
// Position of the section plane along its normal, mm
ctx_section_at = 36.2; // [-10:0.1:110]

// The exported holder instead of rendering the modules again ("" = render the modules)
ctx_installed_stl = "";

/* [Stand-ins - illustration only] */
// UMS V1 back part shown behind the holder ("" = none)
ctx_back_part = "ref/ums_v1_single_hook_no_support.stl";
// Device in the pocket
ctx_device = "rad5"; // [rad5:Masimo Rad-5 or Rad-5v, radg:Masimo Rad-G]
// Bed rail diameter, mm (the single hook takes 25 mm)
ctx_tube_d = 25; // [19:1:32]

assert($preview, "pulse_oximeter_holder_context.scad is for preview renders only - export the part from its own file");
assert(scene == "installed" || scene == "exploded" || scene == "section", str("unknown scene: ", scene));
assert(section_axis == "x" || section_axis == "y", str("section_axis must be x or y, not ", section_axis));

so = pox_socket();                       // [x, y of the back face, z of the top]
pk = pox_pocket();
fz = pox_floor_z();
dev = ctx_device == "rad5" ? [76, 36, 158] : [74, 25, 198];
dzb = so[2] - 120;                       // the UMS V1 STLs are drawn for a front part whose top is at z = 120
dxb = so[0] - 46;                        // ... and whose socket is centred on x = 46

module part_installed() { if (ctx_installed_stl != "") import(ctx_installed_stl, convexity = 10); else holder(); }
module back_part(dy = 0) {
    if (ctx_back_part != "") {
        color("gainsboro") translate([dxb, dy, dzb]) import(ctx_back_part, convexity = 10);
        color("silver") translate([so[0], 72.5 + dy, 164 + dzb]) rotate([0, 90, 0]) cylinder(d = ctx_tube_d, h = 240, center = true);
    }
}
module device_standin(dz = 0) {
    color("lightblue") translate([pk[0] / 2 - dev[0] / 2, pk[1] - dev[1] - 0.5, fz + 0.5 + dz]) cube(dev);
}

module scene_installed() {
    color("white") render() part_installed();
    back_part();
    device_standin();
}
module scene_exploded() {
    color("white") render() translate([0, 0, -ctx_explode]) part_installed();   // holder slid down off the hook
    back_part();
    device_standin(ctx_explode);                                                    // device lifted out
}
module scene_section() {
    // render_views.py looks at an X section from +X (it removes x > at) and at a Y section from -Y (it removes y < at)
    cutter = section_axis == "x" ? [ctx_section_at, -1000, -1000] : [-1000, ctx_section_at - 2000, -1000];
    color("white") render() difference() { part_installed(); translate(cutter) cube(2000); }
    color("lightblue") render() difference() { device_standin(); translate(cutter) cube(2000); }
}

if (scene == "installed") scene_installed();
else if (scene == "exploded") scene_exploded();
else scene_section();
