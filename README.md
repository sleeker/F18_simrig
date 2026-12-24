# F18_simrig — Parametric F/A-18C Hornet CNC Sim Rig Cockpit

A full-scale, parametric **F/A-18C Hornet** flight simulator cockpit tub designed for CNC fabrication on the **V1 Engineering LowRider v4 (`1200 × 2400 mm`)**, paired with **Bambu Lab A1 (`256 × 256 × 256 mm`)** 3D-printed instrument bezels, modular DZUS switch panels, and **Arduino / DCS-BIOS** electronics trays.

## Design Views

### 1. Assembled Cockpit Model (`cad/assembled.scad`)
![Assembled F18_simrig](renders/assembled.png)

### 2. Exploded Assembly View (`cad/exploded.scad`)
![Exploded F18_simrig](renders/exploded.png)

### 3. Flat-Laid CNC Sheet Nesting & 3D Print Layout (`cad/flat_layout.scad`)
![Flat Layout F18_simrig](renders/flat_layout.png)

---

## Key Features

- **LowRider v4 CNC Tab-and-Slot Tub (`1060 × 1450 × 940 mm`)**:
  - Built from `12 mm` structural/birch plywood or MDF (`sheet_thickness` parameterized in [`cad/params.scad`](cad/params.scad)).
  - Every internal mortise includes `6.35 mm` (`1/4"`) dogbone corner reliefs (`workshop/scad-libs/cnc_helpers.scad`).
  - Hollow left and right side consoles with internal zinc-chromate-style ribs and large cable pass-through cutouts for clean Arduino wiring looms.
  - Signature canopy sill / gunwale beams with open side-rib framing and rear bulkhead oval handholds.
  - Reinforced center-stick pedestal plate + longitudinal `M8` seat-rail pattern + forward rudder pedal footwell.
- **Iconic F/A-18C Main Instrument Panel (MIP) & Auxiliary Sub-Panels**:
  - Contoured MIP faceplate tilted `12°` toward the pilot with precision cutouts for **UFC**, **Left DDI**, **Right DDI**, **AMPCD**, **IFEI**, and **RWR / Standby Gauges**.
  - Angled Left/Right forward auxiliary sub-panels for Landing Gear, Flaps, Launch Bar, Select Jettison, and Arresting Hook controls.
- **Bambu Lab A1 3D-Printed Instrumentation & Arduino Integration**:
  - 3× **DDI / AMPCD Bezels** (`print_ddi_bezel.stl`) with 20× OSB tactile switch cutouts and rear LCD recess.
  - 1× **Up Front Controller (UFC) Housing** (`print_ufc_housing.stl`) for keypad matrix, OLED windows, and comm encoders.
  - 10× **Modular DZUS Console Switch Panels** (`print_console_switch_panel.stl`) sized to `150 mm` F-18 console rail width with `12.4 mm` toggle and `7.4 mm` rotary bores.
  - 4× **Arduino Mega 2560 / Nano Electronics Trays** (`print_arduino_tray.stl`) with `M3` heat-set insert standoffs and zip-tie strain relief mounting directly inside the console bays.

---

## Project Structure

- [`cad/params.scad`](cad/params.scad) — Master dimensions, sheet thickness, clearances, and colors
- [`cad/parts.scad`](cad/parts.scad) — All CNC 2D/3D panel modules and 3D-printed part modules
- [`cad/assembled.scad`](cad/assembled.scad) / [`cad/exploded.scad`](cad/exploded.scad) / [`cad/flat_layout.scad`](cad/flat_layout.scad) — Mandatory 3 views
- [`exports/dxf/`](exports/dxf/) — 11× 1:1 `mm` DXF profiles ready for LowRider v4 CAM
- [`exports/stl/`](exports/stl/) — 4× watertight STL models ready for Bambu Studio
- [`BOM.md`](BOM.md) — Complete CNC cut list, 3D print settings, hardware, and Arduino instrumentation BOM

## Regenerating Renders & Exports

Before cutting on the LowRider v4, measure your physical `12 mm` sheet stock with calipers, update `sheet_thickness` in [`cad/params.scad`](cad/params.scad), and run:

```bash
./scripts/render-views.sh
./scripts/export-cad.sh
```
