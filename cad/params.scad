// ============================================================================
// F18_simrig — Parametric Master Configuration (cad/params.scad)
// All dimensions in millimeters (mm) and angles in degrees (deg).
// Target machines:
//   - V1 Engineering LowRider v4 CNC (1200 x 2400 mm sheet)
//   - Bambu Lab A1 FDM 3D Printer (256 x 256 x 256 mm)
// ============================================================================

include <../workshop/scad-libs/workshop.scad>
include <../workshop/scad-libs/cnc_helpers.scad>

// --- Fabrication & Stock Parameters (Calibrate with calipers before CAM) ---
sheet_thickness = 12.0;          // Nominal 12 mm structural/birch plywood or MDF
joint_clearance = 0.20;          // Total tab-in-slot clearance for 12 mm ply/MDF
print_clearance = 0.20;          // Standard FDM clearance (Bambu Lab A1, 0.4 mm nozzle)
cnc_tool_dia    = ENDMILL_1_4_IN;// 6.35 mm (1/4") primary CNC router bit
small_tool_dia  = ENDMILL_1_8_IN;// 3.175 mm (1/8") detail bit (optional)
slot_w          = sheet_thickness + joint_clearance;

// --- Overall F/A-18C Cockpit Tub Dimensions ---
well_w          = 560.0;         // Interior pilot seat & center-stick well width
console_w       = 250.0;         // Left & right side console width (each)
cockpit_w       = well_w + 2 * console_w; // 1060 mm total width (fits 1200 mm sheet)

console_l       = 1050.0;        // Rear bulkhead to MIP cheek junction
footwell_l      = 400.0;         // Forward rudder-pedal bay under MIP
cockpit_l       = console_l + footwell_l; // 1450 mm total length

console_h       = 430.0;         // Console top deck height above floor
sill_h          = 590.0;         // Canopy sill / gunwale beam top height above floor
sill_w          = 70.0;          // Canopy sill beam width
mip_top_h       = 940.0;         // Top of Main Instrument Panel above floor
mip_tilt_deg    = 12.0;          // Ergonomic rearward tilt of MIP faceplate

// --- Tab & Slot Joinery ---
tab_len         = 60.0;          // Structural tab length along edges
console_rib_cnt = 4;             // Transverse internal ribs per console
console_rib_ys  = [220, 460, 700, 920]; // Y positions along console length

// --- Side Console DZUS Switch Panel Bay ---
dzus_bay_w      = 150.0;         // Standard F/A-18C ~5.75" DZUS switch panel width
dzus_bay_l      = 860.0;         // Opening length for modular switch panels
dzus_bay_inset  = 35.0;          // Distance from inner console wall to bay opening

// --- Main Instrument Panel (MIP) Dimensions ---
mip_w           = 860.0;         // Overall MIP faceplate width
mip_h           = 540.0;         // Overall MIP faceplate height
mip_base_z      = 400.0;         // Bottom edge Z of MIP above floor
ddi_cutout      = 146.0;         // Square display/bezel cutout for Left/Right DDI & AMPCD
ufc_cutout_w    = 160.0;         // Up Front Controller cutout width
ufc_cutout_h    = 150.0;         // Up Front Controller cutout height
ifei_cutout_w   = 130.0;         // Left sub-panel IFEI cutout width
ifei_cutout_h   = 105.0;         // Left sub-panel IFEI cutout height

// --- Forward Auxiliary Sub-Panels (Landing Gear / Hook / Caution) ---
aux_panel_w     = 210.0;
aux_panel_h     = 220.0;
aux_tilt_deg    = 28.0;

// --- Center Flight Stick Reinforced Pedestal ---
stick_plate_w   = 260.0;
stick_plate_l   = 380.0;
stick_center_y  = 740.0;         // Distance from rear bulkhead to center stick pivot

// --- 3D Printed Instrument & Electronics Modules (Bambu Lab A1) ---
ddi_bezel_outer = 172.0;         // Fits 256x256 mm bed cleanly
ddi_bezel_inner = 122.0;         // Clear viewing area for 5"-6" LCD
ddi_bezel_h     = 18.0;

ufc_outer_w     = 184.0;
ufc_outer_h     = 174.0;
ufc_depth       = 35.0;

sw_panel_w      = 150.0;         // Drops onto DZUS console bay rails
sw_panel_l      = 160.0;         // Modular tile length (5 tiles per side)
sw_panel_t      = 6.0;

arduino_tray_w  = 115.0;         // Fits Arduino Mega 2560 (101.6 x 53.3 mm) or Nano shield
arduino_tray_d  = 65.0;
arduino_tray_h  = 14.0;

// --- Visualization Colors ---
COL_SHELL_GREY  = [0.76, 0.78, 0.81]; // Military cockpit gull-grey outer shell
COL_INNER_WALL  = [0.68, 0.71, 0.75]; // Slightly darker grey inner walls
COL_RIB_PRIMER  = [0.64, 0.72, 0.44]; // Zinc-chromate green primer internal ribs (like photo)
COL_FLOOR       = [0.58, 0.60, 0.63]; // Dark grey floor pan
COL_MIP         = [0.36, 0.39, 0.43]; // Dark tactical grey MIP faceplate
COL_PRINT_DARK  = [0.16, 0.17, 0.19]; // Matte black PLA/PETG bezels & switch panels
COL_PRINT_ACC   = [0.22, 0.48, 0.68]; // Blue PETG Arduino trays
COL_REF_METAL   = [0.28, 0.30, 0.33]; // Reference-only hardware (stick/rails in assembled view)
COL_ACCENT_RED  = [0.78, 0.16, 0.16]; // Master Arm / Jettison accents

// --- Global Export Toggle (overridden by -D export_2d=true in export-cad.sh) ---
export_2d = false;
