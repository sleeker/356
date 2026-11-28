#!/usr/bin/env bash
# ============================================================================
# export-cad.sh — Batch export 356 OpenSCAD (.scad) files to STL and DXF
# Usage:
#   ./scripts/export-cad.sh
# ============================================================================
set -euo pipefail

CAD_DIR="${1:-scad}"
OUT_DIR="$CAD_DIR/exports"

if ! command -v openscad >/dev/null 2>&1; then
  echo "Error: 'openscad' CLI not found on PATH." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
shopt -s nullglob

for scad in "$CAD_DIR"/print_*.scad; do
  base="$(basename "${scad%.scad}")"
  echo "[3D Print -> STL] $scad -> $OUT_DIR/$base.stl"
  openscad --hardwarnings -o "$OUT_DIR/$base.stl" "$scad"
done

for scad in "$CAD_DIR"/cnc_*.scad; do
  base="$(basename "${scad%.scad}")"
  [[ "$base" == "cnc_helpers" ]] && continue
  echo "[CNC 2D -> DXF]   $scad -> $OUT_DIR/$base.dxf"
  openscad --hardwarnings -D "export_2d=true" -o "$OUT_DIR/$base.dxf" "$scad"
done
