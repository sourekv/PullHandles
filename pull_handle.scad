// Parametric pull handle with finger grooves. Units mm.
// Modelled lying on its side, exactly as it prints: the layers follow the
// whole U shape, so pulling does not split the legs off. No supports.
//
// X = along the handle, Y = away from the panel (panel at y = 0), Z = width.
// Needs OpenscadPrintLib (on OPENSCADPATH).

use <OpenscadPrintLib/holes/bridged_hole.scad>

/* [Size] */
spacing = 105;      // distance between the screw axes (80 / 105 / 130 = 100 / 125 / 150 long)
gap     = 27;       // from the panel to the grip (23 / 27 / 31 for 100 / 125 / 150 long)
width   = 16;
grip    = 13;       // thickness of the grip bar
foot    = 20;       // length of each foot on the panel

/* [Finger grooves] */
grooves      = true;
groove_pitch = 18;  // finger spacing (18 / 18 / 21 for 100 / 125 / 150 long)
groove_depth = 3;

/* [Wood screws, inserted from the front] */
screw_d = 3.5;      // [3.5, 4, 5]
countersunk = true; // false = flat seat under the screw head
seat    = 8;        // straight hole under the head seat

/* [Print] */
fillet  = 3;        // radius of the rounded edges
layer_h = 0.2;      // slicer layer height

/* [Hidden] */
slope   = 25;       // rise of the outer 45 degree slope; the upright end below it grows with gap
max_run = 11;       // 45 degree corner between leg and grip ...
min_run = 7;        // ... shortened down to this to fit one more finger groove
e = 0.01;
groove_width = groove_pitch - 1;                    // leaves a small ridge between fingers
below = fillet + 1; // feet are drawn past the panel and cut off flat there
$fn = 64;

hole_d = screw_d + 0.5;                             // clearance hole
head_d = screw_d * 2 + 0.6;                         // head is 2 x screw_d, plus play
length = spacing + foot;
height = gap + grip;                                // from the panel to the front face
shoulder = height - slope;                          // keeps the corners equally thick
half = length / 2;
under = gap;                                        // grip underside
clear = length - 2 * foot;                          // room between the feet
// as many grooves as fit (up to 4), then as long a corner as they allow
count = grooves ? max(0, min(4, floor((clear - 2 * min_run - groove_width) / groove_pitch) + 1)) : 0;
inner_run = count > 0 ? min(max_run, (clear - (count - 1) * groove_pitch - groove_width) / 2) : max_run;
flat = clear - 2 * inner_run;                       // straight part of the underside

assert(flat > 0, "spacing is too short for these feet");
assert(under > inner_run, "gap is too small");
assert(shoulder > 0, "gap is too small for the outer slope");

module profile() {
    difference() {
        polygon([
            [-half, -below], [-half, shoulder], [-half + height - shoulder, height],
            [half - height + shoulder, height], [half, shoulder], [half, -below],
            [half - foot, -below], [half - foot, under - inner_run],
            [half - foot - inner_run, under], [-half + foot + inner_run, under],
            [-half + foot, under - inner_run], [-half + foot, -below]
        ]);
        if (count > 0) {
            r = (pow(groove_width / 2, 2) + pow(groove_depth, 2)) / (2 * groove_depth);
            for (i = [0 : count - 1])
                translate([(i - (count - 1) / 2) * groove_pitch, under])
                    intersection() {
                        translate([0, groove_depth - r]) circle(r = r, $fn = 96);
                        translate([-r, -e]) square([2 * r, groove_depth + 1]);
                    }
        }
    }
}

// all edges of both side faces rounded (the outline is concave, so the hull
// based extrude of OpenscadPrintLib cannot be used); the faces on the panel
// stay flat up to their edge
module body() {
    intersection() {
        rounded_body();
        translate([-half - 1, 0, -1]) cube([length + 2, height + 1, width + 2]);
    }
}

module rounded_body() {
    if (fillet > 0)
        minkowski() {
            translate([0, 0, fillet])
                linear_extrude(width - 2 * fillet - e) offset(delta = -fillet) profile();
            rounder(fillet);
        }
    else
        linear_extrude(width) profile();
}

// Ball of radius r whose lower part ends in its own 45 degree tangent: the bed
// edge looks rounded and still prints without supports (same shape as the
// "tangent" bottom of OpenscadPrintLib fillets). The upper part is its mirror
// image, only for looks, so both sides of the handle match.
module rounder(r) {
    c = r * (1 - cos(45));      // height of the straight part
    rotate_extrude($fn = 32)
        polygon(concat(
            [[0, -r], [r - 2 * c, -r]],
            [for (i = [0 : 12]) let(a = -45 + 90 * i / 12) [r * cos(a), r * sin(a)]],
            [[r - 2 * c, r], [0, r]]
        ));
}

// screw hole, head seat (90 degree countersink or flat) and a bore of the head
// diameter up to the front; horizontal in print: bridged roof toward +Z
module screw() {
    cone = countersunk ? (head_d - hole_d) / 2 : 0;
    translate([0, -1, 0]) rotate([0, 0, 90])
        bridged_hole(d = hole_d, l = seat + 2, layer_h = layer_h, center = false);
    if (cone > 0)
        translate([0, seat, 0]) rotate([-90, 0, 0]) cylinder(d1 = hole_d, d2 = head_d + 0.04, h = cone + 0.02, $fn = 48);
    translate([0, seat + cone, 0]) rotate([0, 0, 90])
        bridged_hole(d = head_d, l = height, layer_h = layer_h, center = false);
}

difference() {
    body();
    for (x = [-spacing / 2, spacing / 2])
        translate([x, 0, width / 2]) screw();
}
