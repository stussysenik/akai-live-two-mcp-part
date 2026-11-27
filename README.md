# akai-live-two-mcp-part

Parametric OpenSCAD caps for the four Q-Link encoders on an Akai MPC Live II, calibrated by a printed gauge.

**Reviewed 2026-11-27** · 2026-11-16 → 2026-11-16 · 1 commit

- **What it is** — Script-driven replacement knobs and a stepped fit gauge, exported as printable STL files
- **Focus** — Worn or missing Q-Link caps where Akai publishes no engineering drawing
- **Learning outcome** — Dial in a printer-specific bore clearance, then reprint a cap that grips the D-shaft
- **Innovation** — Print the six-step gauge first and read clearance off the tightest ring that slides on: the machine is measured before the part
- **Build** — one-day build, 1 commit

## Screenshots / evidence

![Q-Link knob render](out/knob.png)

OpenSCAD render of the finished cap, socket up.

## Run

```sh
openscad -o out/qlink_knob.stl cad/qlink_knob.scad
openscad -o out/qlink_knob_plate.stl -D 'part="plate"' cad/qlink_knob.scad
```

## Details

- Defaults: 6 mm D-shaft, 16 mm knob, 8 mm shallow bore — deeper bores bottom out and never grip
- All-plastic caps preserve capacitive Q-Link touch; anodized aluminum knobs are known to kill it
- Also fits Live I, One, One+, and Touch through the shared encoder family
