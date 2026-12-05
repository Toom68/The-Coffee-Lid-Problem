# Onshape import package — candidate v01

This package contains ISO 10303-21 AP214 STEP files exported in millimetres.

Recommended import order:

1. Import `assembly_closed.step` to inspect the assembled concept.
2. Import `assembly_open.step` or `assembly_exploded.step` to inspect the valve states/part spacing.
3. Import individual part STEP files if you need editable separated solids or cleaner part Studios.

Onshape import notes:

- In Onshape, choose **Import**, select this zip or an individual `.step` file, and keep units as millimetres.
- `reference_cup_placeholder_not_measured.step` is not a measured McCafé cup; it is only a provisional visual/fit placeholder.
- This CAD is a prototype concept. It is not validated for hot coffee, food contact, spill resistance, or actual McCafé rim fit.
- Source parameters are in `design/parameters.json`; the generator is `scripts/build_cad.py`.
