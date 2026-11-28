# OpenSCAD Models & Revision History (`scad/`)

All units are in millimeters (`mm`). Front of car is **`-X`** (`X = -225 mm` front axle); rear of car is **`+X`** (`X = +1609 mm` rear axle).

## Active Models

| File | Description |
| :--- | :--- |
| [`chassis_356.scad`](./chassis_356.scad) | Master full-car parametric model (Rev 12 + `workshop.scad` integration): shortened aluminum spine/floorpan chassis, front beam, orange VW IRS suspension & `280 mm` disc brakes, detailed red VW 4-speed transaxle, `25.4 mm` adapter plate, dimensionally accurate Mopar 340 LA V8, black engine cradle + gold fasteners, red forward-facing Speedster seats on tracks, and transparent Porsche 356 Speedster body shell. |
| [`engine_cradle_exploded.scad`](./engine_cradle_exploded.scad) | Standalone exploded-view assembly (`explode_dist = 120`) showing how the black tubular Mopar 340 engine cradle sandwiches the rear torsion-tube bearing caps with `M14` clamping bolts. |
| [`cnc_adapter_plate_340_to_vw.scad`](./cnc_adapter_plate_340_to_vw.scad) | Standalone Mopar 340 LA V8 to VW 4-speed `25.4 mm` adapter plate (`~416 × 342 mm`) with `-D export_2d=true` mode for 1:1 `.dxf` export on the LowRider v4 CNC. |

## Complete Chronological Revisions (`scad/revisions/`)

Every code iteration from [docs/gemini-chat-history.md](../docs/gemini-chat-history.md) is preserved both in `git log` and as standalone `.scad` snapshots:

| Rev | File | Summary |
| :--- | :--- | :--- |
| **01** | [`revisions/rev01_initial_chassis_v8_4speed.scad`](./revisions/rev01_initial_chassis_v8_4speed.scad) | Initial integration: shortened aluminum chassis + adapter plate + red VW 4-speed + orange Mopar 340 V8 |
| **02** | [`revisions/rev02_accurate_340_and_engine_cradle.scad`](./revisions/rev02_accurate_340_and_engine_cradle.scad) | Dimensionally accurate Mopar 340 LA V8 (`~730 × 610 mm`) + black tubular engine cradle + gold hardware |
| **03** | [`revisions/rev03_engine_cradle_exploded.scad`](./revisions/rev03_engine_cradle_exploded.scad) | Standalone exploded-view engine cradle & chassis torsion-tube clamp assembly |
| **04** | [`revisions/rev04_rear_irs_suspension_sideways_bug.scad`](./revisions/rev04_rear_irs_suspension_sideways_bug.scad) | Added orange VW IRS suspension & `280 mm` rotors/calipers *(historical note: sideways drivetrain bug)* |
| **05** | [`revisions/rev05_longitudinal_drivetrain_restored.scad`](./revisions/rev05_longitudinal_drivetrain_restored.scad) | Fixed drivetrain back to `rotate([90, 0, 90])` longitudinal orientation aligned with IRS hubs |
| **06** | [`revisions/rev06_detailed_vw_irs_transaxle.scad`](./revisions/rev06_detailed_vw_irs_transaxle.scad) | Replaced cone gearbox with detailed VW Type 1 IRS 4-speed casing (pumpkin, ribs, flanges, nose cone, starter) |
| **07** | [`revisions/rev07_initial_porsche_356_bathtub_body.scad`](./revisions/rev07_initial_porsche_356_bathtub_body.scad) | Added initial transparent Porsche 356 bathtub ghost body aligned to front/rear hubs |
| **08** | [`revisions/rev08_datum_scaled_356_body_rotation_bug.scad`](./revisions/rev08_datum_scaled_356_body_rotation_bug.scad) | Lofted 356 body mapped to factory datum (`0.873` scale for `1834 mm` wheelbase; *rotation regression*) |
| **09** | [`revisions/rev09_locked_longitudinal_split_hull_body.scad`](./revisions/rev09_locked_longitudinal_split_hull_body.scad) | Locked longitudinal `rotate([90, 0, 90])` drivetrain + split-hull 356 coupe body exposing ~`200 mm` V8 pulley overhang |
| **10** | [`revisions/rev10_porsche_356_speedster_body.scad`](./revisions/rev10_porsche_356_speedster_body.scad) | Remodeled transparent Porsche 356 Speedster body (open cockpit, low swept windshield, pontoon fenders & headlights) |
| **11** | [`revisions/rev11_speedster_seats_rearward_bug.scad`](./revisions/rev11_speedster_seats_rearward_bug.scad) | Added red Speedster bucket seats on floorpans *(historical note: facing `+X` rearward)* |
| **12** | [`revisions/rev12_speedster_seats_tracks_and_m8_bolts.scad`](./revisions/rev12_speedster_seats_tracks_and_m8_bolts.scad) | Flipped red Speedster seats forward (`-X`), added black dual seat tracks, floorpan holes, and gold M8 bolts |
