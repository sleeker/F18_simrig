#!/usr/bin/env bash
# ============================================================================
# export-cad.sh — Batch export OpenSCAD (.scad) files to STL and/or DXF
# Copy into a build project's scripts/ folder:
#   ./scripts/export-cad.sh
#
# Convention:
#   - cad/print_*.scad  -> exports/stl/<name>.stl
#   - cad/cnc_*.scad    -> exports/dxf/<name>.dxf (with -D export_2d=true)
#                          and exports/stl/<name>.stl (3D preview check)
# ============================================================================
set -euo pipefail

CAD_DIR="${1:-cad}"
OUT_STL="exports/stl"
OUT_DXF="exports/dxf"

if ! command -v openscad >/dev/null 2>&1; then
  echo "Error: 'openscad' CLI not found on PATH." >&2
  exit 1
fi

mkdir -p "$OUT_STL" "$OUT_DXF"

shopt -s nullglob
found=0

for scad in "$CAD_DIR"/print_*.scad; do
  found=1
  base="$(basename "${scad%.scad}")"
  echo "[3D Print -> STL] $scad -> $OUT_STL/$base.stl"
  openscad --hardwarnings -o "$OUT_STL/$base.stl" "$scad"
done

for scad in "$CAD_DIR"/cnc_*.scad; do
  base="$(basename "${scad%.scad}")"
  [[ "$base" == "cnc_helpers" ]] && continue
  found=1
  echo "[CNC 2D -> DXF]   $scad -> $OUT_DXF/$base.dxf"
  openscad --hardwarnings -D "export_2d=true" -o "$OUT_DXF/$base.dxf" "$scad"
done

if [[ "$found" -eq 0 ]]; then
  echo "No '$CAD_DIR/print_*.scad' or '$CAD_DIR/cnc_*.scad' files found yet."
fi
