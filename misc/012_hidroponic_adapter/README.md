# Hydroponic adapters

Adapters to connect a flexible water tube to a 40 mm rigid tube, for a hydroponic system. There are two versions in `hidropoinic_adapters.scad`:

- `inner_adapter()` (blue) has the same external diameter as the tube, so it goes inside any fitting made for that tube.
- `outer_adapter()` (orange) goes around the tube, as a lid.

<img src="./../media/12_hidroponic_adapter_scad.png" alt="Inner and outer adapters, from both sides" width=600;/>

The file generates the inner one. Change the last line to `outer_adapter();` to get the other.

The main parameters are the external diameter of the rigid tube (`ext_diameter`), the diameter of the connector for the flexible one (`water_adapter_diam`) and how much the adapter is inserted (`insertion_length`).
