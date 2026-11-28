/*
   Shortened VW Beetle / Porsche 356 Aluminum Chassis
   Integrated with VW 4-Speed, Mopar 340 V8, Cradle, and Orange Rear Suspension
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
frame_adapter_thickness = 10.0;
clamp_thickness = 20.0;

spine_width = 180.0;
spine_height = 200.0;

rear_torsion_width = 630.0;
rear_torsion_dia = 76.0;
horn_inner_width = 305.0;
horn_length = 415.0;

frame_head_length = 370.0;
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

vw_holes = [
    [-105, 140, 11, 22, 12],  [105, 140, 11, 22, 12],
    [-115, -125, 11, 22, 12], [115, -125, 11, 22, 12]
];

mopar_holes = [
    [-85, 160, 10.5, 16, 11],  [85, 160, 10.5, 16, 11],
    [-170, 40, 10.5, 16, 11],  [170, 40, 10.5, 16, 11],
    [-180, -90, 12.5, 19, 13], [180, -90, 12.5, 19, 13]
];

mopar_dowels = [[-190, -30, 12.7], [190, -30, 12.7]];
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
        for (p = mopar_dowels) color("Blue") translate([p[0], p[1], -1]) cylinder(h=motor_adapter_thickness + 2, d=p[2], $fn=30);
        for (p = vw_holes) {
            color("Red") {
                translate([p[0], p[1], -1]) cylinder(h=motor_adapter_thickness + 2, d=p[2], $fn=30);
                translate([p[0], p[1], -1]) cylinder(h=p[4] + 1, d=p[3], $fn=30);
            }
        }
    }
}

module vw_4_speed_transaxle() {
    color("#C41E3A") {
        difference() {
            translate([0, 0, -40]) cylinder(h=40, d=330, center=false);
            translate([0, 0, -41]) cylinder(h=42, d=280);
        }
        for (p = vw_holes) translate([p[0], p[1], -30]) cylinder(h=30, d=35);
        translate([vw_starter_offset[0], vw_starter_offset[1], -80]) cylinder(h=80, d=75);
        translate([0, 0, -350]) cylinder(h=310, d1=110, d2=330, $fn=12);

        // Output flanges
        translate([0, 0, -180]) rotate([0, 90, 0]) cylinder(h=300, d=70, center=true);

        // Nose Cone
        translate([0, 0, -420]) cylinder(h=70, d1=60, d2=110, $fn=8);
    }
}

module mopar_340_v8() {
    color("#F96400") { // Mopar Orange
        for(p = mopar_holes) translate([p[0], p[1], 0]) cylinder(h=40, d=40);

        // Engine Block
        translate([0, -60, 280]) cube([240, 180, 560], center=true);
        translate([-90, 60, 280]) rotate([0, 0, 45]) cube([150, 150, 560], center=true);
        translate([90, 60, 280]) rotate([0, 0, -45]) cube([150, 150, 560], center=true);

        // Oil Pan
        translate([0, -180, 300]) cube([200, 140, 400], center=true);

        // Intake
        translate([0, 140, 280]) cube([120, 50, 520], center=true);

        // Water Pump
        translate([0, -20, 590]) cube([180, 120, 60], center=true);
    }

    // Valve Covers
    color("Silver") {
        translate([-160, 130, 280]) rotate([0, 0, 45]) cube([130, 60, 560], center=true);
        translate([160, 130, 280]) rotate([0, 0, -45]) cube([130, 60, 560], center=true);
        translate([0, 250, 280]) cylinder(h=60, d=350, center=true);
    }

    color("DimGray") translate([0, 190, 280]) cube([140, 80, 200], center=true);
    color("#222222") translate([0, -90, 630]) cylinder(h=60, d=160);

    // Engine Mount Bosses
    color("DimGray") {
        translate([-120, -80, 280]) cube([20, 80, 100], center=true);
        translate([120, -80, 280]) cube([20, 80, 100], center=true);
    }
}


// ==========================================
// --- Suspension Modules ---
// ==========================================

module vw_rear_suspension() {
    color("#FFA500") { // Solid Orange
        axle_x = pan_length + 380;
        axle_z = rear_torsion_dia/2 + 20;
        track_width = 1380;
        hub_y = track_width / 2;
        rotor_dia = 280;
        rotor_thick = 12;

        for(side = [-1, 1]) {
            // 1. Spring Plates (Torsion tube to wheel hub)
            hull() {
                translate([pan_length, side * (rear_torsion_width/2 + 10), rear_torsion_dia/2])
                    cube([40, 10, 80], center=true);
                translate([axle_x, side * (hub_y - 45), axle_z])
                    rotate([90, 0, 0]) cylinder(h=10, d=90, center=true);
            }

            // 2. Trailing/Diagonal Arms
            hull() {
                translate([pan_length, side * 150, rear_torsion_dia/2 - 30])
                    rotate([0, 90, 0]) cylinder(h=50, d=40, center=true);
                translate([axle_x, side * (hub_y - 45), axle_z])
                    rotate([90, 0, 0]) cylinder(h=10, d=90, center=true);
            }

            // 3. CV Axle Shafts
            // Connects transaxle output flanges to the wheel hubs
            translate([axle_x, side * (150 + hub_y)/2, axle_z])
                rotate([90, 0, 0]) cylinder(h=(hub_y - 150), d=28, center=true);

            // Inner CV Boots
            translate([axle_x, side * 150, axle_z])
                rotate([90, 0, 0]) cylinder(h=40, d=85, center=true);

            // Outer CV Boots
            translate([axle_x, side * (hub_y - 50), axle_z])
                rotate([90, 0, 0]) cylinder(h=40, d=85, center=true);

            // 4. Brake Rotors
            translate([axle_x, side * hub_y, axle_z]) {
                rotate([90, 0, 0]) {
                    cylinder(h=rotor_thick, d=rotor_dia, center=true);
                    translate([0, 0, side * 15]) cylinder(h=25, d=70, center=true); // Hub protrusion
                }
            }

            // 5. Brake Calipers (Mounted on the rearward edge of the rotor)
            translate([axle_x + (rotor_dia/2 - 15), side * hub_y, axle_z]) {
                cube([50, 45, 110], center=true);
            }
        }
    }
}


// ==========================================
// --- Engine Cradle & Mounts ---
// ==========================================
module engine_cradle() {
    color("#111111") {
        for(side = [-1, 1]) {
            // Front Cradle Plates
            translate([pan_length + 30, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
                difference() {
                    cube([20, 60, 160], center=true);
                    translate([0, 0, 55]) rotate([0, 90, 0]) cylinder(h=30, d=15, center=true);
                    translate([0, 0, -55]) rotate([0, 90, 0]) cylinder(h=30, d=15, center=true);
                }
            }

            // Vertical Drop Brace
            translate([pan_length + 30, side * (horn_inner_width/2 + 30), -12.5]) cube([20, 50, 75], center=true);

            // Extended Box-Tube Rails
            translate([pan_length + 460, side * (horn_inner_width/2 + 30), -50]) cube([900, 50, 50], center=true);

            // Engine Mount Brackets rising up to meet the Mopar Bosses at updated X=2069
            hull() {
                translate([2069, side * (horn_inner_width/2 + 30), -50]) cube([100, 50, 50], center=true);
                translate([2069, side * 120, -22]) cube([80, 20, 100], center=true);
            }
        }

        // Heavy Crossmembers
        translate([2029, 0, -50]) cube([50, 365, 50], center=true);
        translate([1629, 0, -50]) cube([50, 365, 50], center=true);
    }
}

module gold_bolts_and_hardware() {
    color("Gold") {
        bolt_length = 110;
        for(side = [-1, 1]) {
            translate([pan_length + 10, side * (horn_inner_width/2 + 30), rear_torsion_dia/2]) {
                for(z = [55, -55]) {
                    translate([0, 0, z]) rotate([0, 90, 0]) cylinder(h=bolt_length, d=14, center=true);
                    translate([-bolt_length/2, 0, z]) rotate([0, 90, 0]) cylinder(h=10, d=22, $fn=6, center=true);
                    translate([bolt_length/2, 0, z]) rotate([0, 90, 0]) cylinder(h=10, d=22, $fn=6, center=true);
                }
            }
        }

        // Cradle-to-Engine Mount Bolts
        for(side = [-1, 1]) {
            for(x_off = [-20, 20]) {
                for(z_off = [-25, 25]) {
                    translate([2069 + x_off, side * 110, -22 + z_off]) rotate([90, 0, 0]) {
                        cylinder(h=50, d=10, center=true);
                        translate([0, 0, side * 22]) cylinder(h=6, d=16, $fn=6, center=true);
                    }
                }
            }
        }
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
        [0, -half_front], [pan_length * 0.2, -half_rear * 0.9],
        [pan_length, -half_rear], [pan_length, half_rear],
        [pan_length * 0.2, half_rear * 0.9], [0, half_front]
    ]);
}

module alu_boxed_spine() {
    for(side = [-1, 1]) {
        translate([pan_length/2, side * (spine_width/2), spine_height/2]) {
            difference() {
                cube([pan_length, alu_thickness, spine_height], center=true);
                for(x = [-pan_length/2 + 150 : 250 : pan_length/2 - 100]) translate([x, 0, 0]) rotate([90, 0, 0]) cylinder(h=20, d=100, center=true);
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
    color("Gold") {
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

module vw_front_suspension() {
    color("#C41E3A") {
        translate([0, 0, beam_bolt_spacing_z/2]) rotate([90, 0, 0]) cylinder(h = front_beam_width, d = 50, center = true);
        translate([0, 0, -beam_bolt_spacing_z/2]) rotate([90, 0, 0]) cylinder(h = front_beam_width, d = 50, center = true);
        for(side = [-1, 1]) translate([-10, side * beam_bolt_spacing_y/2, 0]) cube([20, 40, beam_bolt_spacing_z + 80], center=true);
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
                translate([trailing_arm_length - 30, side * 15, -beam_bolt_spacing_z/2]) rotate([-side*15, 0, 0]) cylinder(h = shock_tower_height, d1=45, d2=30);
            }
        }
    }
}

// ==========================================
// --- Master Assembly ---
// ==========================================
difference() {
    union() {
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

    color("DimGray") {
        for (i = [0 : 8]) {
            t = i / 8;
            x_pos = pan_length * 0.2 + t * (pan_length * 0.8);
            y_edge = (pan_width_rear * 0.9 / 2) + t * ((pan_width_rear / 2) - (pan_width_rear * 0.9 / 2));
            translate([x_pos, y_edge - 15, 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
            translate([x_pos, -(y_edge - 15), 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
        }
        for (x = [20, 80]) {
            translate([x, (pan_width_front/2) - 15, 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
            translate([x, -(pan_width_front/2) + 15, 0]) cylinder(h = 150, d = 9, $fn=16, center=true);
        }
    }
    color("DimGray") translate([-frame_head_length, 0, spine_height/4]) {
        translate([0, beam_bolt_spacing_y/2, beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
        translate([0, -beam_bolt_spacing_y/2, beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
        translate([0, beam_bolt_spacing_y/2, -beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
        translate([0, -beam_bolt_spacing_y/2, -beam_bolt_spacing_z/2]) rotate([0, 90, 0]) cylinder(h = 150, d = 13, center = true);
    }
    socket_through_bolts();
}

socket_through_bolts();
translate([-frame_head_length, 0, spine_height/4]) vw_front_suspension();


// --- POWERTRAIN, SUSPENSION, & CRADLE MOUNTING ---
// Transaxle bellhousing face offset to place axles accurately at pan_length + 380mm
drivetrain_mount_x = pan_length + 560;
drivetrain_mount_z = rear_torsion_dia/2 + 20;

vw_rear_suspension();
engine_cradle();
gold_bolts_and_hardware();

translate([drivetrain_mount_x, 0, drivetrain_mount_z])
// Adjusted rotation block to perfectly align lateral axles to chassis Y and engine rear to chassis X
rotate([0, -90, -90])
{
    // 1. VW 4-Speed Gearbox
    vw_4_speed_transaxle();

    // 2. Mopar to VW Adapter Plate
    adapter_plate();

    // 3. Mopar 340 V8
    translate([0, 0, motor_adapter_thickness]) mopar_340_v8();
}
