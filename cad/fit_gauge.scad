// =====================================================================
// Fit gauge -- print this FIRST. Press each stepped D-bore onto the
// real Q-Link shaft; the tightest hole that slides on with slight
// resistance is your printer's fit_clear. Set it in qlink_knob.scad.
// Rings are marked by dot count: 1 dot = 0.10 mm ... 6 dots = 0.35 mm.
// =====================================================================

$fn = $preview ? 96 : 192;

shaft_d    = 6.0;
shaft_flat = 4.7;
gauge_h    = 5.0;
steps      = [0.10, 0.15, 0.20, 0.25, 0.30, 0.35]; // candidate clearances
pad        = 2.5;

module d_hole(d, flat)              // flat faces -X
    rotate([0, 0, 90])
        intersection() {
            circle(d = d);
            translate([-flat / 2, -d]) square([d * 2, d * 2]);
        }

pitch = (shaft_d + 1.6) + pad * 2 + shaft_d;
for (i = [0 : len(steps) - 1]) {
    c = steps[i];
    translate([(i % 3) * pitch, floor(i / 3) * pitch, 0]) {
        difference() {
            cylinder(h = gauge_h, d = shaft_d + c + pad * 2);
            translate([0, 0, -0.01]) linear_extrude(gauge_h + 2)
                d_hole(shaft_d + c, shaft_flat + c);
        }
        for (k = [0 : i])                             // index dots, front row
            translate([-2.75 + k * 1.1, -(shaft_d / 2 + pad) + 1.15, gauge_h - 0.5])
                cylinder(h = 0.6, r = 0.4, $fn = 16);
    }
}
