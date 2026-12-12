# Lessons learned — Pulse oximeter holder for UMS (v3.0)

**Date:** 2026-12-11 · **Workflow / skill version used:** msf-3dp-design v1.5.0 · **Purpose:** what this design taught, and the rule changes it proposes.
**Personal data:** none (the only upload was an STL of the part).

## 1. Original request
> "Redesign this pulseoximeter holder. Improve IPC measures to include drainage and make the surface easily cleanable. Kepp compatibility with UMS"  ·  attachment: pulse_oximeter_holder_V2_UMS.stl (the UMS V1 front part F3 with fillets instead of the floor-wall chamfers and no bottom or top chamfer)

### Conversation trail
| # | User input | What Claude did |
|---|---|---|
| 1 | Request + V2 STL | Read V2 against the UMS V1 repository (mesh difference: V2 = UMS V1 F3 with fillets, no bottom/top chamfers); problem picture (closed 92 × 48 floor 120 mm deep, 16° sloped cut-out bottom, 55° overhang) with three floor options; picker: floor · cleaning · pocket · openings |
| 2 | Picker: grille floor · wiped · keep the V2 pocket · keep the openings, reshaped | Request Summary + concept card (front, side, top views, edge sections, numbers) |
| 3 | "Yes" | Model: unrolled-wall opening cutter with a full-round profile, socket copied from the UMS STL, grille floor; checks, sweep, T18, back-part clash, T24; bars raised 3 → 4 mm (drop margin); 45° line steepened round the corners (47° found by the second overhang pass) |
| 4 | Design review: "Looks right — make the files" | Build pass: Customizer file, export, README, DATASHEET; fresh reader (16 findings); corrected clash test → socket's outer top edge made sharp for the wall mount's safety lock; export, sweep, T18 and Customizer checks run again; second fresh reader; zip |

### Requester feedback (verbatim)
| # | Round / version | What the requester said (verbatim) | Topic | What it changed |
|---|---|---|---|---|
| 1 | request | "Improve IPC measures to include drainage and make the surface easily cleanable" | cleaning | grille floor; flat / 45° openings; full rounds; continuous chamfers |
| 2 | request | "Kepp compatibility with UMS" | concept | socket copied and checked against all six back parts, including the wall mount's safety lock |

## 2. Outcome in numbers
| Item | Value |
|---|---|
| Question rounds before the Request Summary | 1 picker round (4 questions) with one picture |
| Concepts built / rejected (and why) | 1 built, 0 rejected (two floor options not chosen: 5 slots, 4 corner drains) |
| Design review rounds before the files | 1 — then one geometry change after the review (socket's outer top edge sharp), reported in bold at the hand-off |
| Fresh-reader findings before release | first pass 16, all fixed (one led to a geometry fix); second pass on the revised documents: every figure matched its evidence, 10 findings, all fixed |
| Values confirmed by coupon / first article | not printed yet |
| Concepts that came from the requester | the V2 file; his choices at the picker |
| Worst overhang · bridges · thinnest wall · thinnest loaded section | 45.0° (copied UMS dimple 67.5° on 88 facets < 0.01 mm², as UMS V1) · none · 3.9 mm (2.98 in the top 0.3 mm chamfer zone, 3.7 through a full round) · floor bar 6 × 4 mm |
| Tools used | OpenSCAD 2025.07.18 Manifold (export), 2021.01 (renders); check_stl, sweep (342 cases, every case checked), stl_clean, section_from_stl, render_views, flatten_scad, lint_customizer, export.sh, slicer_dry_run, compare_meshes; t18_ums_socket_check.py (fit dimensions, sections, back parts placed as installed, safety-lock catch) |

## 3. Lessons
### A. Intake and communication
1. An expert's "redesign this" with a file: compare the file with its source first (here a mesh difference against the UMS V1 STL) — it showed what V2 had changed and what it had lost (the bottom chamfer), and made the intake one round.
2. Pictures of the options with their numbers (open area, what stays closed) let the requester decide drainage in one click.
3. Print times differ by filament preset ("Prusament PETG" 3 h 14 min vs "Prusament PETG @PG" 2 h 35 min): the review message quoted the wrong one. Quote the export log only.

### B. Design
1. **A 45° line on a curved wall is not 45° everywhere.** On the outside of a corner the wall is longer than its mid-line (radius ratio (r + t/2) / r), so a line that is 45° on the mid-line prints at up to 47° outside. Steepen it to k = (r + t/2 + 0.2) / r where it passes the corner; the second overhang pass (0.02 mm²) found it, the first did not.
2. **A copied detent must contain the reference's.** "R1.3 sunk 0.8" built as a clean sphere was narrower at depth than the coarse reference facets, and two back parts' bumps met 0.16 mm³ more material than with UMS V1. Fit the smallest ball about the reference centre that contains every reference vertex (+0.01 mm for facets) and cut it flat at the reference depth.
3. **An edge called "not part of the fit" can be a latch's seat.** The 0.8 mm top chamfer on the socket's outer top edge looked cosmetic; the UMS wall mount's safety lock catches on exactly that edge, and the chamfer cut its catch from 1.4 to 0.66 mm. Keep every edge a mating part can touch as the reference has it, and check every mating part's latches, not only its tongue.
4. An open grille floor 120 mm down cleans straight through, but the bars need a drop case: a rigid 0.32 kg device dropped 30 mm gives about 33 MPa in a 6 × 3 bar whatever its height (impact stress follows volume); with a rubber boot the 4 mm bar reaches margin 3.5. Raise the bars and write "lower it in".
5. Uniform walls make every corner concentric, so one mid-line can carry the whole shell — and a 2 mm front wall became 4 mm with a reason (lip and returns take the knocks).

### C. OpenSCAD and tooling
1. **Openings across curved corners as one cutter:** draw the opening once on the unrolled wall (s along the mid-line, z up), grow it at each depth n across the wall by the edge profile (full round: rr − √(rr² − n²), rr = t/2 + 0.05 so it crosses the faces at a small angle), loft over n, map every vertex with P(s, z, n) = M(s) + n·N(s) + z. The edge treatment then runs unbroken round the corners, the lip, the cut-outs and the window.
2. Close such a mapped cutter with radial-ring caps about a star centre, the inner cap just inside the pocket and the outer cap far outside (60 mm): chords of an outer cap close to a convex wall cut through the corners and leave columns of material.
3. Never put a cutter ring exactly on a wall face (n = ±t/2): it gave three 1e-6 mm² triangles. Sample the profile half a step inside the faces.
4. To keep one edge out of a lofted top chamfer, draw that edge of the outline chamfer + 0.05 outside the face: the chamfer plane then passes above it.
5. A test piece's top-chamfer outline must use the corner radius the outline actually got (rect_outline clamps it to t/2 − 0.05): a fixed 1.95 broke the 3 mm wall case.
6. The Customizer lint counts every part value as a component unless it starts with "coupon": an interface test piece is `coupon_socket`, not `socket_test`.

### D. Verification and deliverables
1. T18 with fit dimensions measured by ray casting (slot width at five depths, ramp, underside, dimple chords) separates the fit from deliberate non-fit deviations (fillets, chamfer) better than section areas alone.
2. **Place mating parts as installed before a clash test.** Aligning the UMS back parts on the bump in x and z only left the wall mount 31 mm away in y (its STL is in another frame), and its "0 / 0" looked like a pass. Place each part by its bump and its contact face, seat a part with built-in supports like its "no support" twin, and print the shift used.
3. Check every sweep case (`--check-every 1`): the sparser check had skipped random_19, whose section through a full-round crest reads 1.48 mm on a 3 mm wall. Explain such a flag with a crest table (width against depth below the crest), not by changing the geometry.
4. The fresh reader found what the author could not: lists that drifted apart between README, DATASHEET and brief (test before use, follow-up rows, replace criteria), a chat leftover in the README ("Reply …"), figures cited to a log that did not hold them, a test that dropped the clinical device. Write each shared list once and paste the same text everywhere; put T22/T25 numbers in their own check file; a destructive test before use uses a dummy, never the device, on a first article that is never installed.
5. The MSF basic kit printer is the Prusa CORE One since October 2026; the skill and PrusaSlicer 2.7 still assume the MK4S (no CORE One profile in 2.7).

## 4. Proposed changes (tagged (project) until the owner accepts)
### §6.2 / §7.5 Construction
> (project) Openings that cross curved corners of a shell of uniform wall: one cutter drawn on the unrolled wall, grown by the edge profile per depth, lofted and mapped round the mid-line; radial-ring caps, the outer one far outside; no ring on a face.
### §5.2 Overhang
> (project) A slope drawn on a curved wall is steeper on the inside and flatter on the outside: scale it by (r + t/2) / r where it passes a corner.
### §9.1 UMS
> (project) The UMS V1 dimple is a coarse ball: copy it as the smallest ball containing the reference vertices, cut flat at 0.8 mm. The socket's outer top edge stays sharp: the wall mount's safety lock catches on it (1.4 mm). Clash-test against every back part placed as installed (bump in the dimple, plate on the block's outer face; supported versions placed like their "no support" twins) and measure the lock's catch. Interface coupons are part values starting with "coupon".
### §10.1 T15 / T20 / T22
> (project) Quote grams and hours from the export log only. T20: place the mating part as installed, by its contact faces, and report the shift. T22/T25: write the numbers into a check file.
### §0 / §3.2 / §6 Printer
> (project) MSF basic kit printer: Prusa CORE One since October 2026 (MK4S before); the slicer dry run needs a PrusaSlicer with a CORE One profile (2.9 or later).
### §10 Test before use
> (project) A test before use never risks the clinical device: drop and load tests use a dummy of the same size and mass, on a first article that is kept as the site's reference sample and never installed.

## 5. Line for the lessons-learned register (references/lessons.md)
| Pulse oximeter holder for UMS (v3.0) | compare a supplied file with its source first; unrolled-wall cutter with a full-round profile for openings across corners, caps far out, no ring on a face; 45° on a curved wall → scale by (r + t/2) / r at corners; copied detent = smallest ball containing the reference; an edge a latch can touch is part of the fit (UMS wall mount lock: socket's outer top edge sharp); clash-test parts placed as installed, supported versions like their twins; check every sweep case, explain full-round crests; shared lists written once; tests before use with a dummy; times from the export log only; kit printer CORE One |

## 6. Still open for this design
- Physical print: socket test piece on the site's back parts (including the wall mount's lock); first holder with a Rad-5 and a Rad-G; drop and cleaning trials.
- MSF customizer catalogue tab ("Universal Mounting System" used).
- Readiness levels to be confirmed by the 3D printing advisor; Biomed + IPC approval.
