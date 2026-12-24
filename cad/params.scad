// ============================================================================
// F18_simrig — Shared Parametric Dimensions (all units in mm / degrees)
// ============================================================================
include <../workshop/scad-libs/workshop.scad>

sheet_thickness = 18.0;   // Measure actual stock with calipers before cutting
joint_clearance = 0.2;    // CNC slot/tab clearance
print_clearance = 0.25;   // Bambu Lab A1 FDM slip-fit clearance
export_2d       = false;  // Set true via -D export_2d=true for DXF export
