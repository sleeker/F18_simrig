// ============================================================================
// F18_simrig — Full Assembled Cockpit Model (cad/assembled.scad)
// Renders to renders/assembled.png via ./scripts/render-views.sh
// ============================================================================

include <parts.scad>

module f18_cockpit_assembled(show_reference_hardware = true) {
    // 1. Main Floor Base Pan
    color(COL_FLOOR)
        cnc_floor_base(as_2d = false);

    // 2. Center Stick Reinforced Pedestal Plate
    color(COL_INNER_WALL)
        translate([cockpit_w / 2, stick_center_y, sheet_thickness])
            cnc_stick_pedestal(as_2d = false);

    // 3. Rear Structural Bulkhead
    color(COL_SHELL_GREY)
        translate([0, 20 + sheet_thickness / 2, sheet_thickness])
            rotate([90, 0, 0])
                cnc_rear_bulkhead(as_2d = false);

    // 4. Left & Right Inner Console Walls
    color(COL_INNER_WALL) {
        translate([console_w - sheet_thickness, 0, sheet_thickness])
            rotate([90, 0, 90])
                cnc_console_inner_wall(as_2d = false);
        translate([cockpit_w - console_w, 0, sheet_thickness])
            rotate([90, 0, 90])
                cnc_console_inner_wall(as_2d = false);
    }

    // 5. Left & Right Outer Hull Walls (with Canopy Sill Framing Cutouts)
    color(COL_SHELL_GREY) {
        translate([12, 0, sheet_thickness])
            rotate([90, 0, 90])
                cnc_console_outer_wall(as_2d = false);
        translate([cockpit_w - 12 - sheet_thickness, 0, sheet_thickness])
            rotate([90, 0, 90])
                cnc_console_outer_wall(as_2d = false);
    }

    // 6. Internal Console Transverse Ribs (Zinc-Chromate Primer Green)
    color(COL_RIB_PRIMER)
    for (y = console_rib_ys) {
        // Left console ribs
        translate([12 + sheet_thickness, y + sheet_thickness / 2, sheet_thickness])
            rotate([90, 0, 0])
                cnc_console_rib(as_2d = false);
        // Right console ribs
        translate([cockpit_w - console_w + sheet_thickness, y + sheet_thickness / 2, sheet_thickness])
            rotate([90, 0, 0])
                cnc_console_rib(as_2d = false);
    }

    // 7. Left & Right Console Top Deck Frames (DZUS Switch Bays)
    color(COL_INNER_WALL) {
        translate([0, 0, sheet_thickness + console_h])
            cnc_console_top_frame(as_2d = false);
        translate([cockpit_w, 0, sheet_thickness + console_h])
            mirror([1, 0, 0])
                cnc_console_top_frame(as_2d = false);
    }

    // 8. Left & Right Canopy Sill / Gunwale Top Beams
    color(COL_SHELL_GREY) {
        translate([sill_w, 0, sheet_thickness + sill_h])
            rotate([0, 0, 90])
                cnc_canopy_sill_rail(as_2d = false);
        translate([cockpit_w, 0, sheet_thickness + sill_h])
            rotate([0, 0, 90])
                cnc_canopy_sill_rail(as_2d = false);
    }

    // 9. Forward MIP Support Cheeks (Left & Right Footwell Walls)
    color(COL_INNER_WALL) {
        translate([console_w - sheet_thickness, console_l, sheet_thickness])
            rotate([90, 0, 90])
                cnc_mip_support_cheek(as_2d = false);
        translate([cockpit_w - console_w, console_l, sheet_thickness])
            rotate([90, 0, 90])
                cnc_mip_support_cheek(as_2d = false);
    }

    // 10. Main Instrument Panel (MIP) + 3D Printed DDI/AMPCD Bezels + UFC
    translate([cockpit_w / 2, console_l + 95, mip_base_z])
        rotate([90 - mip_tilt_deg, 0, 0]) {
            color(COL_MIP)
                cnc_mip_faceplate(as_2d = false);

            // 3D Printed Left DDI, Right DDI, and Center AMPCD Bezels
            color(COL_PRINT_DARK) {
                translate([-215, 355, sheet_thickness]) print_ddi_bezel();
                translate([ 215, 355, sheet_thickness]) print_ddi_bezel();
                translate([   0, 155, sheet_thickness]) print_ddi_bezel();
            }

            // 3D Printed Up Front Controller (UFC) Housing
            color(COL_PRINT_DARK)
                translate([0, 415, sheet_thickness])
                    print_ufc_housing();
        }

    // 11. Forward Auxiliary Sub-Panels (Left: Landing Gear / Right: Hook & Caution)
    color(COL_MIP) {
        translate([35, console_l - 10, console_h + sheet_thickness + 10])
            rotate([90 - aux_tilt_deg, 0, -10])
                cnc_aux_subpanel(as_2d = false);
        translate([cockpit_w - 35 - aux_panel_w, console_l - 10, console_h + sheet_thickness + 10])
            rotate([90 - aux_tilt_deg, 0, 10])
                cnc_aux_subpanel(as_2d = false);
    }

    // 12. 3D Printed Modular DZUS Console Switch Panels (5 Left + 5 Right)
    color(COL_PRINT_DARK)
    for (i = [0 : 4]) {
        py = 155 + i * 170;
        // Left console panels
        translate([dzus_bay_inset + (dzus_bay_w - 16) / 2, py, sheet_thickness + console_h + sheet_thickness])
            print_console_switch_panel();
        // Right console panels
        translate([cockpit_w - (dzus_bay_inset + (dzus_bay_w - 16) / 2), py, sheet_thickness + console_h + sheet_thickness])
            print_console_switch_panel();
    }

    // 13. 3D Printed Arduino Electronics Trays (2 Left + 2 Right inside console bays)
    color(COL_PRINT_ACC)
    for (ay = [340, 580]) {
        translate([console_w - sheet_thickness - 2, ay, 295])
            rotate([0, -90, 0])
                print_arduino_tray();
        translate([cockpit_w - console_w + sheet_thickness + 2, ay, 295])
            rotate([0, 90, 0])
                print_arduino_tray();
    }

    // 14. Reference-Only Center Stick & Seat Rails (visual scale context)
    if (show_reference_hardware)
        ref_center_stick_and_rails();
}

// Rotate so the default OpenSCAD camera (--camera=0,0,0,55,0,35,0) looks from pilot rear-3/4 into the MIP
rotate([0, 0, 20])
    translate([-cockpit_w / 2, -cockpit_l / 2, 0])
        f18_cockpit_assembled(show_reference_hardware = true);
