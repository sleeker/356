# Workshop Hardware & 356 Chassis CAD Constraints

This project (`356`) models and fabricates a shortened aluminum Porsche 356 Speedster / VW IRS chassis powered by a longitudinally mounted Mopar 340 LA V8 and VW Type 1 4-speed transaxle, using the shop tools documented in `workshop/`.

Keep `workshop/` read-only unless explicitly asked to update workshop hardware specs; write all project OpenSCAD files in `scad/`, exports in `scad/exports/`, and documentation/BOMs in this repository.

## Mandatory Engineering & Workshop Rules

1. **LOCKED Longitudinal Drivetrain Orientation (`DO NOT CHANGE`)**:
   - Front axle is at **`-X`** (`X = -225 mm`), rear axle is at **`+X`** (`X = +1609 mm`, `1834 mm` shortened wheelbase).
   - Seats face **`-X`** (forward).
   - The VW 4-speed transaxle, adapter plate, and Mopar 340 V8 **MUST remain longitudinally oriented with `rotate([90, 0, 90])`** (engine pointing straight rearward along `+X` behind the rear axle). **Never alter this rotation matrix unless explicitly instructed by the user.**
2. **Read Workshop Specs Before Designing Templates, Jigs, or Plates**:
   - **LowRider v4 CNC (`1200 × 2400 mm`)**: Read `workshop/machines/lowrider-v4-cnc.md`. Note that full-width rear floorpans at `pan_width_rear = 1220 mm` exceed the `1200 mm` X-envelope by `20 mm` if cut as a single piece—either split floorpans into left/right halves straddling the `180 mm` central spine (`~520 × 1229 mm` each, which easily nest onto one `1200 × 2400 mm` `5 mm` aluminum sheet) or trim overall pan width to `<= 1170–1200 mm`.
   - **Bambu Lab A1 (`256 × 256 × 256 mm`)**: Read `workshop/machines/bambu-lab-a1.md`. Use for 1:1 segmented mockup prints (adapter plate fit-check halves, engine mount bosses, drill/weld tube coping jigs, brackets, and gauges) in PLA/PETG/TPU.
3. **Reuse Shared Libraries**:
   - Import `workshop/scad-libs/workshop.scad`, `workshop/scad-libs/fasteners.scad`, and `workshop/scad-libs/cnc_helpers.scad` (dogbone reliefs for CNC tab-and-slot aluminum chassis fixtures).
