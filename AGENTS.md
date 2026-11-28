# AGENTS.md — Custom Porsche 356 Speedster / Mopar 340 V8 Chassis (`356`)

You are collaborating on **`356`**: a custom shortened (`-300 mm` pan / `1834 mm` wheelbase) **aluminum chassis** topped with a scaled (`0.873x`) **Porsche 356 Speedster** body, powered by a longitudinally rear-mounted **Mopar 340 LA small-block V8** mated to a **VW Type 1 IRS 4-speed transaxle** via a `25.4 mm` billet adapter plate and supported by a heavy-duty tubular engine cradle clamped to the rear torsion tube.

## Critical Coordinate & Packaging Invariants

1. **Chassis Coordinate System (`mm`)**:
   - **`-X` is Front**, **`+X` is Rear**, **`Y = 0` is Centerline**, **`Z = 0` is Floorpan Datum**.
   - Front axle spindle centerline: `X = -225 mm`.
   - Rear IRS hub centerline: `X = +1609 mm` (effective wheelbase = `1834 mm` vs stock 356 `2100 mm`, body uniform scale = `0.873`).
   - Seats face **`-X`** (forward) on dual black seat tracks with 4× M8 through-bolted floorpan mounts per seat.
2. **Drivetrain Orientation (`DO NOT ALTER`)**:
   - Keep the VW 4-speed transaxle, adapter plate, and Mopar 340 V8 locked at **`rotate([90, 0, 90])`** (longitudinal, engine behind rear axle). Never rotate the drivetrain sideways or modify this rotation matrix unless explicitly requested.
   - Packaging note: the Mopar 340 water pump and crank pulley protrude ~`200 mm` past the scaled 356 Speedster rear bumper/decklid profile (requires custom extended tail cowl or exposed pulley cutout).

## Workshop Fabrication Context (`workshop/` Submodule)

Always consult [`workshop/`](./workshop/) before sizing aluminum sheet parts, welding/drilling jigs, or 3D-printed mockups:
- **V1 Engineering LowRider v4 CNC (`1200 × 2400 mm`)**: [`workshop/machines/lowrider-v4-cnc.md`](./workshop/machines/lowrider-v4-cnc.md) — Cuts full-sheet MDF/plywood body buck stations, chassis fixture tables, and `5 mm` / `10 mm` aluminum floorpan halves, bulkheads, gussets, and adapter templates. *(Note: `pan_width_rear = 1220 mm` exceeds `1200 mm` if cut in one piece; split left/right floorpan halves straddling the `180 mm` central spine are `~520 × 1229 mm` each and nest cleanly on one `1200 × 2400 mm` sheet.)*
- **Bambu Lab A1 (`256 × 256 × 256 mm`)**: [`workshop/machines/bambu-lab-a1.md`](./workshop/machines/bambu-lab-a1.md) — Prints PETG/PLA fit-check mockups (bolt-pattern test plates, tube-notching/drilling guides, bushing/mount prototypes).
- **Shared OpenSCAD Helpers**: [`workshop/scad-libs/`](./workshop/scad-libs/) (`workshop.scad`, `fasteners.scad`, `cnc_helpers.scad`).
