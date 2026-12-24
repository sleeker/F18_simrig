// ============================================================================
// F18_simrig — Parametric CNC & 3D-Printed Part Modules (cad/parts.scad)
// Every CNC panel asserts LowRider v4 bounds and uses dogbone corner reliefs.
// Every 3D-printed part asserts Bambu Lab A1 bounds (256 x 256 x 256 mm).
// ============================================================================

include <params.scad>
use <../workshop/scad-libs/fasteners.scad>

// ============================================================================
// 1. CNC SHEET PANELS (12 mm Plywood/MDF — LowRider v4 CNC)
// ============================================================================

// --- 1A. Main Floor Base Pan (1060 x 1450 mm) ---
module cnc_floor_base_2d() {
    assert_fits_lowrider_v4([cockpit_w, cockpit_l, sheet_thickness], "cnc_floor_base", true);

    difference() {
        // Outer floor footprint: wider in rear console section, slightly tapered at front footwell
        polygon([
            [0, 0],
            [cockpit_w, 0],
            [cockpit_w, console_l],
            [cockpit_w - 80, cockpit_l],
            [80, cockpit_l],
            [0, console_l]
        ]);

        // Rear bulkhead mortise slots (3x along Y = 20)
        for (x = [140, cockpit_w / 2, cockpit_w - 140])
            translate([x, 20])
                dogbone_rect_2d([tab_len, slot_w], tool_dia = cnc_tool_dia, center = true);

        // Outer console wall mortise slots (left & right)
        for (x = [sheet_thickness / 2 + 12, cockpit_w - sheet_thickness / 2 - 12])
            for (y = [160, 440, 720, 960])
                translate([x, y])
                    dogbone_rect_2d([slot_w, tab_len], tool_dia = cnc_tool_dia, center = true);

        // Inner console wall mortise slots (left & right)
        for (x = [console_w - sheet_thickness / 2, cockpit_w - console_w + sheet_thickness / 2])
            for (y = [160, 440, 720, 960])
                translate([x, y])
                    dogbone_rect_2d([slot_w, tab_len], tool_dia = cnc_tool_dia, center = true);

        // Console internal rib bottom slots
        for (y = console_rib_ys) {
            translate([console_w / 2, y])
                dogbone_rect_2d([tab_len, slot_w], tool_dia = cnc_tool_dia, center = true);
            translate([cockpit_w - console_w / 2, y])
                dogbone_rect_2d([tab_len, slot_w], tool_dia = cnc_tool_dia, center = true);
        }

        // Forward MIP cheek mortise slots (left & right)
        for (x = [console_w - sheet_thickness / 2, cockpit_w - console_w + sheet_thickness / 2])
            for (y = [console_l + 90, console_l + 280])
                translate([x, y])
                    dogbone_rect_2d([slot_w, tab_len], tool_dia = cnc_tool_dia, center = true);

        // Seat rail mounting holes (M8 clearance = 8.6 mm, 2 longitudinal rails)
        for (rx = [cockpit_w / 2 - 210, cockpit_w / 2 + 210])
            for (ry = [180, 340, 500, 660])
                translate([rx, ry]) circle(d = metric_hole_dia(8), $fn = 24);

        // Center stick pedestal bolt pattern (M6 clearance = 6.6 mm)
        for (sx = [-105, 105])
            for (sy = [-160, 0, 160])
                translate([cockpit_w / 2 + sx, stick_center_y + sy])
                    circle(d = metric_hole_dia(6), $fn = 24);

        // Rudder pedal mounting slots in forward footwell
        for (px = [-140, 140])
            for (py = [console_l + 110, console_l + 270])
                translate([cockpit_w / 2 + px, py])
                    hull() {
                        translate([0, -25]) circle(d = metric_hole_dia(6), $fn = 20);
                        translate([0,  25]) circle(d = metric_hole_dia(6), $fn = 20);
                    }
    }
}

module cnc_floor_base(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_floor_base_2d();
}

// --- 1B. Rear Structural Bulkhead (1060 x 590 mm) ---
module cnc_rear_bulkhead_2d() {
    assert_fits_lowrider_v4([cockpit_w, sill_h, sheet_thickness], "cnc_rear_bulkhead", true);

    difference() {
        union() {
            // Main bulkhead body
            square([cockpit_w, sill_h]);
            // Bottom alignment tabs into floor
            for (x = [140, cockpit_w / 2, cockpit_w - 140])
                translate([x - tab_len / 2, -sheet_thickness])
                    square([tab_len, sheet_thickness]);
        }

        // Two oval harness / handhold cutouts (as seen in reference Photo 2)
        for (hx = [cockpit_w / 2 - 190, cockpit_w / 2 + 190])
            translate([hx, 495])
                hull() {
                    translate([-65, 0]) circle(r = 26, $fn = 32);
                    translate([ 65, 0]) circle(r = 26, $fn = 32);
                }

        // Cable pass-through openings into Left & Right console Arduino bays
        for (cx = [console_w / 2, cockpit_w - console_w / 2])
            translate([cx, 190])
                offset(r = 12, $fn = 24) offset(r = -12)
                    square([130, 160], center = true);

        // Inner & outer console wall rear alignment slots
        for (x = [sheet_thickness / 2 + 12, console_w - sheet_thickness / 2,
                  cockpit_w - console_w + sheet_thickness / 2, cockpit_w - sheet_thickness / 2 - 12])
            for (z = [120, 310])
                translate([x, z])
                    dogbone_rect_2d([slot_w, tab_len], tool_dia = cnc_tool_dia, center = true);
    }
}

module cnc_rear_bulkhead(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_rear_bulkhead_2d();
}

// --- 1C. Console Inner Wall (Qty 2 — Left & Right, 1050 x 430 mm) ---
module cnc_console_inner_wall_2d() {
    assert_fits_lowrider_v4([console_l, console_h, sheet_thickness], "cnc_console_inner_wall", true);

    difference() {
        union() {
            square([console_l, console_h]);
            // Bottom tabs into floor
            for (y = [160, 440, 720, 960])
                translate([y - tab_len / 2, -sheet_thickness])
                    square([tab_len, sheet_thickness]);
            // Rear tabs into rear bulkhead
            for (z = [120, 310])
                translate([-sheet_thickness, z - tab_len / 2])
                    square([sheet_thickness, tab_len]);
        }

        // Internal rib alignment mortise slots
        for (y = console_rib_ys)
            translate([y, console_h / 2])
                dogbone_rect_2d([slot_w, 120], tool_dia = cnc_tool_dia, center = true);

        // Service / wiring access cutouts (matches Photo 1 & 3)
        for (y = [110, 340, 580, 810])
            translate([y, 130])
                offset(r = 10, $fn = 20) offset(r = -10)
                    square([110, 110], center = true);

        // Arduino tray mounting holes (M4 clearance) inside bays
        for (y = [310, 370, 550, 610])
            for (z = [270, 320])
                translate([y, z]) circle(d = metric_hole_dia(4), $fn = 20);
    }
}

module cnc_console_inner_wall(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_console_inner_wall_2d();
}

// --- 1D. Console Outer Hull Wall (Qty 2 — Left & Right, 1050 x 590 mm) ---
module cnc_console_outer_wall_2d() {
    assert_fits_lowrider_v4([console_l, sill_h, sheet_thickness], "cnc_console_outer_wall", true);

    difference() {
        union() {
            square([console_l, sill_h]);
            // Bottom tabs into floor
            for (y = [160, 440, 720, 960])
                translate([y - tab_len / 2, -sheet_thickness])
                    square([tab_len, sheet_thickness]);
            // Rear tabs into rear bulkhead
            for (z = [120, 310])
                translate([-sheet_thickness, z - tab_len / 2])
                    square([sheet_thickness, tab_len]);
        }

        // Open canopy-sill side window cutouts above console deck (matches Photo 1!)
        for (y = [115, 340, 580, 810])
            translate([y, console_h + 68])
                offset(r = 14, $fn = 24) offset(r = -14)
                    square([165, 118], center = true);

        // Internal rib alignment mortise slots
        for (y = console_rib_ys)
            translate([y, console_h / 2])
                dogbone_rect_2d([slot_w, 120], tool_dia = cnc_tool_dia, center = true);
    }
}

module cnc_console_outer_wall(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_console_outer_wall_2d();
}

// --- 1E. Console Internal Transverse Rib (Qty 8 — 4 Left, 4 Right) ---
module cnc_console_rib_2d() {
    rib_w = console_w - 2 * sheet_thickness - 12; // 214 mm between outer & inner walls
    rib_h = console_h - sheet_thickness;          // 418 mm below top deck
    assert_fits_lowrider_v4([rib_w + 2 * sheet_thickness, rib_h + sheet_thickness, sheet_thickness], "cnc_console_rib", true);

    difference() {
        union() {
            square([rib_w, rib_h]);
            // Bottom tab into floor
            translate([rib_w / 2 - tab_len / 2, -sheet_thickness])
                square([tab_len, sheet_thickness]);
            // Left & right tabs into inner/outer walls
            translate([-sheet_thickness, rib_h / 2 - 60])
                square([sheet_thickness, 120]);
            translate([rib_w, rib_h / 2 - 60])
                square([sheet_thickness, 120]);
        }

        // Large central wiring/Arduino harness pass-through cutout
        translate([rib_w / 2, rib_h / 2 - 15])
            offset(r = 16, $fn = 24) offset(r = -16)
                square([rib_w - 70, rib_h - 140], center = true);
    }
}

module cnc_console_rib(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_console_rib_2d();
}

// --- 1F. Console Top Deck Frame with DZUS Switch Panel Bay (Qty 2 — Left & Right) ---
module cnc_console_top_frame_2d() {
    assert_fits_lowrider_v4([console_w, console_l, sheet_thickness], "cnc_console_top_frame", true);

    difference() {
        square([console_w, console_l]);

        // Continuous DZUS switch panel bay cutout (150 x 860 mm)
        bay_x = dzus_bay_inset;
        bay_y = 70;
        translate([bay_x, bay_y])
            offset(r = 4, $fn = 20) offset(r = -4)
                square([dzus_bay_w - 16, dzus_bay_l]);

        // M4 DZUS rail mounting holes along both long edges of the switch bay
        for (hy = [bay_y + 20 : 40 : bay_y + dzus_bay_l - 20]) {
            translate([bay_x - 8, hy]) circle(d = metric_hole_dia(4), $fn = 20);
            translate([bay_x + dzus_bay_w - 8, hy]) circle(d = metric_hole_dia(4), $fn = 20);
        }
    }
}

module cnc_console_top_frame(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_console_top_frame_2d();
}

// --- 1G. Canopy Sill / Gunwale Top Beam (Qty 2 — Left & Right, 1050 x 70 mm) ---
module cnc_canopy_sill_rail_2d() {
    assert_fits_lowrider_v4([console_l, sill_w, sheet_thickness], "cnc_canopy_sill_rail", true);

    difference() {
        square([console_l, sill_w]);
        // Counterbore/bolt holes for securing to outer wall posts
        for (y = [40, 225, 460, 700, 920, 1010])
            translate([y, sill_w / 2]) circle(d = metric_hole_dia(5), $fn = 20);
    }
}

module cnc_canopy_sill_rail(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_canopy_sill_rail_2d();
}

// --- 1H. Main Instrument Panel (MIP) Faceplate (860 x 540 mm) ---
module cnc_mip_faceplate_2d() {
    assert_fits_lowrider_v4([mip_w, mip_h, sheet_thickness], "cnc_mip_faceplate", true);

    difference() {
        // Iconic F/A-18C Hornet MIP arched silhouette with angled side winglets
        polygon([
            [-mip_w / 2 + 70, 0],
            [ mip_w / 2 - 70, 0],
            [ mip_w / 2 - 45, 220],
            [ mip_w / 2,      295],
            [ mip_w / 2 - 15, 400],
            [ mip_w / 2 - 115, 495],
            [ 145,            mip_h],
            [-145,            mip_h],
            [-mip_w / 2 + 115, 495],
            [-mip_w / 2 + 15, 400],
            [-mip_w / 2,      295],
            [-mip_w / 2 + 45, 220]
        ]);

        // 1. Up Front Controller (UFC) center-top cutout
        translate([0, 415])
            offset(r = 5, $fn = 20) offset(r = -5)
                square([ufc_cutout_w, ufc_cutout_h], center = true);

        // 2. Left DDI & Right DDI display cutouts
        for (sx = [-215, 215])
            translate([sx, 355])
                offset(r = 5, $fn = 20) offset(r = -5)
                    square([ddi_cutout, ddi_cutout], center = true);

        // 3. Lower Center AMPCD display cutout
        translate([0, 155])
            offset(r = 5, $fn = 20) offset(r = -5)
                square([ddi_cutout, ddi_cutout], center = true);

        // 4. Left Sub-Panel: IFEI (Integrated Fuel/Engine Indicator) cutout
        translate([-215, 165])
            offset(r = 5, $fn = 20) offset(r = -5)
                square([ifei_cutout_w, ifei_cutout_h], center = true);

        // 5. Right Sub-Panel: RWR + 3 Standby Round Gauges
        translate([165, 195]) circle(d = 76, $fn = 36); // Standby Attitude / RWR
        translate([260, 195]) circle(d = 76, $fn = 36); // RWR
        for (gx = [145, 215, 285])
            translate([gx, 105]) circle(d = 56, $fn = 32); // Airspeed / Alt / VSI

        // 6. Bezel M4 mounting holes around Left DDI, Right DDI, AMPCD
        for (pos = [[-215, 355], [215, 355], [0, 155]])
            for (dx = [-79, 79])
                for (dy = [-79, 79])
                    translate([pos[0] + dx, pos[1] + dy])
                        circle(d = metric_hole_dia(4), $fn = 20);

        // 7. UFC M4 mounting holes
        for (dx = [-86, 86])
            for (dy = [-80, 80])
                translate([dx, 415 + dy])
                    circle(d = metric_hole_dia(4), $fn = 20);
    }
}

module cnc_mip_faceplate(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_mip_faceplate_2d();
}

// --- 1I. Forward MIP Support Cheeks / Footwell Side Walls (Qty 2 — Left & Right) ---
module cnc_mip_support_cheek_2d() {
    assert_fits_lowrider_v4([footwell_l, mip_top_h, sheet_thickness], "cnc_mip_support_cheek", true);

    // Rear angled edge aligns cleanly behind the tilted MIP faceplate (at Y = 95, tilt = 12 deg)
    mip_top_y = 95 + (mip_top_h - mip_base_z) * sin(mip_tilt_deg) + sheet_thickness;
    difference() {
        union() {
            polygon([
                [0, 0],
                [footwell_l, 0],
                [footwell_l, 500],
                [mip_top_y + 110, mip_top_h - 15],
                [mip_top_y,       mip_top_h - 15],
                [95 + sheet_thickness, mip_base_z],
                [0, console_h]
            ]);
            // Bottom tabs into floor
            for (y = [90, 280])
                translate([y - tab_len / 2, -sheet_thickness])
                    square([tab_len, sheet_thickness]);
        }

        // Footwell ventilation / cable access cutout
        translate([220, 220])
            offset(r = 16, $fn = 24) offset(r = -16)
                square([160, 200], center = true);
    }
}

module cnc_mip_support_cheek(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_mip_support_cheek_2d();
}

// --- 1J. Forward Auxiliary Sub-Panels (Qty 2 — Landing Gear / Hook, 210 x 220 mm) ---
module cnc_aux_subpanel_2d() {
    assert_fits_lowrider_v4([aux_panel_w, aux_panel_h, sheet_thickness], "cnc_aux_subpanel", true);

    difference() {
        square([aux_panel_w, aux_panel_h]);
        // Main lever slot (Landing Gear on Left / Arresting Hook on Right)
        translate([55, 145])
            offset(r = 4, $fn = 20) offset(r = -4)
                square([26, 75], center = true);
        // Toggle switch grid (Flaps, Launch Bar, Anti-Skid, Hook Bypass)
        for (sx = [115, 165])
            for (sy = [60, 115, 170])
                translate([sx, sy]) circle(d = 12.4, $fn = 24);
        // Select Jettison / Gauge cutout
        translate([55, 55]) circle(d = 46, $fn = 32);
        // Corner M4 mounting holes
        for (mx = [14, aux_panel_w - 14])
            for (my = [14, aux_panel_h - 14])
                translate([mx, my]) circle(d = metric_hole_dia(4), $fn = 20);
    }
}

module cnc_aux_subpanel(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_aux_subpanel_2d();
}

// --- 1K. Center Stick Reinforced Pedestal Plate (260 x 380 mm) ---
module cnc_stick_pedestal_2d() {
    assert_fits_lowrider_v4([stick_plate_w, stick_plate_l, sheet_thickness], "cnc_stick_pedestal", true);

    difference() {
        offset(r = 10, $fn = 24) offset(r = -10)
            square([stick_plate_w, stick_plate_l], center = true);

        // Floor anchor M6 holes (matches floor_base)
        for (sx = [-105, 105])
            for (sy = [-160, 0, 160])
                translate([sx, sy]) circle(d = metric_hole_dia(6), $fn = 24);

        // Universal gimbal mounting slots (Virpil / WinWing / Thrustmaster / DIY damper)
        for (gx = [-70, 70])
            for (gy = [-95, 95])
                translate([gx, gy])
                    hull() {
                        translate([-15, 0]) circle(d = metric_hole_dia(6), $fn = 20);
                        translate([ 15, 0]) circle(d = metric_hole_dia(6), $fn = 20);
                    }

        // Center cable pass-through hole under gimbal
        circle(d = 36, $fn = 32);
    }
}

module cnc_stick_pedestal(as_2d = export_2d) {
    sheet_panel_extrude(sheet_thickness, as_2d)
        cnc_stick_pedestal_2d();
}

// ============================================================================
// 2. 3D PRINTED INSTRUMENT & ELECTRONICS PARTS (Bambu Lab A1 — 256x256x256 mm)
// ============================================================================

// --- 2A. F/A-18C DDI / AMPCD Bezel (Qty 3 — 172 x 172 x 18 mm) ---
module print_ddi_bezel() {
    assert_fits_bambu_a1([ddi_bezel_outer, ddi_bezel_outer, ddi_bezel_h], "print_ddi_bezel");

    difference() {
        union() {
            // Outer chamfered bezel body (support-free 45-deg front bevel)
            linear_extrude(height = ddi_bezel_h - 4)
                offset(r = 6, $fn = 24) offset(r = -6)
                    square([ddi_bezel_outer, ddi_bezel_outer], center = true);
            translate([0, 0, ddi_bezel_h - 4])
                linear_extrude(height = 4, scale = 0.96)
                    offset(r = 6, $fn = 24) offset(r = -6)
                        square([ddi_bezel_outer, ddi_bezel_outer], center = true);
        }

        // Center LCD viewing window
        translate([0, 0, -1])
            linear_extrude(height = ddi_bezel_h + 2)
                offset(r = 4, $fn = 20) offset(r = -4)
                    square([ddi_bezel_inner, ddi_bezel_inner], center = true);

        // Rear LCD pocket recess (for 5"-6" HDMI LCD module)
        translate([0, 0, -0.1])
            linear_extrude(height = 9.0)
                square([ddi_bezel_inner + 20, ddi_bezel_inner + 20], center = true);

        // 20x Option Select Button (OSB) square cutouts (5 per side, 11x11 mm)
        for (rot = [0, 90, 180, 270])
            rotate([0, 0, rot])
                for (i = [-2 : 2])
                    translate([i * 22, ddi_bezel_inner / 2 + 12.5, -1])
                        cube([11.0, 11.0, ddi_bezel_h + 2], center = true);

        // 4x Corner M4 mounting holes (matches MIP faceplate)
        for (dx = [-79, 79])
            for (dy = [-79, 79])
                translate([dx, dy, 0])
                    bolt_clearance_hole(m = 4, length = ddi_bezel_h + 2);
    }
}

// --- 2B. Up Front Controller (UFC) Housing (Qty 1 — 184 x 174 x 35 mm) ---
module print_ufc_housing() {
    assert_fits_bambu_a1([ufc_outer_w, ufc_outer_h, ufc_depth], "print_ufc_housing");

    difference() {
        // Main enclosure flange + housing body
        union() {
            linear_extrude(height = 6)
                offset(r = 6, $fn = 24) offset(r = -6)
                    square([ufc_outer_w, ufc_outer_h], center = true);
            linear_extrude(height = ufc_depth)
                offset(r = 5, $fn = 24) offset(r = -5)
                    square([ufc_cutout_w - 2, ufc_cutout_h - 2], center = true);
        }

        // Internal hollow cavity for Arduino Nano + keypad + OLEDs
        translate([0, 0, -1])
            linear_extrude(height = ufc_depth - 4)
                square([ufc_cutout_w - 14, ufc_cutout_h - 14], center = true);

        // 3x4 Scratchpad Keypad button cutouts (left-bottom)
        for (kx = [-46, -24, -2])
            for (ky = [-42, -20, 2, 24])
                translate([kx, ky, ufc_depth - 6])
                    cube([14, 14, 10], center = true);

        // 5x Option Select OLED display windows (right column)
        for (oy = [-42, -20, 2, 24, 46])
            translate([40, oy, ufc_depth - 6])
                cube([42, 13, 10], center = true);

        // Scratchpad OLED display window (top-left)
        translate([-24, 48, ufc_depth - 6])
            cube([62, 16, 10], center = true);

        // 2x Comm channel rotary encoder holes (bottom corners)
        for (ex = [-62, 62])
            translate([ex, -56, ufc_depth - 8])
                cylinder(d = 7.4, h = 12, $fn = 24);

        // 4x Corner M4 mounting holes (matches MIP faceplate)
        for (dx = [-86, 86])
            for (dy = [-80, 80])
                translate([dx, dy, 0])
                    bolt_clearance_hole(m = 4, length = 10);
    }
}

// --- 2C. Modular DZUS Console Switch Panel Tile (Qty 10 — 150 x 160 x 6 mm) ---
module print_console_switch_panel() {
    assert_fits_bambu_a1([sw_panel_w, sw_panel_l, sw_panel_t], "print_console_switch_panel");

    difference() {
        union() {
            // Top faceplate resting on DZUS rails
            linear_extrude(height = sw_panel_t)
                offset(r = 3, $fn = 20) offset(r = -3)
                    square([sw_panel_w, sw_panel_l], center = true);
            // Underside centering lip dropping into 134 mm bay cutout
            translate([0, 0, -4])
                linear_extrude(height = 4)
                    square([dzus_bay_w - 18, sw_panel_l - 8], center = true);
        }

        // Underside pocket for switch bodies & wiring clearance
        translate([0, 0, -5])
            linear_extrude(height = 6)
                square([dzus_bay_w - 28, sw_panel_l - 18], center = true);

        // Standard 3x3 grid of 12.2 mm toggle switch bores (MTS-102 / industrial toggles)
        for (sx = [-36, 0, 36])
            for (sy = [-42, 0, 42])
                translate([sx, sy, -1])
                    cylinder(d = 12.4, h = sw_panel_t + 3, $fn = 24);

        // 2x Rotary potentiometer / encoder bores (7.4 mm)
        for (rx = [-36, 36])
            translate([rx, 64, -1])
                cylinder(d = 7.4, h = sw_panel_t + 3, $fn = 24);

        // 4x M4 DZUS rail mounting holes
        for (mx = [-67, 67])
            for (my = [-60, 60])
                translate([mx, my, -1])
                    bolt_clearance_hole(m = 4, length = sw_panel_t + 3);
    }
}

// --- 2D. Arduino Mega 2560 / Nano Breakout Electronics Tray (Qty 4 — 115 x 65 x 14 mm) ---
module print_arduino_tray() {
    assert_fits_bambu_a1([arduino_tray_w, arduino_tray_d, arduino_tray_h], "print_arduino_tray");

    difference() {
        union() {
            // Base plate
            linear_extrude(height = 4.0)
                offset(r = 4, $fn = 20) offset(r = -4)
                    square([arduino_tray_w, arduino_tray_d], center = true);

            // Side strain-relief walls with zip-tie slots (inset 1 mm & sunk 0.2 mm into base for clean 2-manifold)
            for (sy = [-arduino_tray_d / 2 + 3.5, arduino_tray_d / 2 - 3.5])
                translate([0, sy, 3.8 + 5.1])
                    cube([arduino_tray_w - 14, 5, 10.2], center = true);

            // 4x M3 brass heat-set insert standoffs (Arduino Mega 2560 pattern)
            for (p = [[-43, -24], [-43, 24], [38, -24], [38, 24]])
                translate([p[0], p[1], 3.8])
                    heatset_insert_boss(m = 3, height = 8.2, insert_depth = 5.5);
        }

        // 4x M4 wall-mounting slots (matches inner console wall holes)
        for (mx = [-30, 30])
            for (my = [-25, 25])
                translate([mx, my, -1])
                    bolt_clearance_hole(m = 4, length = 8);

        // Zip-tie pass-through slots in side walls
        for (sy = [-arduino_tray_d / 2 + 2.5, arduino_tray_d / 2 - 2.5])
            for (zx = [-35, 0, 35])
                translate([zx, sy, 9])
                    cube([8, 8, 4], center = true);
    }
}

// ============================================================================
// 3. REFERENCE-ONLY SILHOUETTES (Visual context in assembled.scad only)
// ============================================================================

module ref_center_stick_and_rails() {
    // Twin black seat mounting rails (like Photos 1 & 2)
    color(COL_REF_METAL)
    for (rx = [-210, 210])
        translate([cockpit_w / 2 + rx, 420, sheet_thickness + 10])
            cube([44, 560, 20], center = true);

    // Center stick gimbal + dual damper assembly + extension shaft + F-18 grip
    translate([cockpit_w / 2, stick_center_y, sheet_thickness * 2]) {
        color(COL_REF_METAL) {
            translate([0, 0, 25]) cube([160, 220, 50], center = true);
            // Dual front-to-back damper cylinders (like Photo 1)
            for (dx = [-48, 48])
                translate([dx, -110, 35]) rotate([90, 0, 0]) cylinder(d = 34, h = 150, $fn = 24);
        }
        // Stick extension tube
        color([0.78, 0.80, 0.82])
            translate([0, 10, 50]) rotate([-8, 0, 0]) cylinder(d = 32, h = 280, $fn = 24);
        // F/A-18C grip silhouette
        color(COL_PRINT_DARK)
            translate([0, -28, 325]) rotate([-8, 0, 0]) {
                cylinder(d1 = 38, d2 = 44, h = 135, $fn = 24);
                translate([0, 12, 125]) sphere(d = 58, $fn = 24);
            }
        // Red weapon release button accent
        color(COL_ACCENT_RED)
            translate([-16, -24, 468]) sphere(d = 14, $fn = 20);
    }
}
