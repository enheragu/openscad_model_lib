# Filamend Dry Box Accesories


These are just some accesories that go with [thing 4682691](https://www.thingiverse.com/thing:4682691). 
Changes to a different way of fixing the filament spool tube maintaining a similar style in the design.

<img src="./../media/7_filament_dry_box.jpg" alt="Dry box with the printed parts" width=600;/>

The spool tube is held by two pieces, one at each side of the wall of the box, joined with four M3 screws and nuts:

| Inner side, holds the tube | Outer side |
|:----:|:----:|
| <img src="./../media/7_filament_dry_box_inner_scad.png" alt="Inner side" width=350;/> | <img src="./../media/7_filament_dry_box_outer_scad.png" alt="Outer side" width=350;/> |

Choose the piece with `export` in `filament_dry_box.scad`, and whether it has space for the nuts or for the screw heads with `option`. The parameters of both pieces are saved in `filament_dry_box.json` as `tube_holder` and `outer_holder`. The tube of the example is 16 mm wide (`tube_diameter`).
