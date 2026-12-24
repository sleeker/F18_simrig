# Bill of Materials (BOM) — `F18_simrig`

Derived directly from [`cad/params.scad`](cad/params.scad) and [`cad/parts.scad`](cad/parts.scad) for fabrication on the **V1 Engineering LowRider v4 CNC (`1200 × 2400 mm`)** and **Bambu Lab A1 (`256 × 256 × 256 mm`)**.

---

## 1. CNC Sheet Parts (LowRider v4 CNC — `12 mm` Plywood or MDF)

> **Stock Calibration**: Measure your physical `12 mm` plywood/MDF sheets with digital calipers before CAM export and update `sheet_thickness` in [`cad/params.scad`](cad/params.scad) (typically `11.4–12.0 mm` for `12 mm` ply; `12.0 mm` for MDF). All internal tab-and-slot mortises include `6.35 mm` (`1/4"`) dogbone reliefs.

| Panel Name | DXF File | Qty | Material & Thickness | Dimensions (`X × Y`, mm) | Endmill | Nesting Sheet |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| **Main Floor Base Pan** | [`cnc_floor_base.dxf`](exports/dxf/cnc_floor_base.dxf) | 1 | `12 mm` Structural Ply / MDF | `1060 × 1450` | `6.35 mm` (`1/4"`) | Sheet 1 |
| **Rear Structural Bulkhead** | [`cnc_rear_bulkhead.dxf`](exports/dxf/cnc_rear_bulkhead.dxf) | 1 | `12 mm` Structural Ply / MDF | `1060 × 602` | `6.35 mm` (`1/4"`) | Sheet 1 |
| **Console Outer Hull Wall (L/R)** | [`cnc_console_outer_wall.dxf`](exports/dxf/cnc_console_outer_wall.dxf) | 2 | `12 mm` Structural Ply / MDF | `1062 × 602` | `6.35 mm` (`1/4"`) | Sheet 2 |
| **Console Inner Wall (L/R)** | [`cnc_console_inner_wall.dxf`](exports/dxf/cnc_console_inner_wall.dxf) | 2 | `12 mm` Structural Ply / MDF | `1062 × 442` | `6.35 mm` (`1/4"`) | Sheet 2 |
| **Canopy Sill / Gunwale Beam (L/R)** | [`cnc_canopy_sill_rail.dxf`](exports/dxf/cnc_canopy_sill_rail.dxf) | 2 | `12 mm` Structural Ply / MDF | `1050 × 70` | `6.35 mm` (`1/4"`) | Sheet 2 |
| **Main Instrument Panel (MIP)** | [`cnc_mip_faceplate.dxf`](exports/dxf/cnc_mip_faceplate.dxf) | 1 | `12 mm` Structural Ply / MDF | `860 × 540` | `6.35 mm` (`1/4"`) | Sheet 3 |
| **Console Top Deck Frame (L/R)** | [`cnc_console_top_frame.dxf`](exports/dxf/cnc_console_top_frame.dxf) | 2 | `12 mm` Structural Ply / MDF | `250 × 1050` | `6.35 mm` (`1/4"`) | Sheet 3 |
| **Forward Aux Sub-Panel (L/R)** | [`cnc_aux_subpanel.dxf`](exports/dxf/cnc_aux_subpanel.dxf) | 2 | `12 mm` Structural Ply / MDF | `210 × 220` | `6.35 mm` (`1/4"`) | Sheet 3 |
| **MIP Support Cheek (L/R)** | [`cnc_mip_support_cheek.dxf`](exports/dxf/cnc_mip_support_cheek.dxf) | 2 | `12 mm` Structural Ply / MDF | `400 × 940` | `6.35 mm` (`1/4"`) | Sheet 3 (1×), Sheet 4 (1×) |
| **Console Internal Rib** | [`cnc_console_rib.dxf`](exports/dxf/cnc_console_rib.dxf) | 8 | `12 mm` Structural Ply / MDF | `238 × 430` | `6.35 mm` (`1/4"`) | Sheet 3 (4×), Sheet 4 (4×) |
| **Center Stick Reinforced Pedestal** | [`cnc_stick_pedestal.dxf`](exports/dxf/cnc_stick_pedestal.dxf) | 1 | `12 mm` Structural Ply / MDF | `260 × 380` | `6.35 mm` (`1/4"`) | Sheet 4 |

**Total CNC Sheet Stock Required (`1200 × 2400 mm`)**:
- **3 × Full Sheets (`1200 × 2400 × 12 mm`)** + **1 × Half Sheet (`1200 × 1200 × 12 mm`)** — *or 4 full sheets to keep spare material for custom switch sub-plates*.

---

## 2. 3D Printed Parts (Bambu Lab A1 — `256 × 256 × 256 mm`)

| Part Name | STL File | Qty | Filament | Print Settings (`0.4 mm` Nozzle) | Print Orientation & Notes |
| :--- | :--- | :---: | :--- | :--- | :--- |
| **DDI / AMPCD Display Bezel** | [`print_ddi_bezel.stl`](exports/stl/print_ddi_bezel.stl) | 3 | Matte Black PLA+ / PETG | `0.20 mm` layer, `3` walls, `20%` gyroid | Front chamfer face up (`172 × 172 × 18 mm`); support-free. |
| **Up Front Controller (UFC) Housing** | [`print_ufc_housing.stl`](exports/stl/print_ufc_housing.stl) | 1 | Matte Black PLA+ / PETG | `0.20 mm` layer, `4` walls, `20%` gyroid | Front flange flat on bed (`184 × 174 × 35 mm`); support-free. |
| **Modular DZUS Console Switch Panel** | [`print_console_switch_panel.stl`](exports/stl/print_console_switch_panel.stl) | 10 | Matte Black PLA+ / PETG | `0.20 mm` layer, `3` walls, `25%` gyroid | Faceplate down on textured PEI for uniform matte finish (`150 × 160 × 6 mm`). |
| **Arduino Mega/Nano Electronics Tray** | [`print_arduino_tray.stl`](exports/stl/print_arduino_tray.stl) | 4 | PETG (Blue/Black) | `0.20 mm` layer, `4` walls, `20%` gyroid | Base flat on bed (`115 × 65 × 14 mm`); install `4× M3` heat-set inserts per tray. |

---

## 3. Purchased Hardware, Fasteners & Finishes

| Category | Item / Specification | Qty | Purpose | Preferred Supplier |
| :--- | :--- | :---: | :--- | :--- |
| **Sheet Goods** | `12 mm` Birch / Structural Plywood or MDF (`2400 × 1200 mm`) | 4 | Full cockpit tub, ribs, MIP, and spare panel stock | [Bunnings](workshop/suppliers/bunnings.md) |
| **Adhesive** | Interior/Exterior PVA Wood Glue (`500 ml`–`1 L`) | 1 | Permanent glue-up of tab-and-slot cockpit hull & ribs | [Bunnings](workshop/suppliers/bunnings.md) |
| **Wood Screws** | `8G × 30 mm` Countersunk Timber Screws (Box of 100) | 1 | Securing console top decks, canopy sill rails, and MIP cheeks | [Bunnings](workshop/suppliers/bunnings.md) |
| **Metric Bolts (M4)** | `M4 × 20 mm` Socket Head Cap Screws + Nyloc Nuts & Washers | 80 | Mounting DZUS console panels, DDI bezels, UFC, Aux panels, Arduino trays | [Bunnings](workshop/suppliers/bunnings.md) |
| **Metric Bolts (M5)** | `M5 × 30 mm` Bolts + Washers + T-Nuts | 12 | Bolting canopy sill beams to outer wall frames | [Bunnings](workshop/suppliers/bunnings.md) |
| **Metric Bolts (M6)** | `M6 × 40 mm` Hex Bolts + Mudguard Washers + Nyloc Nuts | 10 | Center stick pedestal plate & rudder pedal anchors | [Bunnings](workshop/suppliers/bunnings.md) |
| **Metric Bolts (M8)** | `M8 × 50 mm` Hex Bolts + Washers + Nyloc Nuts | 8 | Pilot seat rails to floor base | [Bunnings](workshop/suppliers/bunnings.md) |
| **Heat-Set Inserts** | `M3 × 5.7 mm` Brass Heat-Set Inserts (Voron style) | 16 | Mounting Arduino boards onto the 4× `print_arduino_tray` brackets | Online / Electronics Supplier |
| **Primer & Paint** | Grey Primer + Matte Gull-Grey / Dark Tactical Grey Enamel + Zinc-Chromate Green (optional) | 1 set | Authentic F/A-18C cockpit finish | [Bunnings](workshop/suppliers/bunnings.md) |

---

## 4. Arduino Instrumentation, Switches & Sim Hardware

| Item / Specification | Qty | Purpose | Notes / Supplier |
| :--- | :---: | :--- | :--- |
| **Arduino Mega 2560** (or **Arduino Nano + RS-485 bus**) | 3–4 | DCS-BIOS switch matrix & gauge controllers (Left Console, Right Console, MIP/UFC) | Mounts inside hollow consoles on `print_arduino_tray` |
| **5"–6" Square/4:3 HDMI LCD Displays + Driver Boards** | 3 | Left DDI, Right DDI, and Center AMPCD displays | Mounted behind `print_ddi_bezel` |
| **`0.91"` / `0.96"` I2C OLED Displays** | 6 | UFC Scratchpad + 5× Option Select Windows | Mounted inside `print_ufc_housing` |
| **Tactile Pushbuttons (`6×6 mm` / `12×12 mm` with caps)** | 72 | 60× DDI/AMPCD OSB buttons + 12× UFC keypad buttons | Wired to Arduino GPIO / matrix |
| **Toggle Switches (`MTS-102` / `MTS-103`, `12 mm` bushing)** | 50–80 | Left/Right console & Aux sub-panel toggles | Fits `Ø12.4 mm` panel bores |
| **Rotary Encoders (`EC11`) & Potentiometers (`10 kΩ`)** | 12–20 | Comm channels, lighting dimmers, radar/HUD brightness | Fits `Ø7.4 mm` panel bores |
| **Powered USB 3.0 Hub (7–10 Port) + `5 V / 12 V` PSU** | 1 | Single-cable PC umbilical for Arduinos, displays, stick & throttle | [PLE](workshop/suppliers/ple.md) / [MSY](workshop/suppliers/msy.md) |
| **Flight Controls (User Supplied)** | 1 set | Center flight stick + extension, dual throttle, rudder pedals, bucket seat + sliders | Bolted directly to floor base & stick pedestal |
