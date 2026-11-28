# 356 — Custom Aluminum Porsche 356 Speedster / Mopar 340 V8 Build

Parametric OpenSCAD CAD models, full revision history, and fabrication tooling setup for a shortened (`1834 mm` wheelbase) aluminum-chassis **Porsche 356 Speedster** powered by a longitudinally rear-mounted **Mopar 340 LA V8** and **VW Type 1 IRS 4-speed transaxle**.

Connected to the shared [`workshop/`](./workshop/) hardware submodule (**V1 Engineering LowRider v4 CNC `1200 × 2400 mm`** + **Bambu Lab A1 `256 × 256 × 256 mm`**).

> **Cloning Note**: Clone with `git clone --recurse-submodules https://github.com/sleeker/356.git` (or run `git submodule update --init --recursive`).

---

## Repository Structure

```text
356/
├── AGENTS.md                       # Engineering & coordinate invariants + workshop fabrication context
├── .agents/                        # Antigravity rules (workshop-constraints.md) & skills (workshop-cad)
├── workshop/                       # Git submodule: LowRider v4 CNC (1200x2400) & Bambu Lab A1 specs + scad-libs/
├── scripts/
│   └── export-cad.sh               # Batch CLI exporter for DXF (CNC) and STL (3D print) parts
├── docs/
│   ├── gemini-chat-history.md      # Full verbatim 12-turn Gemini design chat transcript
│   └── assets/                     # Reference imagery from the chat (Porsche 356 Speedster)
└── scad/
    ├── chassis_356.scad                    # Latest full-car master assembly (Rev 12 + workshop libs)
    ├── engine_cradle_exploded.scad         # Exploded-view Mopar 340 tubular cradle & torsion-tube mounts
    ├── cnc_adapter_plate_340_to_vw.scad    # Standalone 25.4mm Mopar-340-to-VW-4-speed adapter plate (2D DXF / 3D STL)
    ├── revisions/                          # All 12 chronological OpenSCAD revisions (rev01 .. rev12)
    └── exports/                            # Generated DXF / STL fabrication files
```

---

## Quick Commands

```bash
# Batch export CNC 2D DXF profiles (e.g. adapter plate -> scad/exports/cnc_adapter_plate_340_to_vw.dxf)
./scripts/export-cad.sh

# Inspect full chronological revision commits
git log --oneline scad/chassis_356.scad
```
