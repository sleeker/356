/*
   Standalone Mopar 340 LA V8 to VW Type 1 4-Speed Transaxle Adapter Plate
   Extracted from scad/chassis_356.scad with 2D/3D export toggle for LowRider v4 CNC
   All dimensions in millimeters (mm)
*/

include <../workshop/scad-libs/workshop.scad>
include <../workshop/scad-libs/cnc_helpers.scad>

$fn = 60;
export_2d = false; // Set true (-D export_2d=true) to export 1:1 mm DXF drilling/routing profile

motor_adapter_thickness = 25.4; // 1.0 inch (25.4 mm) 6061-T6 billet aluminum plate
center_bore_diameter    = 290.0;

// [x, y, through_hole_d, counterbore_d, counterbore_depth]
vw_holes = [
    [-105,  140, 11.0, 22.0, 12.0], [ 105,  140, 11.0, 22.0, 12.0],
    [-115, -125, 11.0, 22.0, 12.0], [ 115, -125, 11.0, 22.0, 12.0]
];

mopar_holes = [
    [ -85,  160, 10.5, 16.0, 11.0], [  85,  160, 10.5, 16.0, 11.0],
    [-170,   40, 10.5, 16.0, 11.0], [ 170,   40, 10.5, 16.0, 11.0],
    [-180,  -90, 12.5, 19.0, 13.0], [ 180,  -90, 12.5, 19.0, 13.0]
];

mopar_dowels      = [[-190, -30, 12.7], [190, -30, 12.7]];
vw_starter_offset = [120, 40, 65];

// Overall bounding box (~416 x 342 x 25.4 mm) fits easily on LowRider v4 CNC (1200 x 2400 mm)
assert_fits_lowrider_v4([420, 350, motor_adapter_thickness], "adapter_plate_340_to_vw");

module adapter_plate_2d() {
    difference() {
        hull() {
            for (p = mopar_holes)  translate([p[0], p[1]]) circle(d = p[3] + 20);
            for (p = mopar_dowels) translate([p[0], p[1]]) circle(d = p[2] + 20);
            for (p = vw_holes)     translate([p[0], p[1]]) circle(d = p[3] + 20);
        }
        circle(d = center_bore_diameter, $fn = 100);
        translate([vw_starter_offset[0], vw_starter_offset[1]])
            circle(d = vw_starter_offset[2]);
        for (p = mopar_holes)  translate([p[0], p[1]]) circle(d = p[2]);
        for (p = mopar_dowels) translate([p[0], p[1]]) circle(d = p[2]);
        for (p = vw_holes)     translate([p[0], p[1]]) circle(d = p[2]);
    }
}

module adapter_plate_3d() {
    difference() {
        color("Silver")
            linear_extrude(height = motor_adapter_thickness, convexity = 10)
                adapter_plate_2d();

        // Mopar counterbores (top face)
        for (p = mopar_holes) {
            translate([p[0], p[1], motor_adapter_thickness - p[4] + 0.01])
                cylinder(h = p[4] + 1, d = p[3], $fn = 36);
        }
        // VW counterbores (bottom face)
        for (p = vw_holes) {
            translate([p[0], p[1], -1])
                cylinder(h = p[4] + 1, d = p[3], $fn = 36);
        }
    }
}

if (export_2d) {
    adapter_plate_2d();
} else {
    adapter_plate_3d();
}
