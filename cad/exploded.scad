// ============================================================================
// F18_simrig — Exploded Assembly View (cad/exploded.scad)
// Separates CNC panels and 3D-printed modules cleanly along X, Y, Z axes.
// Renders to renders/exploded.png via ./scripts/render-views.sh
// ============================================================================

include <parts.scad>

EX_X = 220; // Lateral console explosion offset
EX_Y = 220; // Fore/aft bulkhead & MIP explosion offset
EX_Z = 180; // Vertical deck & sill explosion offset

module f18_cockpit_exploded() {
    // 1. Main Floor Base Pan (Anchor at Z = 0)
    color(COL_FLOOR)
        cnc_floor_base(as_2d = false);

    // 2. Center Stick Reinforced Pedestal Plate (Lifted +Z)
    color(COL_INNER_WALL)
        translate([cockpit_w / 2, stick_center_y, sheet_thickness + 120])
            cnc_stick_pedestal(as_2d = false);

    // 3. Rear Structural Bulkhead (Pushed -Y)
    color(COL_SHELL_GREY)
        translate([0, 20 + sheet_thickness / 2 - EX_Y, sheet_thickness + 40])
            rotate([90, 0, 0])
                cnc_rear_bulkhead(as_2d = false);

    // 4. Left & Right Inner Console Walls (Exploded +/-X slightly)
    color(COL_INNER_WALL) {
        translate([console_w - sheet_thickness - 90, 0, sheet_thickness + 50])
            rotate([90, 0, 90])
                cnc_console_inner_wall(as_2d = false);
        translate([cockpit_w - console_w + 90, 0, sheet_thickness + 50])
            rotate([90, 0, 90])
                cnc_console_inner_wall(as_2d = false);
    }

    // 5. Left & Right Outer Hull Walls (Exploded further +/-X)
    color(COL_SHELL_GREY) {
        translate([12 - EX_X * 1.35, 0, sheet_thickness + 70])
            rotate([90, 0, 90])
                cnc_console_outer_wall(as_2d = false);
        translate([cockpit_w - 12 - sheet_thickness + EX_X * 1.35, 0, sheet_thickness + 70])
            rotate([90, 0, 90])
                cnc_console_outer_wall(as_2d = false);
    }

    // 6. Internal Console Transverse Ribs (Between inner & outer walls)
    color(COL_RIB_PRIMER)
    for (y = console_rib_ys) {
        translate([12 + sheet_thickness - EX_X * 0.65, y + sheet_thickness / 2, sheet_thickness + 60])
            rotate([90, 0, 0])
                cnc_console_rib(as_2d = false);
        translate([cockpit_w - console_w + sheet_thickness + EX_X * 0.65, y + sheet_thickness / 2, sheet_thickness + 60])
            rotate([90, 0, 0])
                cnc_console_rib(as_2d = false);
    }

    // 7. Left & Right Console Top Deck Frames (Lifted +Z)
    color(COL_INNER_WALL) {
        translate([-EX_X * 0.65, 0, sheet_thickness + console_h + EX_Z])
            cnc_console_top_frame(as_2d = false);
        translate([cockpit_w + EX_X * 0.65, 0, sheet_thickness + console_h + EX_Z])
            mirror([1, 0, 0])
                cnc_console_top_frame(as_2d = false);
    }

    // 8. Left & Right Canopy Sill Beams (Lifted further +Z & +/-X)
    color(COL_SHELL_GREY) {
        translate([sill_w - EX_X * 1.35, 0, sheet_thickness + sill_h + EX_Z * 1.5])
            rotate([0, 0, 90])
                cnc_canopy_sill_rail(as_2d = false);
        translate([cockpit_w + EX_X * 1.35, 0, sheet_thickness + sill_h + EX_Z * 1.5])
            rotate([0, 0, 90])
                cnc_canopy_sill_rail(as_2d = false);
    }

    // 9. Forward MIP Support Cheeks (Pushed +Y and +/-X)
    color(COL_INNER_WALL) {
        translate([console_w - sheet_thickness - 120, console_l + EX_Y * 0.6, sheet_thickness + 50])
            rotate([90, 0, 90])
                cnc_mip_support_cheek(as_2d = false);
        translate([cockpit_w - console_w + 120, console_l + EX_Y * 0.6, sheet_thickness + 50])
            rotate([90, 0, 90])
                cnc_mip_support_cheek(as_2d = false);
    }

    // 10. Main Instrument Panel (Pushed +Y) & 3D Printed Bezels (Separated forward toward pilot)
    translate([cockpit_w / 2, console_l + 95 + EX_Y * 1.15, mip_base_z + 80])
        rotate([90 - mip_tilt_deg, 0, 0]) {
            color(COL_MIP)
                cnc_mip_faceplate(as_2d = false);

            // Bezels & UFC pulled off MIP face along local +Z
            color(COL_PRINT_DARK) {
                translate([-215, 355, sheet_thickness + 140]) print_ddi_bezel();
                translate([ 215, 355, sheet_thickness + 140]) print_ddi_bezel();
                translate([   0, 155, sheet_thickness + 140]) print_ddi_bezel();
                translate([   0, 415, sheet_thickness + 160]) print_ufc_housing();
            }
        }

    // 11. Forward Auxiliary Sub-Panels (Separated +Y and +/-X)
    color(COL_MIP) {
        translate([35 - EX_X * 0.7, console_l + 100, console_h + sheet_thickness + EX_Z])
            rotate([90 - aux_tilt_deg, 0, -10])
                cnc_aux_subpanel(as_2d = false);
        translate([cockpit_w - 35 - aux_panel_w + EX_X * 0.7, console_l + 100, console_h + sheet_thickness + EX_Z])
            rotate([90 - aux_tilt_deg, 0, 10])
                cnc_aux_subpanel(as_2d = false);
    }

    // 12. 3D Printed Modular Switch Panels (Lifted above top decks)
    color(COL_PRINT_DARK)
    for (i = [0 : 4]) {
        py = 155 + i * 170;
        translate([dzus_bay_inset + (dzus_bay_w - 16) / 2 - EX_X * 0.65, py, sheet_thickness + console_h + EX_Z + 140])
            print_console_switch_panel();
        translate([cockpit_w - (dzus_bay_inset + (dzus_bay_w - 16) / 2) + EX_X * 0.65, py, sheet_thickness + console_h + EX_Z + 140])
            print_console_switch_panel();
    }

    // 13. 3D Printed Arduino Electronics Trays
    color(COL_PRINT_ACC)
    for (ay = [340, 580]) {
        translate([console_w - sheet_thickness - 160, ay, 345])
            rotate([0, -90, 0])
                print_arduino_tray();
        translate([cockpit_w - console_w + sheet_thickness + 160, ay, 345])
            rotate([0, 90, 0])
                print_arduino_tray();
    }
}

rotate([0, 0, 20])
    translate([-cockpit_w / 2, -cockpit_l / 2, 0])
        f18_cockpit_exploded();
