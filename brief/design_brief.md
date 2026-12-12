# Design brief — Pulse oximeter holder V3 (UMS V1 front part)

**Request:** no request number · 3D Printing Advisor, MSF "3D Printing for All" · 2026-12-11 · Brief version 3.0
**Written against:** msf-3dp-design skill v1.5.0 · **Personal data:** none (the only upload was an STL of the part)

## 1. Item
- Purpose (one line): hold a Masimo handheld pulse oximeter upright, hanging from any UMS V1 back part, with better IPC than V2.
- Area of use and users: hospital wards (bed rails, trolleys, poles, walls); nurses and clinicians put the device in and take it out; cleaners and IPC staff wipe the holder.
- Criticality (§4): draft for review (§4.2) — a UMS V1 item; Biomed + IPC sign-off before use. Not in a §4.1 category (no patient contact, no gas or fluid path); the failure consequence is a falling device (see §9).
- Existing designs found (§3.1): UMS V1 repository (MSF3Dprinting/Universal-Mounting-System; its LICENSE file read for the Customizer header) — front part F3 "Pulse oximeter holder" (STL, STEP, 3MF plate) and the six back parts. The uploaded V2 equals the UMS V1 F3 geometry except: fillets instead of the floor-wall chamfers, no bottom chamfer, no top chamfer (compared by mesh difference).
- How it is done today, and what goes wrong (requester's words): "Redesign this pulseoximeter holder. Improve IPC measures to include drainage and make the surface easily cleanable. Kepp compatibility with UMS".
- Printer: the MSF kit printer — Prusa CORE One in the basic kit since October 2026 (before: Original Prusa MK4S, the skill's default), one toolhead; the part is 100 × 60 × 124 mm, one piece, and the plate 168 × 60 × 124 mm fits either bed.

## 2. Concept (confirmed with the concept card, §3.3)
- Principle: the device stands on an open grille floor and leans on the back wall; the lip and two top returns stop it tipping forward; the holder hangs from the copied UMS V1 socket.
- Three numbers: weight on the bars 0.44 MPa (0.32 kg on 3 bars) · a 20 N press on one bar 8.5 MPa against about 45 MPa · a hard knock cracks one bar first and the device still stands on the others; the socket is unchanged.
- What the answers exclude: anything narrower than 13.6 mm dropped into the pocket falls through the floor.
- Rejected concepts: none.
- Design drivers:
| Requester said | Driver for the design |
|---|---|
| "include drainage" | open grille floor, gaps wall to wall (the user chose option A of three: grille · 5 slots · 4 corner drains) |
| "make the surface easily cleanable" | flat bottoms (no sloped tops), 45° tops, full-round opening edges, continuous top chamfer, inside corners R5, nothing standing out |
| "Kepp compatibility with UMS" | socket copied from the UMS V1 STL and verified against it (T18) and against all six back parts, including the catch of the wall mount's safety lock on the socket's outer top edge |
- Reference supplied: the V2 STL. The requester chose, by click: grille floor; wiped cleaning (UMS standard); keep the V2 pocket 92 × 48; keep the openings, reshaped.

## 3. Design assumptions
- Function: store the device upright between uses, visible, removable by lifting it out.
- Loads: device 0.32 kg (Rad-5 / 5v; Rad-G 0.27 kg) on the floor bars (bars lie on the bed: bending along the layers); walls carry it to the socket (vertical walls: in the layer plane); the hanging load pulls the back wall across the layers at about 0.01 MPa (as UMS V1).
- Load cases for T24: weight · 20 N hand press on one bar · device dropped 30 / 50 mm · 50 N sideways push on the top of the device · pull on a return · hanging on the socket.
- Cleaned between patients? Wiped in place or slid off the back part; no lock other than the UMS V1 detent and, on the wall mount, the UMS V1 safety lock (both unchanged).
- Where it is fixed: any UMS V1 back part (single hook Ø25, double hook extended Ø32 / Ø19, hook with support, vertical attachments 20 / 25 mm, wall mount with safety lock).
- Mating part: the device is rigid (Rad-G) or in a rubber boot (Rad-5); nothing enters a lumen.
- Fit: device loose in the pocket (as V2); UMS socket identical to V1.
- Hardware: none.
- Materials: PETG only, in white, natural or a light colour (UMS V1 rule).
- Environment: indoor ward, room temperature; Surfanios, bleach 1:10, ethanol 70 % (UMS V1 list) or IPA; never autoclaved.
- Print orientation: standing on its floor bars, as UMS V1 — the slot prints open at the bottom, every overhang ≤ 45°.
- Components: holder; socket test piece; part menu with both and the plate (`all`). No assembled view (one printed component); the installed view is the context scene.

## 4. Shape and size
- Overall: 100 × 60 × 124 mm.
- Features: pocket 92 × 48 × 120 (inside corners R5); 4 mm walls all round with concentric corners (outside R9); 4 floor bars 6 × 4 mm front to back with R2 fillets at the walls, gaps 13.6 mm wall to wall; front lip 21 mm with a 68 mm wide dip to 10 mm; side cut-outs reaching 30.7 mm back, flat bottom, vertical back edge, 45° top (52° round the front corners); front window 62 mm between the top returns; every opening edge a full round R2; 0.8 mm top chamfer (the socket's outer top edge sharp, as UMS V1), 0.4 mm bottom chamfer; UMS V1 socket block on the back face.

## 5. Parameters the user can change
| Parameter | Default | Slider range or menu values | What it changes |
|---|---|---|---|
| part | holder | holder · coupon_socket · all | what is exported |
| pocket_w / pocket_d / pocket_h | 92 / 48 / 120 | 80–110 / 36–60 / 100–140 | pocket size |
| corner_r | 5 | 3–8 | inside corner radius |
| wall_t | 4 | 3–6 | wall thickness (full round = half of it) |
| bar_n / bar_w / floor_t | 4 / 6 / 4 | 3–6 / 4–10 / 2–5 | floor bars |
| lip_h / dip_w / dip_h | 21 / 68 / 10 | 20–40 / 0–76 / 5–11 | front lip and dip |
| notch_y / return_z / window_w | 30.7 / 88 / 62 | 18–38 / 70–96 / 48–70 | side cut-outs, returns, window |
| ghost | rad5 | rad5 · radg · none | preview stand-in only |

## 6. Changed from the request
| Request said | Reading taken / change made | Constraint that forced it |
|---|---|---|
| "Keep compatibility with UMS" | socket copied exactly; the block's side top edges get the holder's 0.8 mm chamfer, its outer top edge stays sharp as UMS V1 | one continuous top chamfer (R7) — except where the wall mount's safety lock catches: with the chamfer its catch rested 0.66 mm on the flat top instead of 1.4 mm (found by the corrected clash test at the build pass, before release) |
| (V2 front wall 2 mm) | 4 mm, like the other walls | robustness of the lip and returns; concentric corners |
| (concept: bars 3 mm high) | 4 mm high, holder 124 mm tall | 30 mm drop: margin 3.5 instead of 2.3 with the rubber boot; a rigid device stays at 1.4 (T24) |
| (concept: 45° line) | 52° where it passes the front corners | the outside of a curved wall is longer than its mid-line: 45° there printed at up to 47° |

## 7. Defaults relied on
- PETG, light colour; the MSF kit printer (CORE One, or MK4S); wiped cleaning; device Rad-5 / Rad-G (data sheets); pocket as V2.

## 8. Flags and approval
- Flags (§4.3): disinfection (IPC advisor); falling-equipment hazard.
- Approval: Biomed + IPC.

## 9. Failure consequence and test before use
- If it fails: the holder or the device drops from the rail height (about 0.5–1 m) — a 0.3 kg device onto the floor, or onto a patient if mounted above one; a cracked floor bar leaves the device on the other bars.
- Test before use: socket test piece on the site's back part — slides on, clicks into the detent, no rattle; holder on the back part — 10 slide-on / lift-off cycles, still clicks, no rattle; on the wall mount — the safety lock snaps over the holder's top and stops it lifting off; device in and out 10 times; wiped with the site's agent, no residue in corners or gaps; no sharp edges; first holder from a printer only, never installed afterwards — a rigid 0.32 kg dummy of the device's size (not the device) dropped from 30 mm onto the floor bars 3 times — no whitening or cracks.
- Hold limit (estimated, not tested): one device of up to 0.35 kg, lowered in by hand; working limit of one bar 35 N (estimated failure about 106 N).

## 10. Open questions
- The MSF customizer catalogue tab: "Universal Mounting System" used — change if the catalogue uses another tab for UMS items.
