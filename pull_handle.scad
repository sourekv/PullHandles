// Parametric pull handle with finger grooves. Units mm.
// Modelled lying on its side, exactly as it prints: the layers follow the
// whole U shape, so pulling does not split the legs off. No supports.
//
// X = along the handle, Y = away from the panel (panel at y = 0), Z = width.
// Needs OpenscadPrintLib (on OPENSCADPATH).

use <OpenscadPrintLib/holes/bridged_hole.scad>

/* [Size] */
spacing = 105;      // distance between the screw axes (80 / 105 / 130 = 100 / 125 / 150 long)
height  = 36;       // from the panel to the front face
width   = 16;
grip    = 13;       // thickness of the grip bar
foot    = 20;       // length of each foot on the panel

/* [Finger grooves] */
grooves      = true;
groove_pitch = 18;
groove_width = 17;
groove_depth = 3;

/* [Screws, inserted from the front] */
head   = "socket";  // [socket, countersunk]
hole_d = 4.5;       // M4 clearance
head_d = 8.2;       // M4 socket head 8.2, M4 countersunk 8.6
seat   = 8;         // material left under the head

/* [Print] */
chamfer = 1.2;
layer_h = 0.2;      // slicer layer height

/* [Hidden] */
shoulder = 11;      // height of the outer upright end before the 45 degree slope
inner_run = 11;     // 45 degree corner between leg and grip
e = 0.01;
$fn = 64;

length = spacing + foot;
half = length / 2;
under = height - grip;                              // grip underside
flat = 2 * (half - foot - inner_run);               // straight part of the underside
count = grooves ? floor(flat / groove_pitch) : 0;

assert(flat > 0, "spacing is too short for these feet");
assert(under > inner_run, "height is too small for this grip thickness");

module profile() {
    difference() {
        polygon([
            [-half, 0], [-half, shoulder], [-half + height - shoulder, height],
            [half - height + shoulder, height], [half, shoulder], [half, 0],
            [half - foot, 0], [half - foot, under - inner_run],
            [half - foot - inner_run, under], [-half + foot + inner_run, under],
            [-half + foot, under - inner_run], [-half + foot, 0]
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

// all edges of both side faces chamfered 45 degrees (the outline is concave,
// so a hull based extrude cannot be used)
module body() {
    if (chamfer > 0)
        minkowski() {
            translate([0, 0, chamfer])
                linear_extrude(width - 2 * chamfer - e) offset(delta = -chamfer) profile();
            bicone(chamfer);
        }
    else
        linear_extrude(width) profile();
}

module bicone(c) {
    cylinder(r1 = c, r2 = 0, h = c, $fn = 8);
    translate([0, 0, -c]) cylinder(r1 = 0, r2 = c, h = c, $fn = 8);
}

// screw hole and head bore, horizontal in print: bridged roof toward +Z
module screw() {
    translate([0, -1, 0]) rotate([0, 0, 90])
        bridged_hole(d = hole_d, l = seat + 2, layer_h = layer_h, center = false);
    cone = head == "countersunk" ? (head_d - hole_d) / 2 : 0;
    if (cone > 0)
        translate([0, seat, 0]) rotate([-90, 0, 0]) cylinder(d1 = hole_d, d2 = head_d, h = cone + e);
    translate([0, seat + cone, 0]) rotate([0, 0, 90])
        bridged_hole(d = head_d, l = height, layer_h = layer_h, center = false);
}

difference() {
    body();
    for (x = [-spacing / 2, spacing / 2])
        translate([x, 0, width / 2]) screw();
}
