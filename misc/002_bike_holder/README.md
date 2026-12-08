# Bike handlebar holder

> I have not used this one yet, so it might need some adjustments.

Small cup where the end of a bike handlebar rests. It has a hole in the center to be fixed with a screw.

The outer shape can be a cone (left) or rounded (right), it is chosen with `piece_shape`:

<img src="./../media/2_bike_holder_scad.png" alt="Cone and rounded versions" width=600;/>

The main parameters in `handle_protect.scad` are:

- `handle_diam` and `margin`: diameter of the handlebar (28 mm) and the extra space around it (5 mm).
- `hole_height` and `bottom_height`: depth of the hole and thickness of the base.
- `make_hole`: set it to `false` for a version without the screw hole.
- `screw_metric`, `screw_head_diam`, `screw_head_height` and `head_shape`: size and shape of the screw.
