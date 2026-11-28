/*
   Engine Cradle & Exploded Chassis Attachment View
   Mopar 340 V8 to Shortened Aluminum VW Chassis
   All dimensions in millimeters (mm)
*/

include <../workshop/scad-libs/workshop.scad>

$fn = 60;

// ==========================================
// --- Exploded View Control ---
// ==========================================
// Change this value to 0 to see the fully assembled mount
explode_dist = 120;

// ==========================================
// --- Core Dimensions ---
// ==========================================
wheelbase_reduction = 300.0;
pan_length = 1529.0 - wheelbase_reduction;

pan_width_rear = 1220.0;
pan_width_front = 745.0;
alu_thickness = 5.0;
clamp_thickness = 20.0;

spine_width = 180.0;
spine_height = 200.0;

rear_torsion_width = 630.0;
rear_torsion_dia = 76.0;
horn_inner_width = 305.0;
horn_length = 415.0;

// ==========================================
// --- 1. Engine Cradle (The Focus) ---
// ==========================================
module engine_cradle() {
    color("#111111") { // Black Powdercoat
        for(side = [-1, 1]) {
            // Front Cradle Plates - Sandwich bolted directly behind the aluminum rear bearing caps
            translate([pan_length + 30, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
                difference() {
                    cube([20, 60, 160], center=true);
                    translate([0, 0, 55]) rotate([0, 90, 0]) cylinder(h=30, d=15, center=true);
                    translate([0, 0, -55]) rotate([0, 90, 0]) cylinder(h=30, d=15, center=true);
                }
            }

            // Vertical Drop Brace
            translate([pan_length + 30, side * (horn_inner_width/2 + 30), -12.5]) cube([20, 50, 75], center=true);

            // Heavy Box-Tube Rails running rearward under the block
            translate([pan_length + 420, side * (horn_inner_width/2 + 30), -50]) cube([800, 50, 50], center=true);

            // Engine Mount Brackets rising up to meet the Mopar Bosses
            hull() {
                translate([1889, side * (horn_inner_width/2 + 30), -50]) cube([100, 50, 50], center=true);
                translate([1889, side * 140, -22]) cube([80, 20, 100], center=true);
            }
        }

        // High-strength Crossmembers bridging the rails
        translate([2050, 0, -50]) cube([50, 365, 50], center=true);
        translate([1650, 0, -50]) cube([50, 365, 50], center=true);
    }
}

// ==========================================
// --- 2. Hardware Modules ---
// ==========================================
module gold_clamp_bolts() {
    color("Gold") {
        // Extended High-Tensile Bolts (M14)
        bolt_length = 130;
        for(side = [-1, 1]) {
            translate([pan_length + 10, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
                for(z = [55, -55]) {
                    // Bolt Shank
                    translate([0, 0, z]) rotate([0, 90, 0]) cylinder(h=bolt_length, d=14, center=true);
                    // Bolt Head (Front side of the saddle)
                    translate([-bolt_length/2, 0, z]) rotate([0, 90, 0]) cylinder(h=10, d=22, $fn=6, center=true);
                    // Nut and Washer (Rear side of the cradle plate)
                    translate([bolt_length/2, 0, z]) rotate([0, 90, 0]) cylinder(h=10, d=22, $fn=6, center=true);
                }
            }
        }
    }
}

module engine_mount_hardware() {
    color("Gold") {
        for(side = [-1, 1]) {
            for(x_off = [-20, 20]) {
                for(z_off = [-25, 25]) {
                    translate([1889 + x_off, side * 130, -22 + z_off]) rotate([90, 0, 0]) {
                        cylinder(h=50, d=10, center=true);
                        translate([0, 0, side * 22]) cylinder(h=6, d=16, $fn=6, center=true);
                    }
                }
            }
        }
    }
}

// ==========================================
// --- 3. Partial Chassis Reference ---
// ==========================================
module chassis_rear_section() {
    color("#E0E5E5") {
        // Main Spine Rear Portion
        translate([pan_length - 200, 0, spine_height/2])
            cube([400, spine_width + (alu_thickness*2), spine_height], center=true);

        // Front Saddle Uprights (Fixed to Chassis)
        upright_length = 350;
        upright_height = 350;
        for(side = [-1, 1]) {
            translate([pan_length - upright_length/2 - clamp_thickness/2, side * (horn_inner_width/2 + 30), upright_height/2]) {
                difference() {
                    cube([upright_length, alu_thickness, upright_height], center=true);
                    translate([20, 0, 40]) rotate([0, 90, 0]) cylinder(h=20, r=100, $fn=3, center=true);
                }
            }
            // Front Clamping Boss
            translate([pan_length - clamp_thickness/2, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
                difference() {
                    cube([clamp_thickness, clamp_thickness, 160], center=true);
                    translate([clamp_thickness/2, 0, 0]) rotate([90, 0, 0]) cylinder(h=40, d=rear_torsion_dia + 1, center=true);
                    translate([0, 0, 55]) rotate([0, 90, 0]) cylinder(h=50, d=15, center=true);
                    translate([0, 0, -55]) rotate([0, 90, 0]) cylinder(h=50, d=15, center=true);
                }
            }
        }
    }
    // Steel Torsion Tube (Fixed to Chassis)
    color("#222222") {
        translate([pan_length, 0, rear_torsion_dia/2]) rotate([90, 0, 0]) cylinder(h = rear_torsion_width, d = rear_torsion_dia, center = true);
    }
}

module alu_rear_bearing_caps() {
    color("#E0E5E5") {
        for(side = [-1, 1]) {
            translate([pan_length + clamp_thickness/2, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
                difference() {
                    cube([clamp_thickness, clamp_thickness, 160], center=true);
                    translate([-clamp_thickness/2, 0, 0]) rotate([90, 0, 0]) cylinder(h=40, d=rear_torsion_dia + 1, center=true);
                    translate([0, 0, 55]) rotate([0, 90, 0]) cylinder(h=50, d=15, center=true);
                    translate([0, 0, -55]) rotate([0, 90, 0]) cylinder(h=50, d=15, center=true);
                }
            }
        }
    }
}

// ==========================================
// --- Master Exploded Assembly ---
// ==========================================

// Layer 1: The chassis and torsion tube (Fixed at 0 offset)
chassis_rear_section();

// Layer 2: The Aluminum Bearing Caps (Pushed back by 1x explode_dist)
translate([explode_dist, 0, 0]) {
    alu_rear_bearing_caps();
}

// Layer 3: The Engine Cradle (Pushed back by 2x explode_dist)
translate([explode_dist * 2, 0, 0]) {
    engine_cradle();
    engine_mount_hardware(); // Hardware attaching engine to cradle moves with the cradle
}

// Layer 4: The Main Clamp Bolts (Pushed back by 3x explode_dist to show they pass through the whole stack)
translate([explode_dist * 3, 0, 0]) {
    gold_clamp_bolts();
}
