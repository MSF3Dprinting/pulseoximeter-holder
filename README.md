# Pulse oximeter holder V3 — UMS V1 front part

![overview](img/pulse_oximeter_holder_holder_sheet.png)

![V2, V3 and V3 installed](img/pulse_oximeter_holder_v2_v3_overview.png)

**Status:** draft for review — not yet printed or tested; not for use until Biomed and IPC approve it.
**What it is:** a holder that keeps a handheld pulse oximeter upright, with an open grille floor so liquid drains and a wipe goes straight through. **Use:** slid onto a UMS V1 back part on a bed rail, trolley, pole or wall in a ward. **Not for:** patient contact or support (never a grab bar, handhold or lifting point), other devices, anything heavier than 0.35 kg, small loose items (they fall through the 13.6 mm floor gaps).
**Fits:** Masimo Rad-5 / Rad-5v (76 × 36 × 158 mm, 0.32 kg) and Rad-G (74 × 25 × 198 mm, 0.27 kg) with its sensor and cable — pocket 92 × 48 × 120 mm, as V2 — and every UMS V1 back part (by analysis; the socket test piece confirms it on your printer). **Holds (estimated, not tested):** one device up to 0.35 kg, lowered in by hand. **Critical item:** yes — Biomed and IPC approve before use.

## Parts to print
| # | Part | File | Qty | Picture |
|---|---|---|---|---|
| C | UMS socket test piece — **print first** (41 min) | `stl/pulse_oximeter_holder_socket_coupon_v3.0.stl` | 1 | ![](img/pulse_oximeter_holder_socket_coupon_iso.png) |
| 1 | Holder | `stl/pulse_oximeter_holder_holder_v3.0.stl` | 1 | ![](img/pulse_oximeter_holder_holder_iso.png) |
| or | Holder and test piece on one plate — **instead of** 1 and C, only once a test piece has fitted on this printer | `stl/pulse_oximeter_holder_plate_v3.0.stl` | 1 | ![](img/pulse_oximeter_holder_plate_iso.png) |

All files are in print position, standing as in UMS V1: import, slice, print. No supports, no brim.

## Hardware
None. The holder slides onto any UMS V1 back part — single hook (Ø25 mm rail), double hook extended (Ø32 / Ø19 mm), hook with support (Ø32 mm + a 6 mm zip tie), vertical attachment 20 or 25 mm, wall mount with safety lock — from https://github.com/MSF3Dprinting/Universal-Mounting-System.

## Print
- Printer: any FDM printer; reference: the MSF kit printer (Prusa CORE One, or Original Prusa MK4S), 0.4 mm nozzle.
- Material: PETG only, in white, natural or a light colour (soiling and defects must stay visible). Do not substitute other materials.
- Settings: the printer's default profile is expected to work (0.2 mm layers, 2 perimeters, 15 % infill — by analysis; the first print confirms it); UMS V1 recommends 4 perimeters, which adds weight and time to the figures below. Slicer estimate at the default profile: holder 68.9 g, 2 h 35 min · test piece 11.4 g, 41 min · plate 80.5 g, 3 h 02 min (PrusaSlicer 2.7, MK4 Input Shaper profile — that version has no CORE One profile; slice with your own printer's profile for its time).
- First print the socket test piece and slide it onto the site's back part: it must slide on easily, click into place and hold firmly without rattle. The socket has no size setting — it is the UMS V1 socket — so a test piece that is too tight or too loose means the printer's dimensions are off: check its calibration (first layer, flow) and print the test piece again; if it still does not fit, ask the 3D printing advisor and do not print the holder.

## Install / use
![on a single hook](img/pulse_oximeter_holder_holder_context.png) ![slid off, device lifted out](img/pulse_oximeter_holder_holder_exploded.png)
1. Choose a place away from the patient's head, cots and walkways — if it fails, the holder and the device drop.
2. Fix the UMS back part to the rail, trolley, pole or wall there.
3. Slide the holder down onto the back part until it clicks into the detent (on the wall mount, the safety lock also snaps over the top of the holder).
4. Lower the device in, display to the front. **Do not drop it in.** Take it out by lifting it.
5. **Release:** lift the holder straight up off the back part by hand. On the wall mount with safety lock, first push the lock's tab above the holder towards the wall so its catch clears the holder's top.

**Openings:** front window — see the device, reach in to wipe · dip in the lip — shows the bottom of the device's front, as V2 · side cut-outs — grip the device, reach in to wipe · floor gaps (5 × 13.6 mm) — drainage, a cloth goes straight through · slot at the back — the UMS socket with its detent dimple. Nothing else is open.

## Clean
Wipe with Surfanios, bleach 1:10, ethanol 70 % or IPA, in place or slid off the back part; push the cloth through the floor gaps — liquid drains out underneath. **Do not autoclave.** No text or marks on the part: identification lives on the packaging and in the logbook.

## Check
**Before use:** test piece slides on, clicks, no rattle · holder on the back part: 10 slide-on / lift-off cycles, still clicks, no rattle · on the wall mount: the safety lock snaps over the holder's top and stops it lifting off · device in and out 10 times without forcing · wiped with the site's agent, no residue in corners or gaps · no sharp edges (deburr) · **first holder from a printer only, never installed afterwards** (keep it as the site's reference sample): a rigid dummy of the device's size weighted to 0.32 kg (for example a wooden block with kit bolts taped to it — **not the device**) dropped from 30 mm onto the floor bars 3 times — no whitening or cracks. **Rattle check:** shake the holder gently on its back part — a rattle means the socket printed loose: do not use it; check the printer's calibration and print the test piece again. **Hold limit (estimated, not tested):** one device up to 0.35 kg, lowered in; one floor bar 35 N (estimated failure about 106 N). **Weekly (UMS V1):** cracks, cleanliness, detent still clicks. **Then, validated by the 3D printing advisor:**
| When | What to check | Date | Result | Checked by | Validated by (3D printing advisor) |
|---|---|---|---|---|---|
| Installation day | fit, function, stability, no sharp edges, cleaned | | | | |
| + 2 weeks | cracks, whitened areas, layers opening, loosening, cleanliness, still used as intended | | | | |
| + 1 month | same + wear at the floor bars and the socket, detent clicks, wall mount's lock holds | | | | |
| + 3 months | same + decision: keep / reprint / redesign | | | | |
| + 6 months, + 12 months, then every 6 months | same | | | | |

Replace at the first crack, whitened area, opening layer or brittle feel — reprinting is the normal fix.

## Details
`DATASHEET.md` — full specification, parameters, structural review, UMS interface check, tests, risk assessment, readiness, version history. `pulse_oximeter_holder_customizer.scad` — one-file version for the OpenSCAD Customizer and the MSF customizer catalogue (sliders and menus, no code to edit).

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.5.0, for the 3D Printing Advisor, MSF 3D Printing for All | 2026-12-11 |
| Approved by (Biomed) | | |
| Approved by (IPC) | | |
| Tested by | | |

Version 3.0 — 2026-12-11. Designed by Claude using the MSF 3D printing design skill v1.5.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability.
