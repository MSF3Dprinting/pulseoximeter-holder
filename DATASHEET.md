# Pulse oximeter holder V3 (UMS V1 front part) — technical specification datasheet

*Full technical record for the 3D printing advisor and the approvers. The short, visual README.md is what users read; this file holds the details. Designed by Claude using the MSF 3D printing design skill v1.5.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability.*

## General Information
| Field | Value |
|---|---|
| Internal Ref. | N/A |
| Name | Pulse oximeter holder V3 — UMS V1 front part |
| Product stage | Product in development (draft for review — not yet printed or tested, not approved for use) |

## FORM
### Product picture
![render set](img/pulse_oximeter_holder_holder_sheet.png)
![V2, V3 and V3 installed](img/pulse_oximeter_holder_v2_v3_overview.png)

### Version / Category / Subcategory / Critical item / Dangerous goods / Short description
- Version: 3.0 (2026-12-11)
- Category: Medical
- Subcategory: Biomed / IPC — equipment mounting (Universal Mounting System)
- Critical item: Yes (scope gate §4.2: a UMS V1 item in the patient environment; a failure drops the device)
- Dangerous goods: No
- Short description: a front part of the Universal Mounting System V1 that holds a Masimo handheld pulse oximeter upright. Compared with the UMS V1 holder and the requester's V2 it has an open grille floor (drainage, a wipe goes straight through), openings with flat bottoms and 45° tops whose every edge is a full round, 4 mm walls all round and one continuous top chamfer. The UMS socket is copied from UMS V1 with an identical fit; its outer top edge stays sharp, as in UMS V1, because the wall mount's safety lock catches on it.

### Dimensions / Use / Solution type
- Overall dimensions: 100 × 60 × 124 mm at the default parameters (pocket 92 × 48 × 120 mm); parametric
- Single/Multiple use: multiple use
- Permanent/Temporary solution: context dependent, as UMS V1

### Intended use and out-of-scope uses (UMS)
- Intended situations of use: storing a Masimo Rad-5 / Rad-5v or Rad-G pulse oximeter, with its sensor and cable, between uses, on a UMS V1 back part on a hospital bed rail, trolley, pole or wall.
- Explicitly not intended for: patient contact; patient support (grab bar, handhold, restraint or lifting point); devices other than those listed; loads above 0.35 kg; small loose items (anything narrower than 13.6 mm falls through the floor); drug delivery, diagnosis or therapy; autoclaving.

### Readiness (Humanitarian Making scale — https://humanitarianmaking.org/resource/readiness-levels)
All levels **proposed**, to be confirmed by the 3D printing advisor.
- Field readiness: 3 — "Item meets most criteria but still room for marked improvement" — essential, easy to use, robust and replicable by design; quality and safety checks so far are analytical only (no print yet).
- Maker readiness: 4 — "Some training may be needed to successfully make the items. Tools may be required but may be basic or readily available. Knowledge on replication is passed on simply" — one printed part, PETG, standard settings, deburring tool; MSF rule for a single printed part: 5 or 4.
- User readiness: 3 — "Item meets most criteria but still room for marked improvement" — the UMS V1 holder it replaces is in the UMS set; V3 has not yet been used by ward staff.
- Technology readiness: 3 — "Concept designs come to fruition through basic components that are tested first in a lab setting, than in a controlled environment. The next iteration tests the entire system in a simulated environment." — the UMS V1 parent has been printed and used; the V3 changes are verified by analysis; V3 is not yet printed (MSF rule: at most 3 before the first print at a site).
- Risk level: 3 — "Elevated: Item and/or process has a few risk concerns." — falling-equipment hazard and cleaning (MSF rule for critical items: 3, 2 or 1).

### Justification of using 3D printed item
Mounting accessories for handheld devices are often unavailable in low-resource hospitals; devices end up on beds, trolleys or the floor (damage, IPC issues). The UMS V1 holder and the requester's V2 solved the mounting, but their closed floor 120 mm deep collected liquid and was hard to wipe, the side cut-outs had a 16° sloped top that prints as a staircase and a 55° overhang, and the opening edges were square. V3 keeps the device space and the UMS socket and fixes these points; it is printed locally on the kit printer from the same file.

### Approval required by
- Biomed advisor and IPC advisor, before use

## FIT
### Compatibility
#### Primary compatibility
- Devices: Masimo Rad-5 / Rad-5v (76 × 36 × 158 mm, 0.32 kg) and Rad-G (74 × 25 × 198 mm, 0.27 kg), upright, display to the front, with the sensor and cable alongside. Pocket 92 × 48 × 120 mm as V2 (from the V2 file); device sizes from the Masimo data sheets.
- UMS V1 back parts (MSF3Dprinting/Universal-Mounting-System): single hook (Ø25 mm rail), double hook extended (Ø32 / Ø19 mm), hook with support (Ø32 mm + 6 mm zip tie), vertical attachment 20 mm and 25 mm, wall mount with safety lock.
- UMS V1 socket (copied from "3D files/STLs/Front parts/Pulse oximeter holder.stl", read 2026-12-11): block 44 × 4 mm with R2.83 fillets to the back face; dovetail slot 35 mm at the floor, 27 mm at the mouth, 4 mm deep, 45° flanks, open at the bottom; 45° block underside from 38 mm (back face) to 34 mm (mouth) below the top; 45° closing ramp from 6 mm (slot floor) to 2 mm (mouth) below the top; detent dimple 0.8 mm deep at 33 mm below the top; the block's outer top edge sharp — the catch of the wall mount's safety lock rests on it, 1.4 mm on the flat top, 0.3 mm above it.
![safety lock of the wall mount on the V3 socket](img/pulse_oximeter_holder_closeup_socket.png)
#### Compatible accessories
- None needed. Hook with support: a 6 mm zip tie, as in UMS V1.

### Tolerance to misalignment
The device stands loose in the pocket (as V2): 16 mm free in width and 12 mm in depth for the Rad-5, 18 / 23 mm for the Rad-G. The socket fit is that of UMS V1. Each back part was placed as installed — bump in the dimple, plate against the block's outer face (the wall mount's STL lies 31 mm away in the repository's frame and is placed this way too):

| Back part (UMS V1 STL) | Volume shared with UMS V1 / with V3 |
|---|---|
| Single hook, double hook extended, hook with support — with their built-in supports | 60.49 / 60.47 mm³ — the support under the tongue, removed after printing |
| Wall mount with safety lock — with its built-in support | 45.68 / 45.68 mm³ — the support under the lock's catch, removed after printing |
| Vertical attachment 20 mm, 25 mm | 0.024 / 0.000 mm³ |
| The four "no support" versions | hooks 0.007 / 0.000 mm³; wall mount 0.000 / 0.000 mm³ |
| Wall mount's safety lock | catch rests 1.4 mm on the flat top of both, 0.29–0.33 mm above it |

### Parameters (Customizer)
| Parameter | Default | Range | What it changes | Confirmed by test print |
|---|---|---|---|---|
| part | holder | holder · coupon_socket · all | holder, socket test piece, both on one plate | — |
| pocket_w | 92 | 80–110 | pocket width inside | no |
| pocket_d | 48 | 36–60 | pocket depth inside | no |
| pocket_h | 120 | 100–140 | pocket height above the floor bars | no |
| corner_r | 5 | 3–8 | inside corner radius | no |
| wall_t | 4 | 3–6 | wall thickness; the full round on the opening edges is half of it | no |
| bar_n | 4 | 3–6 | number of floor bars | no |
| bar_w | 6 | 4–10 | floor bar width | no |
| floor_t | 4 | 2–5 | floor bar height | no |
| lip_h | 21 | 20–40 | front lip height above the bars | no |
| dip_w | 68 | 0–76 | width of the dip in the lip (0 = none) | no |
| dip_h | 10 | 5–11 | lip height in the dip | no |
| notch_y | 30.7 | 18–38 | how far back the side cut-outs reach | no |
| return_z | 88 | 70–96 | height of the 45° underside at the front corners | no |
| window_w | 62 | 48–70 | front window between the top returns | no |
| ghost | rad5 | rad5 · radg · none | preview stand-in only | — |
Adaptations with a console NOTE instead of a stop: window_w and dip_w are reduced to stay on the front straight; notch_y is reduced to stay on the side walls; return_z is lowered when the 45° line would reach the top. Invalid combinations stop with a message that names the slider to change. The socket has no size setting: it is the UMS V1 socket.

### Manufacturing Instructions
#### 3D printing optimization
- Pre-engineered: printed standing on its floor bars, as UMS V1; 0.4 mm bottom chamfer; every overhang ≤ 45° (the copied UMS dimple excepted, as in UMS V1); no bridges, no islands; the slot prints open at the bottom with its 45° ramp. Print as provided: no supports, no brim, do not re-orient.
- Parts: `stl/pulse_oximeter_holder_holder_v3.0.stl` (holder), `stl/pulse_oximeter_holder_socket_coupon_v3.0.stl` (socket test piece), `stl/pulse_oximeter_holder_plate_v3.0.stl` (both on one plate — only once the test piece has fitted on that printer).
#### Material and color
- PETG only, white, natural or a light colour so soiling and surface imperfections are visible (UMS V1 rule). Do not substitute other materials.
#### Hardware and other materials
| Part | Qty | From (kit / local) | Alternatives if not available | Where it can be taken from |
|---|---|---|---|---|
| none | — | — | — | — |
#### 3D Printer
- Any FDM 3D printer; reference: the MSF kit printer — Prusa CORE One (basic kit since October 2026) or Original Prusa MK4S, 0.4 mm nozzle; the plate (168 × 60 × 124 mm) fits either.
#### Slicer settings
- Expected to work with the printer's default profile (0.2 mm layers, 2 perimeters, 15 % infill — by analysis, the first print confirms it); UMS V1 recommends 4 perimeters, which adds weight and time to the figures below. No supports, no brim; PETG print sheet, no glue.
- Slicer dry run at the default profile (PrusaSlicer 2.7, "Original Prusa MK4 Input Shaper 0.4 nozzle", "0.20mm SPEED", Prusament PETG @PG; that version has no CORE One profile): holder 68.90 g, 2 h 35 min; socket test piece 11.39 g, 41 min; plate 80.50 g, 3 h 02 min; no slicer warnings (`docs/verification/export/*_slice.json`, EXPORT_LOG.txt — last run).
#### Post processing instructions
- Clean stringing; deburr the edges at the bed; no brim to remove.
#### Assembly instructions
1. Choose the place: away from the patient's head, cots and walkways (falling-equipment hazard).
2. Print the socket test piece; slide it onto the site's UMS back part: slides on easily, clicks into the detent, holds without rattle (on the wall mount the safety lock snaps over it). Too tight or too loose: the printer's dimensions are off — check its calibration and print it again; if it still does not fit, ask the 3D printing advisor.
3. Print the holder; clean it.
4. Fix the back part; slide the holder down onto it until it clicks (on the wall mount, the safety lock snaps over its top).
5. Lower the device in, display to the front; never drop it in.
6. Release: lift the holder straight up; on the wall mount, first push the lock's tab above the holder towards the wall.
#### QC procedures
- Visual inspection: smooth surfaces, no stringing, no misaligned or open layers, floor bars complete, full rounds clean.
- Dimensional validation (calipers): pocket 92 × 48 mm (± 0.5); floor gaps 13.6 mm (± 0.5); slot mouth 27.0 mm and slot floor width 35.0 mm (± 0.2).
- Tolerance inspection: the holder slides onto the back part easily, clicks into the detent, holds firmly, no rattle; the device goes in and out without forcing.
- Safety validation: Biomed and IPC advisors before use.
- Test before use (performed by the producing site, result to the approvers): socket test piece on the site's back part — slides on, clicks, no rattle; holder on the back part — 10 slide-on / lift-off cycles, still clicks, no rattle; on the wall mount — the safety lock snaps over the holder's top and stops it lifting off; device in and out 10 times without forcing; wiped with the site's agent — no residue in corners or gaps; no sharp edges; first holder from a printer only, never installed afterwards (kept as the site's reference sample) — a rigid dummy of the device's size weighted to 0.32 kg (for example a wooden block with kit bolts taped to it — not the device) dropped from 30 mm onto the floor bars 3 times — no whitening, no cracks (the T24 drop case, rigid device, margin 1.4). Pass: all of these.
- Follow-up after installation, each visit validated by the 3D printing advisor (plus the UMS weekly check: cracks, cleanliness, detent):
| When | What to check | Date | Result | Checked by | Validated by (3D printing advisor) |
|---|---|---|---|---|---|
| Installation day | fit, function, stability, no sharp edges, cleaned | | | | |
| + 2 weeks | cracks, whitened areas, layers opening, loosening, cleanliness, still used as intended | | | | |
| + 1 month | same + wear at the floor bars and the socket, detent clicks, wall mount's lock holds | | | | |
| + 3 months | same + decision: keep / reprint / redesign | | | | |
| + 6 months, + 12 months, then every 6 months | same | | | | |

## FUNCTION
### Detailed description
The device stands on four floor bars (6 × 4 mm, front to back, gaps 13.6 mm from wall to wall) and leans on the back wall. A 21 mm front lip (10 mm in the 68 mm dip) and two top returns either side of a 62 mm window stop it tipping forward; side cut-outs let a hand grip it. The holder hangs from a UMS V1 socket on its back and slides onto any UMS V1 back part, where the detent dimple clicks over the back part's bump. Liquid on any wall runs off through the floor gaps; a cloth pushed down the pocket comes out underneath.

Construction: one continuous body — a ring of 4 mm walls with concentric corners (inside R5, outside R9); the opening (window, dip and side cut-outs) is one outline on the unrolled wall, grown by a full-round profile across the wall and mapped round the corners, so every opening edge is one continuous full round R2; one 0.8 mm top chamfer runs round the whole top outline (rim, window ends, the socket block's sides) except the socket's outer top edge, which stays sharp as in UMS V1; 0.4 mm bottom chamfer; no minkowski or 3D hull.

### Structural review (T24) — done before the design review
Skin model for 2 perimeters / 15 % infill: bar 6 × 4 mm with 0.9 mm perimeters each side and solid top (1.0 mm) and bottom (0.8 mm) layers, core counted as void: I_eff 28.3 mm⁴, W_eff 14.1 mm³; PETG E ≈ 2000 MPa, in-plane strength ≈ 45 MPa (lower end).
| Load case (§5.5) | Value and where it acts | Path through the part · layer direction there | Thinnest loaded section | Hand estimate (inputs → force or stress) | Margin | Result |
|---|---|---|---|---|---|---|
| Weight of the held item | 0.32 kg on the floor bars | bars (fixed at the lip and the back wall) → walls → socket · bars lie on the bed: bending along the layers | floor bar 6 × 4 mm over 48 mm | 3.1 N on 3 bars, M = F·L/8 → 0.44 MPa | 100 | pass |
| Hand press on one bar (cleaning, pushing the device) | 20 N at mid-span | as above | floor bar | M = 120 N·mm → 8.5 MPa | 5.3 | pass |
| Misuse the shape invites — device dropped in | 0.32 kg from 30 mm | bars, along the layers | floor bars | rubber boot (≈ 50 N/mm) in series with 3 bars (98 N/mm each): peak 90 N → 12.7 MPa; rigid device: 236 N → 33 MPa | 3.5 (boot) · 1.4 (rigid) | pass with the instruction "lower the device in"; 50 mm drop: 2.7 / 1.0 |
| Sideways push on the held item | 50 N forward at the top of the device (158 mm above the floor) | device pivots on its front bottom edge; the top returns (Z 105–124) react · returns are vertical plates bending about vertical axes: in the layer plane | return root at the corner, 32 × 4 mm | reaction 50 × 158 / 112 ≈ 70 N, 35 N per return at ≈ 12 mm from the corner → 420 N·mm / 85 mm³ → 5 MPa | 9 | pass |
| Misuse — pulling a return outward | 50 N at its top | return in the layer plane | return root | 600 N·mm / 85 mm³ → 7 MPa | 6 | pass |
| Hanging on the socket | holder + device ≈ 0.4 kg; 50 N pull down on the holder | ramp → block cap → back wall · the back wall is pulled across the layers (as UMS V1) | back wall 92 × 4 mm under the socket | 50 N / 368 mm² → 0.14 MPa against a layer bond of ≈ 20 MPa | > 100 | pass (socket identical to UMS V1) |
| Tipping (free-standing items) | not applicable — hanging item | — | — | — | — | — |
| Steady pull on a gravity lock | not applicable — no lock other than the UMS detent and the wall mount's lock (UMS V1 parts, unchanged) | — | — | — | — | — |
| Spring energy / bolt preload | not applicable | — | — | — | — | — |
- Fastener pattern: no fasteners.
- Sections of the load-bearing zone: ![across the bars](img/pulse_oximeter_holder_section_y24.png) ![along a bar](img/pulse_oximeter_holder_section_x36.png)
- Hold limit (estimated, not tested): one device up to 0.35 kg, lowered in by hand; working limit of one floor bar 35 N at mid-span (≤ ⅓ of the estimated failure load of about 106 N). No load rating is published for the UMS V1 joint.
- These estimates cover the cases in the table at the default parameters, version 3.0; the physical tests of the QC section are to confirm them.

### Additional notes
- Unverified values: none in the geometry; every fit and strength value above is unconfirmed until the socket test piece and the first article are printed.
- Deviations from the design rules and why:
  - Copied UMS detent dimple: 88 ceiling facets, 0.54 mm² in total, none larger than 0.01 mm², reach up to 67.5° from vertical — as in UMS V1, whose dimple has 0.69 mm² up to 65.3°; recorded, not changed (docs/verification/export/dimple_overhang.txt).
  - Socket block: its side top edges carry the 0.8 mm top chamfer (UMS V1: smaller or sharp); its outer top edge stays sharp, as UMS V1, because the wall mount's safety lock catches there. In the design shown at the review this edge was chamfered too, which left the catch 0.66 mm on the flat top instead of 1.4 mm; found by the corrected clash test before release and fixed.
  - Slot floor 0.014 mm deeper, and the block fillets set 0.05 mm into the back face so the block is 0.054 mm narrower in the fillet zone — boolean hygiene (no cutter face on the wall face, no tangent arcs); slot widths, ramp and underside identical (T18).
  - Detent dimple: a ball R1.287 centred 0.4 mm outside the back face, cut flat 0.8 mm deep, fitted to contain every vertex of the reference dimple; its opening is 0.06–0.08 mm longer than the reference's, so no back part's bump meets more material than in UMS V1.
  - The 45° underside steepens to 52° (unrolled) where it passes the two front corners: on the outside of the curved wall, 45° unrolled printed at up to 47°.
  - The lip top is a full round (curved): the only top surface that is not flat; it is 4 mm wide.
- Tapers and clearance directions: none (the device is loose; the socket as UMS V1).

### Cleaning and disinfection / sterilization procedures
- Agents: Surfanios, bleach 1:10 or ethanol 70 % (the UMS V1 list) or IPA; follow the facility's IPC guidelines; wipe in place or slide the holder off its back part; push the cloth down through the floor gaps.
- Openings and their purpose: front window (see the device, reach in to wipe) · dip in the lip (as V2, shows the bottom of the device's front) · side cut-outs (grip the device, wipe access) · floor gaps (drainage and wipe-through) · slot at the back (UMS socket with detent dimple). Flat floor-bar tops, flush joins, inside corners R5, nothing standing out of the outline, no text or recesses.
- Do not use autoclave.

### Packaging and storing instructions
- Sealable zip-lock bags; room temperature; no direct sunlight or humidity.

### Related links, standards, safety considerations
- No text or embossed symbols on the part; identification on packaging and in the logbook.
- Warnings: not a patient-support device · do not autoclave · mount only the listed devices · lower the device in, do not drop it in · replace a part at the first crack, whitened area, opening layer or brittle feel · falling-equipment hazard — mount away from the patient's head, cots and walkways.
- UMS V1: https://github.com/MSF3Dprinting/Universal-Mounting-System · MSF models: Printables @3Dprintingforall.

### Spaulding Classification (IPC)
- Non-critical (environmental surface, no patient contact) — to be confirmed by the IPC advisor.

### Risk assessment (UMS — critical items)
| # | Hazard / failure point | Foreseeable harm | Likelihood | Severity | Mitigation (designed-in / procedural) |
|---|---|---|---|---|---|
| R1 | Holder or socket fails under load | device falls; damage, injury below | Low | Med | socket identical to UMS V1; floor bars: 30 mm drop margin 3.5 with a rubber boot, 1.4 for a rigid device; QC, weekly check; mount away from the patient's head |
| R2 | A floor bar cracks (device dropped in) | device drops ≤ 4 mm onto the other bars | Low–Med | Low | 4 mm bars; "lower it in"; follow-up checks; reprint |
| R3 | Small item put in the pocket | falls through the 13.6 mm gaps onto the bed or floor | Med | Low | README "not for small loose items" |
| R4 | Contaminated surfaces | cross-contamination | Med if not cleaned | Med–High | open floor, full-round edges, flat tops, no recesses, light PETG, approved agents, slide-off for cleaning, IPC approval |
| R5 | Print defect (layers, under-extrusion) | weakened part fails later | Med (printer) | Med | standard profile carries the loads; QC; light colour shows defects |
| R6 | PETG ageing | brittle socket or bars | Med over time | Med | weekly check, follow-up, reprint |
| R7 | Socket off size, wrong or worn back part, wall mount's lock not engaged | holder falls off | Low | Med | socket test piece on the site's back part; calibration before reprinting; rattle check; lock checked at the follow-ups |
| R8 | Misuse as a handle or grab bar | fracture, fall | Low–Med | High | out-of-scope statement, staff briefing |
| R9 | Autoclaving | deformed, weakened part back in service | Low | Med | "do not autoclave" |

## VERIFICATION (from the build)
All checks below ran on the final geometry (exports of 2026-12-11 13:32 and 14:05 UTC in EXPORT_LOG.txt — the second after text-only changes, its STLs identical to the first).
| Test | Result | Evidence |
|---|---|---|
| Render at defaults + sweep + random probe (T1–T3) | 342 cases (every slider at its ends and inside, every menu value, all of these per part, 60 random combinations), each checked: 314 PASS, 27 GUARD — all in the random probe, each an invalid combination stopped with its message; no slider, menu or checkbox stopped by a guard. 1 FAIL flag, explained: random_19's section 0.2 mm below the crest of the lip's full round reads 1.48 mm; the wall there is 3.0 mm and the widths follow the round (random_19_full_round_check.txt). Warnings in random cases: random_25 and random_57 (136–138 mm tall) slender bed contact — brim ears advised at those extremes; random_46 one zero-area face. NO EFFECT explained: ghost is preview only; the socket test piece carries only the socket, so only pocket_w, pocket_d and wall_t change it | docs/verification/export/sweep_report_2026-12-11.txt, sw1–sw5 |
| Watertight, bodies, size, print position (T4–T6) | holder: watertight, 1 body, 0 voids, 0 zero-area faces, 100 × 60 × 124 mm, 16 932 triangles, 97 674 mm³, 0.85 MB, bed contact 33.6 %; socket test piece: 1 body, 60 × 22 × 45 mm, 2 228 triangles, bed contact 78.3 %; plate: 2 bodies, 168 × 60 × 124 mm, 19 160 triangles (its sections show 2 pieces: the two parts, expected) | docs/verification/export/*.check.json |
| Overhangs, bridges, ledges, islands (T7–T8, two passes) | worst 45.0° (block underside); second pass at 0.02 mm² PASS; bridges none; islands none | docs/verification/export/*.check.json, *.log |
| Sections and walls (T19) | 51 sections: 2.98 mm in the top 0.3 mm (where the inner and outer top chamfers meet), 3.32 mm at the UMS dimple, 3.71 mm through the full round of the lip in the dip (Z 12.8), 3.8 mm in the bottom chamfer (Z 0.3), ≥ 3.9 mm elsewhere; no classified zones | docs/verification/export/holder.check.json |
| Interface identity (T18) | slot width at 5 depths, ramp and block underside 0.000 mm; slot floor −0.014 mm; fillet zone −0.054 mm; dimple centre and depth 0.000 mm, opening +0.06 to +0.08 mm; plan sections ≤ 0.061 mm (0.32–0.80 mm²: fillets and slot floor); side sections: x = 26 and 66 identical, through the slot 0.44 mm² (the 0.014 mm deeper slot floor), at x = 46 also the dimple (0.057 mm) | docs/verification/t18_ums_socket_identity.json, t18_ums_socket_check.py |
| Clash with UMS V1 back parts, safety lock (T20) | all 10 back-part files, placed as installed: shared volume with V3 ≤ with UMS V1 (table under FIT); wall mount's safety lock: catch 1.4 mm on the flat top, as UMS V1 | same JSON; img/pulse_oximeter_holder_closeup_socket.png |
| Slicer dry run (T15) | holder 68.90 g, 2 h 35 min; test piece 11.39 g, 41 min; plate 80.50 g, 3 h 02 min; no slicer warnings | docs/verification/export/*_slice.json |
| Customizer file: exact five-line header, identical geometry (T22) | PASS — header as required, no `// @` line in the working file; holder same geometry (16 932 triangles, 97 674.07 mm³, re-triangulated within 0.000005 mm), test piece and plate identical | docs/verification/export/customizer_check.txt |
| Customizer widgets (T25) | PASS on both files (16 parameters) | docs/verification/export/customizer_check.txt |
| All-parts plate (T26) | PASS, 2 bodies, fits the kit printer's bed; no assembled view (one printed component; the installed view is the context render) | plate.check.json |
| Structural review (T24) | done, table above | this file |
| Fresh reader | two passes by a separate reader before release. First: 16 findings — documents out of step, wording left over from the design chat, figures that did not match their evidence, the clash test's placement of the wall mount — fixed; the corrected clash test found the safety-lock catch, fixed in the geometry and every check run again. Second, on the revised documents: every figure matched its evidence; 10 findings (drop test on a sample never installed, lock check before use, wording) — fixed | — |
| Not verified | physical print, socket fit on the site's printer and back parts, the wall mount's lock on a print, first article with the device, drop and load tests, cleaning trial | — |

## ATTACHMENTS
- Files in the package: pulse_oximeter_holder.scad (working file), pulse_oximeter_holder_customizer.scad, pulse_oximeter_holder_context.scad, common.scad, helpers.scad, variants.txt, STLs (holder, socket test piece, plate), renders and section drawings (img/), tools/, brief/, ref/ (UMS V1 pulse oximeter holder STL — the T18 reference — and the UMS V1 single hook without support for the context render, both from MSF3Dprinting/Universal-Mounting-System), docs/verification/ (export logs, check files, sweep report, T18 script and record, Customizer checks) and docs/LESSONS_LEARNED_pulse_oximeter_holder.md — none of them containing personal data.
- Designed by Claude (Anthropic) using the MSF 3D printing design skill v1.5.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability; exporter OpenSCAD 2025.07.18 (Manifold) — recorded in docs/verification/export/EXPORT_LOG.txt.

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.5.0, for the 3D Printing Advisor, MSF 3D Printing for All | 2026-12-11 |
| Product approved by (Biomed) | | |
| Product approved by (IPC) | | |
| Product tested by | | |

## VERSION HISTORY
| Version | Date modified | Modified by | Changes |
|---|---|---|---|
| 1 | July 2026 | MSF3Dprinting (UMS V1) | "Pulse oximeter holder" front part F3 of the Universal Mounting System V1 |
| 2 | 2026 | requester | floor-to-wall chamfers replaced by fillets; no bottom and no top chamfer; otherwise as UMS V1 |
| 3.0 | 2026-12-11 | Claude, msf-3dp-design skill v1.5.0 | open grille floor (4 bars 6 × 4 mm, 13.6 mm gaps); flat-bottomed side cut-outs and 45° tops (52° round the corners); full-round R2 on every opening edge; 4 mm walls all round (front was 2 mm), concentric corners R5 / R9; continuous 0.8 mm top chamfer (the socket's outer top edge sharp, for the wall mount's safety lock) and 0.4 mm bottom chamfer; socket copied and verified; socket test piece; parametric Customizer file. Concept options not chosen by the requester: flat floor with 5 slots; flat floor with 4 corner drains. No concept was rejected. |
