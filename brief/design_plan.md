# Design plan — Pulse oximeter holder V3 (UMS V1 front part)

Confirmed on 2026-12-11 by the 3D Printing Advisor (Request Summary and concept card, one click). One item family in this conversation; the user clicks were the questionnaire, the confirmation and the design review.

| # | Sub-task | Output (file / picture / check result) | Check |
|---|---|---|---|
| 1 | Read V2 and the UMS V1 reference; extract the socket | analysis of V2 vs UMS V1 (mesh difference); socket values from STL sections | values hard-coded in [Hidden] with source and date |
| 2 | Model the working file: holder, socket test piece (coupon), part menu (holder, coupon, all) | pulse_oximeter_holder.scad | lint_customizer.py (T25) |
| 3 | Automated checks | sweep report (5 chunks merged, 165 cases), check_stl with sections auto, two overhang passes | 0 FAIL; no specks at defaults |
| 4 | Interface identity and back parts | T18 sections and fit dimensions vs the UMS V1 STL; overlap with all 6 back parts (with and without built-in supports) | widths, ramp, underside 0.000 mm; overlap ≤ UMS V1 |
| 5 | Structural review | load table, hand estimates, section drawings | every load along the layers (T24); bars raised to 4 mm |
| 6 | Design review — user click | overview (V2 / V3 / installed), sections and close-ups | "looks right — make the files" |
| 7 | Build pass | customizer file (exact header), export.sh release, README, DATASHEET, zip | T1–T27 table |
| 8 | Socket test piece and first-article feedback — user click | confirmed-values table, v3.1 if needed | values confirmed by print |

Rules: building ahead of a physical result is allowed, releasing is not; a change at the design review costs a model edit, never a documentation rewrite.
