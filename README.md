# MPC Live II — Q-Link Knob (Parametric, OpenSCAD)

Parametric replacement caps for the **4 Q-Link rotary encoders** (top-right cluster,
next to the data dial) on the Akai MPC Live II — the knobs you use to tune parameters.
Also fits MPC Live I / One / One+ / Touch (same Q-Link encoder family).

Built with **OpenSCAD** (open-source, script-driven CAD). No CAD MCP server was
connected in this session, so the harness is the OpenSCAD CLI — the same `.scad`
files can later be driven by any OpenSCAD/CadQuery MCP wrapper unchanged.

## Dimension sources

Akai publishes no engineering drawing. Defaults below come from calipered
community replacements and Akai's own spare-part family:

| Param | Default | Source |
|---|---|---|
| `shaft_d` | 6.0 mm | D-shaft encoder spec (MPC One/Live Q-Link family) |
| `shaft_flat` | 4.7 mm | typical 6 mm D-shaft across-flats |
| `knob_d` | 16.0 mm | aftermarket MPC Sample/One knobs sold as 15.5–16 mm |
| `knob_h` | 15.0 mm | 15–16 mm working replacements |
| `bore_depth` | 8.0 mm | deliberately shallow — deep bores bottom out and never grip (mpc-forums) |
| `fit_clear` | 0.25 mm | **calibrate on your printer — see gauge below** |

OEM reference: Akai spare part **Q-Link Rotary Knob (Black), #1APT15106150**
(mpcstuff.com) fits Touch/Live/Live II/One.

## Files

```
cad/qlink_knob.scad   the knob (installed orientation) + 4-up print plate
cad/fit_gauge.scad    6 stepped D-bores to calibrate your printer's hole shrink
out/*.stl             ready-to-slice exports (print-oriented, socket up)
out/*.png             previews
```

## Workflow

1. **Print the gauge first** — `out/fit_gauge.stl`. Dots mark the clearance:
   1 dot = 0.10 mm … 6 dots = 0.35 mm.
2. Press each ring onto a real Q-Link shaft. The tightest one that slides on
   with slight resistance is your `fit_clear` (dot count ÷ 100).
3. Set `fit_clear` in `cad/qlink_knob.scad`, re-export:
   ```sh
   openscad -o out/qlink_knob.stl cad/qlink_knob.scad
   openscad -o out/qlink_knob_plate.stl -D 'part="plate"' cad/qlink_knob.scad
   ```
4. Print socket-up (exports are already oriented that way — the fit-critical
   D-bore prints vertically for roundest holes).

Suggested settings: 0.12–0.20 mm layers, 3+ perimeters, no supports.
PLA is fine; PETG/ABS wears better. All-plastic caps keep the capacitive
touch working (note: black-anodized *aluminum* knobs are known to kill
Q-Link touch sensing — plastic doesn't have that problem).

## Tuning knobs (the CAD kind)

Every dimension is a named parameter at the top of `qlink_knob.scad`:
diameter, height, taper, knurl count/depth, pointer width, bore depth,
clearance, plate count. If a knob feels loose over time, reprint 0.05 mm
tighter rather than gluing.
