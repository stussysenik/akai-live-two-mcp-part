// =====================================================================
// Akai MPC Live II / One / Touch -- Q-Link rotary knob (parametric)
// Fits the 4 capacitive Q-Link encoders (6 mm D-shaft).
// Modeled in INSTALLED orientation: D-socket opens on the BOTTOM face
// (panel side). Print socket-up. Reference dims from calipered
// community replacements & Akai spare part #1APT15106150 family.
// Render:  openscad -o qlink_knob.stl qlink_knob.scad
// =====================================================================

$fn = $preview ? 96 : 192;

/* [Knob body] */
knob_d     = 16.0;   // outer diameter (OEM ~15.5-16)
knob_h     = 15.0;   // total height above panel
taper      = 1.4;    // top narrower than base (per side *2 total)
top_chamf  = 1.2;
bot_chamf  = 0.6;

/* [Shaft socket - 6mm D-shaft encoder] */
shaft_d    = 6.0;    // shaft major diameter
shaft_flat = 4.7;    // across flats (flat to opposite wall)
bore_depth = 8.0;    // shallow! deep bores bottom out and never grip
fit_clear  = 0.25;   // diametral clearance; calibrate with fit_gauge.scad
mouth_chamf = 0.8;   // lead-in at socket mouth

/* [Grip knurl] */
flutes      = 48;
flute_r     = 0.55;
flute_depth = 0.32;
grip_h      = 6.5;

/* [Pointer] */
pointer_w     = 1.6;
pointer_depth = 0.8;

/* [Output] */
part = "knob"; // [knob, plate]
plate_n   = 4;
plate_gap = 6;
// flip single-knob exports socket-up: bore prints vertically for best
// dimensional accuracy on the fit-critical D-hole
print_ready = true;

R_base = knob_d / 2;
R_top  = R_base - taper;
Hc     = knob_h - top_chamf;

// ---------- helpers ----------
module d_hole(d, flat)              // flat faces -X
    rotate([0, 0, 90])
        intersection() {
            circle(d = d);
            translate([-flat / 2, -d]) square([d * 2, d * 2]);
        }

module body()                       // revolved silhouette, z=0 bottom face
    rotate_extrude()
        polygon([[0, 0], [R_base - bot_chamf, 0],
                 [R_base, bot_chamf], [R_base, Hc],
                 [R_top, knob_h], [0, knob_h]]);

module flutes_cut()
    for (i = [0 : flutes - 1])
        rotate([0, 0, i * 360 / flutes])
            translate([R_base - flute_depth / 2, 0, -0.5])
                cylinder(h = grip_h + 1, r = flute_r, $fn = 20);

module socket_cut() {
    d = shaft_d + fit_clear;
    f = shaft_flat + fit_clear;
    translate([0, 0, -0.01]) linear_extrude(bore_depth + 0.01) d_hole(d, f);
    translate([0, 0, -0.01]) cylinder(h = mouth_chamf + 0.01,
                                      d1 = d + 2 * mouth_chamf, d2 = d);
}

module pointer_cut()                // shallow radial groove, top face only
    translate([0, 0, knob_h - pointer_depth])
        linear_extrude(pointer_depth + 0.01)
            polygon([[-0.2, -pointer_w / 2], [R_top + 0.2, -pointer_w / 2],
                     [R_top + 0.2, pointer_w / 2], [-0.2, pointer_w / 2]]);

module qlink_knob()
    difference() {
        body();
        socket_cut();
        flutes_cut();
        pointer_cut();
    }

module plate() {                      // print helper: always socket-up
    pitch = knob_d + plate_gap;
    cols = ceil(sqrt(plate_n));
    for (i = [0 : plate_n - 1])
        translate([(i % cols) * pitch, floor(i / cols) * pitch, knob_h])
            rotate([180, 0, 0]) qlink_knob();
}

module output() { if (part == "plate") plate(); else qlink_knob(); }

if (print_ready && part == "knob")
    translate([0, 0, knob_h]) rotate([180, 0, 0]) output();
else
    output();

echo(str("OD=", knob_d, " H=", knob_h,
         " bore=", shaft_d + fit_clear, "/", shaft_flat + fit_clear,
         " depth=", bore_depth));
