/*
   Shortened VW Beetle / Porsche 356 Aluminum Chassis
   Integrated with VW 4-Speed Transaxle & Mopar 340 V8
   All dimensions in millimeters (mm)
*/

$fn = 60;

// ==========================================
// --- Core Chassis Dimensions ---
// ==========================================
wheelbase_reduction = 300.0;
pan_length = 1529.0 - wheelbase_reduction;

pan_width_rear = 1220.0;
pan_width_front = 745.0;
alu_thickness = 5.0;
frame_adapter_thickness = 10.0; // Renamed to avoid conflict with motor adapter
clamp_thickness = 20.0;
tab_proj = 3.0;

spine_width = 180.0;
spine_height = 200.0;

rear_torsion_width = 630.0;
rear_torsion_dia = 76.0;
horn_inner_width = 305.0;
horn_length = 415.0;

frame_head_length = 370.0;
frame_head_width = 463.5;
beam_bolt_spacing_y = 170.0;
beam_bolt_spacing_z = 145.0;
front_beam_width = 850.0;
trailing_arm_length = 145.0;
spindle_protrusion = 230.0;
shock_tower_height = 300.0;

// ==========================================
// --- Powertrain & Adapter Parameters ---
// ==========================================
motor_adapter_thickness = 25.4;
center_bore_diameter = 290;

// VW Type 1 Transaxle Bolt Pattern [X, Y, Through Hole Dia, C-Bore Dia, C-Bore Depth]
vw_holes = [
    [-105, 140, 11, 22, 12],  // Top Left
    [105, 140, 11, 22, 12],   // Top Right
    [-115, -125, 11, 22, 12], // Bottom Left
    [115, -125, 11, 22, 12]   // Bottom Right
];

// Mopar LA 340 Engine Bolt Pattern
mopar_holes = [
    [-85, 160, 10.5, 16, 11],  // Top Left
    [85, 160, 10.5, 16, 11],   // Top Right
    [-170, 40, 10.5, 16, 11],  // Middle Left
    [170, 40, 10.5, 16, 11],   // Middle Right
    [-180, -90, 12.5, 19, 13], // Bottom Left
    [180, -90, 12.5, 19, 13]   // Bottom Right
];

mopar_dowels = [
    [-190, -30, 12.7],
    [190, -30, 12.7]
];

vw_starter_offset = [120, 40, 65];

// ==========================================
// --- Drivetrain Modules ---
// ==========================================

module adapter_plate() {
    difference() {
        color("Silver")
        hull() {
            for (p = mopar_holes) translate([p[0], p[1], 0]) cylinder(h=motor_adapter_thickness, d=p[3] + 20, $fn=50);
            for (p = mopar_dowels) translate([p[0], p[1], 0]) cylinder(h=motor_adapter_thickness, d=p[2] + 20, $fn=50);
            for (p = vw_holes) translate([p[0], p[1], 0]) cylinder(h=motor_adapter_thickness, d=p[3] + 20, $fn=50);
        }

        color("DimGray") translate([0, 0, -1]) cylinder(h=motor_adapter_thickness + 2, d=center_bore_diameter, $fn=100);
        color("DimGray") translate([vw_starter_offset[0], vw_starter_offset[1], -1]) cylinder(h=motor_adapter_thickness + 2, d=vw_starter_offset[2], $fn=50);

        for (p = mopar_holes) {
            color("Blue") {
                translate([p[0], p[1], -1]) cylinder(h=motor_adapter_thickness + 2, d=p[2], $fn=30);
                translate([p[0], p[1], motor_adapter_thickness - p[4] + 0.01]) cylinder(h=p[4] + 1, d=p[3], $fn=30);
            }
        }

        for (p = mopar_dowels) {
            color("Blue") translate([p[0], p[1], -1]) cylinder(h=motor_adapter_thickness + 2, d=p[2], $fn=30);
        }

        for (p = vw_holes) {
            color("Red") {
                translate([p[0], p[1], -1]) cylinder(h=motor_adapter_thickness + 2, d=p[2], $fn=30);
                translate([p[0], p[1], -1]) cylinder(h=p[4] + 1, d=p[3], $fn=30);
            }
        }
    }
}

module vw_4_speed_transaxle() {
    // Red polycogn mockup extending forward (into -Z in adapter coordinate space)
    color("#C41E3A") {
        // Bellhousing showing correct bolt bosses intersecting adapter
        difference() {
            translate([0, 0, -40]) cylinder(h=40, d=330, center=false);
            translate([0, 0, -41]) cylinder(h=42, d=280); // Hollow inner bellhousing
        }

        // Exact mounting bosses mapping to VW bolt holes
        for (p = vw_holes) {
            translate([p[0], p[1], -30]) cylinder(h=30, d=35);
        }

        // Starter motor bulge
        translate([vw_starter_offset[0], vw_starter_offset[1], -80]) cylinder(h=80, d=75);

        // Main gear casing
        translate([0, 0, -350]) cylinder(h=310, d1=110, d2=330, $fn=12);

        // Output drive flanges (Axles align laterally with X axis in adapter space)
        translate([0, 0, -180]) rotate([0, 90, 0]) cylinder(h=500, d=70, center=true);

        // Nose cone mount
        translate([0, 0, -420]) cylinder(h=70, d1=60, d2=110, $fn=8);
    }
}

module mopar_340_v8() {
    // V8 Engine Block extending rearward (into +Z in adapter coordinate space)
    color("#F96400") { // Mopar Orange

        // Rear mating block bosses to match Mopar bolt holes
        for(p = mopar_holes) {
            translate([p[0], p[1], 0]) cylinder(h=40, d=40);
        }

        // Main Crankcase
        translate([0, -50, 300]) cube([220, 180, 600], center=true);

        // Left & Right 90-degree Cylinder Banks
        translate([-80, 70, 300]) rotate([0, 0, 45]) cube([160, 160, 600], center=true);
        translate([80, 70, 300]) rotate([0, 0, -45]) cube([160, 160, 600], center=true);

        // Oil Pan
        translate([0, -180, 350]) cube([180, 100, 450], center=true);

        // Intake Manifold Base & Carb/Air Cleaner Assembly
        translate([0, 150, 300]) cube([120, 50, 450], center=true);
        translate([0, 220, 300]) cylinder(h=60, d=300, center=true); // Air Cleaner

        // Front Crank Pulley
        translate([0, -50, 620]) cylinder(h=60, d=180);
    }
}


// ==========================================
// --- Aluminum Chassis Modules ---
// ==========================================

module alu_flat_floor() {
    half_front = pan_width_front / 2;
    half_rear = pan_width_rear / 2;
    linear_extrude(height = alu_thickness)
    polygon(points=[
        [0, -half_front],
        [pan_length * 0.2, -half_rear * 0.9],
        [pan_length, -half_rear],
        [pan_length, half_rear],
        [pan_length * 0.2, half_rear * 0.9],
        [0, half_front]
    ]);
}

module alu_boxed_spine() {
    for(side = [-1, 1]) {
        translate([pan_length/2, side * (spine_width/2), spine_height/2]) {
            difference() {
                cube([pan_length, alu_thickness, spine_height], center=true);
                for(x = [-pan_length/2 + 150 : 250 : pan_length/2 - 100]) {
                    translate([x, 0, 0]) rotate([90, 0, 0]) cylinder(h=20, d=100, center=true);
                }
            }
        }
    }
    translate([pan_length/2, 0, spine_height]) cube([pan_length, spine_width + (alu_thickness*2), alu_thickness], center=true);
}

module alu_structural_bracing() {
    for(x = [200 : 300 : pan_length - 100]) {
        translate([x, 0, spine_height/2]) {
            difference() {
                cube([alu_thickness, spine_width, spine_height], center=true);
                rotate([0, 90, 0]) cylinder(h=20, d=90, center=true);
            }
        }
    }
    half_rear = pan_width_rear / 2;
    for(x = [350, 750, 1150]) {
        for(side = [-1, 1]) {
            translate([x, side * (spine_width/2 + (half_rear*0.9 - spine_width/2)/2), 30]) {
                difference() {
                    cube([alu_thickness, half_rear*0.9 - spine_width/2, 60], center=true);
                    rotate([90, 0, 0]) cylinder(h=500, d=35, center=true);
                }
            }
        }
    }
}

module alu_side_sills() {
    half_rear = pan_width_rear / 2;
    sill_width = 80;
    sill_height = 60;
    for(side = [-1, 1]) {
        hull() {
            translate([pan_length * 0.2, side * (half_rear * 0.9 - sill_width/2), sill_height/2]) cube([10, sill_width, sill_height], center=true);
            translate([pan_length, side * (half_rear - sill_width/2), sill_height/2]) cube([10, sill_width, sill_height], center=true);
        }
    }
}

module alu_rear_saddle_uprights() {
    upright_length = 350;
    upright_height = 350;
    for(side = [-1, 1]) {
        translate([pan_length - upright_length/2 - clamp_thickness/2, side * (horn_inner_width/2 + 30), upright_height/2]) {
            difference() {
                cube([upright_length, alu_thickness, upright_height], center=true);
                translate([20, 0, 40]) rotate([0, 90, 0]) cylinder(h=20, r=100, $fn=3, center=true);
            }
        }
        translate([pan_length - clamp_thickness/2, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
            difference() {
                cube([clamp_thickness, clamp_thickness, 160], center=true);
                translate([clamp_thickness/2, 0, 0]) rotate([90, 0, 0]) cylinder(h=40, d=rear_torsion_dia + 1, center=true);
                translate([0, 0, 55]) rotate([0, 90, 0]) cylinder(h=50, d=15, center=true);
                translate([0, 0, -55]) rotate([0, 90, 0]) cylinder(h=50, d=15, center=true);
            }
        }
    }
    translate([pan_length - 200, 0, upright_height - 50]) cube([alu_thickness, horn_inner_width + 60, 100], center=true);
}

module alu_rear_bearing_caps() {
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

module rear_clamp_bolts() {
    bolt_length = clamp_thickness * 2 + 10;
    for(side = [-1, 1]) {
        translate([pan_length, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
            for(z = [55, -55]) {
                translate([0, 0, z]) rotate([0, 90, 0]) cylinder(h=bolt_length, d=14, center=true);
                translate([bolt_length/2, 0, z]) rotate([0, 90, 0]) cylinder(h=8, d=22, $fn=6, center=true);
                translate([-bolt_length/2, 0, z]) rotate([0, 90, 0]) cylinder(h=8, d=22, $fn=6, center=true);
            }
        }
    }
}

module alu_frame_head_socket() {
    overlap_length = 120.0;
    for(side = [-1, 1]) {
        translate([-overlap_length/2, side * (spine_width/2 + frame_adapter_thickness/2), spine_height/2])
        cube([overlap_length, frame_adapter_thickness, spine_height], center=true);
    }
    translate([-overlap_length/2, 0, spine_height + frame_adapter_thickness/2]) cube([overlap_length, spine_width + frame_adapter_thickness*2, frame_adapter_thickness], center=true);
    translate([-overlap_length/2, 0, -frame_adapter_thickness/2]) cube([overlap_length, spine_width + frame_adapter_thickness*2, frame_adapter_thickness], center=true);
}

module socket_through_bolts() {
    for(x = [-30, -90]) {
        for(z = [spine_height * 0.25, spine_height * 0.75]) {
            translate([x, 0, z]) rotate([90, 0, 0]) cylinder(h=spine_width + 50, d=12, center=true);
        }
    }
    for(x = [-60]) {
        for(y = [spine_width * 0.3, -spine_width * 0.3]) {
            translate([x, y, spine_height/2]) cylinder(h=spine_height + 50, d=12, center=true);
        }
    }
}

module rear_torsion_assembly() {
    translate([pan_length, 0, rear_torsion_dia/2]) rotate([90, 0, 0]) cylinder(h = rear_torsion_width, d = rear_torsion_dia, center = true);
    horn_offset = horn_inner_width / 2;
    translate([pan_length, horn_offset, rear_torsion_dia/2]) rotate([0, 90, 0]) cylinder(h = horn_length, d = 40);
    translate([pan_length, -horn_offset, rear_torsion_dia/2]) rotate([0, 90, 0]) cylinder(h = horn_length, d = 40);
}

module front_frame_head() {
    translate([15, 0, 20]) cube([30, pan_width_front, 40], center=true);
    hull() {
        translate([-50, 0, spine_height/2]) cube([100, spine_width - 2, spine_height - 2], center=true);
        translate([-frame_head_length + 20, 0, spine_height/4]) cube([10, beam_bolt_spacing_y + 60, beam_bolt_spacing_z + 60], center=true);
    }
}

module perimeter_body_holes() {
    num_holes = 9;
    inset = 15;
    for (i = [0 : num_holes - 1]) {
        t = i / (num_holes - 1);
        x_pos = pan_length * 0.2 + t * (pan_length * 0.8);
        y_edge = (pan_width_rear * 0.9 / 2) + t * ((pan_width_rear / 2) - (pan_width_rear * 0.9 / 2));
        translate([x_pos, y_edge - inset, 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
        translate([x_pos, -(y_edge - inset), 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
    }
    for (x = [20, 80]) {
        translate([x, (pan_width_front/2) - inset, 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
        translate([x, -(pan_width_front/2) + inset, 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
    }
}

module front_beam_mount_holes() {
    translate([-frame_head_length, 0, spine_height/4]) {
        translate([0, beam_bolt_spacing_y/2, beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
        translate([0, -beam_bolt_spacing_y/2, beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
        translate([0, beam_bolt_spacing_y/2, -beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
        translate([0, -beam_bolt_spacing_y/2, -beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
    }
}

module vw_front_suspension() {
    color("#C41E3A") {
        translate([0, 0, beam_bolt_spacing_z/2]) rotate([90, 0, 0]) cylinder(h = front_beam_width, d = 50, center = true);
        translate([0, 0, -beam_bolt_spacing_z/2]) rotate([90, 0, 0]) cylinder(h = front_beam_width, d = 50, center = true);
        for(side = [-1, 1]) {
            translate([-10, side * beam_bolt_spacing_y/2, 0]) cube([20, 40, beam_bolt_spacing_z + 80], center=true);
        }
        for(side = [-1, 1]) {
            translate([0, side * front_beam_width/2, 0]) {
                hull() {
                    translate([0, -side*15, 0]) cube([30, 30, 100], center=true);
                    translate([0, -side*10, shock_tower_height - 60]) cube([30, 20, 40], center=true);
                }
                for(arm = [-1, 1]) {
                    arm_z = arm * beam_bolt_spacing_z/2;
                    translate([trailing_arm_length/2, 0, arm_z]) {
                        rotate([0, 90, 0]) cylinder(h = trailing_arm_length, d = 35, center = true);
                        translate([trailing_arm_length/2, 0, 0]) rotate([90, 0, 0]) cylinder(h = 45, d=50, center=true);
                    }
                }
                translate([trailing_arm_length, 0, 0]) {
                    cylinder(h = beam_bolt_spacing_z + 50, d=30, center=true);
                    translate([0, side * (spindle_protrusion - 20), -30]) {
                        rotate([90, 0, 0]) cylinder(h=40, d=280, center=true);
                        rotate([90, 0, 0]) cylinder(h=spindle_protrusion, d=30, center=true);
                    }
                }
                translate([trailing_arm_length - 30, side * 15, -beam_bolt_spacing_z/2]) {
                    rotate([-side*15, 0, 0]) cylinder(h = shock_tower_height, d1=45, d2=30);
                }
            }
        }
    }
}


// ==========================================
// --- Final Master Assembly ---
// ==========================================

difference() {
    union() {
        // Aluminum Chassis Structural Core
        color("#E0E5E5") {
            alu_flat_floor();
            alu_boxed_spine();
            alu_structural_bracing();
            alu_side_sills();
            alu_frame_head_socket();
            alu_rear_saddle_uprights();
            alu_rear_bearing_caps();
        }

        color("#222222") rear_torsion_assembly();
        color("#222222") front_frame_head();
    }

    color("DimGray") perimeter_body_holes();
    color("DimGray") front_beam_mount_holes();
    color("DimGray") socket_through_bolts();
}

color("Gold") rear_clamp_bolts();
socket_through_bolts();
translate([-frame_head_length, 0, spine_height/4]) vw_front_suspension();


// --- POWERTRAIN MOUNTING ---
// Transaxle outputs typically sit behind the torsion tube at pan_length + ~380mm
drivetrain_mount_x = pan_length + 380;
drivetrain_mount_z = rear_torsion_dia/2 + 20;

translate([drivetrain_mount_x, 0, drivetrain_mount_z])
// Rotate to map adapter space to chassis space:
// Adapter X (Lat) -> Chassis Y, Adapter Y (Up) -> Chassis Z, Adapter Z (Fwd/Rev) -> Chassis X
rotate([90, 0, 90])
{
    // 1. VW 4-Speed Gearbox (Red, extending forward)
    vw_4_speed_transaxle();

    // 2. Mopar to VW Adapter Plate (Positioned at Z=0 to Z=25.4mm)
    adapter_plate();

    // 3. Mopar 340 V8 (Orange, extending rearward off the adapter plate)
    translate([0, 0, motor_adapter_thickness])
    mopar_340_v8();
}
