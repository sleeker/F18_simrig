# F18_simrig

Parametric OpenSCAD hardware design built with the shared [`workshop`](https://github.com/sleeker/workshop) submodule.

## Views

### Assembled Model
![Assembled Model](renders/assembled.png)

### Exploded View
![Exploded View](renders/exploded.png)

### All Parts Laid Flat
![All Parts Laid Flat](renders/flat_layout.png)

## Build & Export

```bash
# Render all 3 static views (assembled, exploded, flat_layout)
./scripts/render-views.sh

# Export manufacturing STL (3D print) and DXF (CNC) files
./scripts/export-cad.sh

# Sync any workshop wiki/catalog updates back to origin/main
./scripts/sync-workshop.sh "Update workshop wiki from F18_simrig"

# Create (if needed) and upload this project to GitHub
./scripts/publish-github.sh
```

See [BOM.md](BOM.md) for the Bill of Materials and cut/print list.
