// ============================================================================
// F18_simrig — Flat-Laid Sheet Nesting & 3D Print Layout (cad/flat_layout.scad)
// Shows all CNC sheet panels nested with >= 25 mm spacing on three full
// 1200 x 2400 mm LowRider v4 sheets + one 1200 x 1200 mm half-sheet,
// plus all Bambu Lab A1 3D-printed parts laid flat on Z = 0.
// Renders to renders/flat_layout.png via ./scripts/render-views.sh
// ============================================================================

include <parts.scad>

SHEET_W = LOWRIDER_V4_ENVELOPE[0]; // 1200 mm
SHEET_L = LOWRIDER_V4_ENVELOPE[1]; // 2400 mm
SHEET_GAP = 140;                   // Visual gap between sheets

// Helper to draw a subtle sheet outline on Z = -2
module sheet_outline(idx, len = SHEET_L) {
    translate([idx * (SHEET_W + SHEET_GAP), 0, -2])
        color([0.88, 0.85, 0.78])
            cube([SHEET_W, len, 1.5]);
}

// ============================================================================
// SHEET 1 (1200 x 2400 mm): Floor Base + Rear Bulkhead
// ============================================================================
sheet_outline(0);
translate([0, 0, 0]) {
    color(COL_FLOOR)
        translate([70, 30, 0])
            cnc_floor_base(as_2d = false);

    color(COL_SHELL_GREY)
        translate([70, 1560, 0])
            cnc_rear_bulkhead(as_2d = false);
}

// ============================================================================
// SHEET 2 (1200 x 2400 mm): Outer Walls (2x) + Inner Walls (2x) + Sills (2x)
// ============================================================================
sheet_outline(1);
translate([1 * (SHEET_W + SHEET_GAP), 0, 0]) {
    // 2x Outer Console Walls (1050 x 590 mm)
    color(COL_SHELL_GREY) {
        translate([75, 30, 0])
            cnc_console_outer_wall(as_2d = false);
        translate([75, 655, 0])
            cnc_console_outer_wall(as_2d = false);
    }

    // 2x Inner Console Walls (1050 x 430 mm)
    color(COL_INNER_WALL) {
        translate([75, 1280, 0])
            cnc_console_inner_wall(as_2d = false);
        translate([75, 1745, 0])
            cnc_console_inner_wall(as_2d = false);
    }

    // 2x Canopy Sill Rails (1050 x 70 mm) stacked horizontally at top
    color(COL_SHELL_GREY) {
        translate([75, 2205, 0])
            cnc_canopy_sill_rail(as_2d = false);
        translate([75, 2300, 0])
            cnc_canopy_sill_rail(as_2d = false);
    }
}

// ============================================================================
// SHEET 3 (1200 x 2400 mm): MIP Faceplate + Top Decks (2x) + 1 Cheek + Aux (2x) + 4 Ribs
// ============================================================================
sheet_outline(2);
translate([2 * (SHEET_W + SHEET_GAP), 0, 0]) {
    // MIP Faceplate (860 x 540 mm)
    color(COL_MIP)
        translate([470, 40, 0])
            cnc_mip_faceplate(as_2d = false);

    // 2x Forward Aux Sub-Panels (210 x 220 mm)
    color(COL_MIP) {
        translate([940, 40, 0])
            cnc_aux_subpanel(as_2d = false);
        translate([940, 295, 0])
            cnc_aux_subpanel(as_2d = false);
    }

    // 2x Console Top Deck Frames (250 x 1050 mm)
    color(COL_INNER_WALL) {
        translate([40, 625, 0])
            cnc_console_top_frame(as_2d = false);
        translate([330, 625, 0])
            cnc_console_top_frame(as_2d = false);
    }

    // 1x MIP Support Cheek (400 x 940 mm)
    color(COL_INNER_WALL)
        translate([660, 660, 0])
            cnc_mip_support_cheek(as_2d = false);

    // 4x Console Internal Ribs on Sheet 3
    color(COL_RIB_PRIMER)
    for (i = [0 : 3])
        translate([55 + i * 285, 1750, 0])
            cnc_console_rib(as_2d = false);
}

// ============================================================================
// SHEET 4 (Half-Sheet 1200 x 1200 mm): 2nd MIP Cheek + Stick Pedestal + 4 Ribs
// Plus Bambu Lab A1 3D-Printed Parts Zone above it (Y = 1350..2300)
// ============================================================================
sheet_outline(3, len = 1200);
translate([3 * (SHEET_W + SHEET_GAP), 0, 0]) {
    // 2nd MIP Support Cheek (400 x 940 mm)
    color(COL_INNER_WALL)
        translate([40, 40, 0])
            cnc_mip_support_cheek(as_2d = false);

    // 4x Remaining Console Ribs (2x2 grid, >= 30 mm spacing)
    color(COL_RIB_PRIMER) {
        translate([500, 40, 0])  cnc_console_rib(as_2d = false);
        translate([810, 40, 0])  cnc_console_rib(as_2d = false);
        translate([500, 495, 0]) cnc_console_rib(as_2d = false);
        translate([810, 495, 0]) cnc_console_rib(as_2d = false);
    }

    // Center Stick Pedestal (380 x 260 mm rotated)
    color(COL_INNER_WALL)
        translate([760, 1060, 0])
            rotate([0, 0, 90])
                cnc_stick_pedestal(as_2d = false);

    // Bambu Lab A1 3D Printed Parts Zone (laid flat on Z = 0 above half-sheet)
    // 3x DDI / AMPCD Bezels
    color(COL_PRINT_DARK)
    for (i = [0 : 2])
        translate([140 + i * 215, 1420, 0])
            print_ddi_bezel();

    // 1x UFC Housing
    color(COL_PRINT_DARK)
        translate([860, 1420, 0])
            print_ufc_housing();

    // 10x Modular DZUS Console Switch Panels (5 columns x 2 rows)
    color(COL_PRINT_DARK)
    for (c = [0 : 4])
        for (r = [0 : 1])
            translate([130 + c * 190, 1700 + r * 200, 0])
                print_console_switch_panel();

    // 4x Arduino Electronics Trays
    color(COL_PRINT_ACC)
    for (i = [0 : 3])
        translate([130 + i * 165, 2140, 0])
            print_arduino_tray();
}
