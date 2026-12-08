# Kitchen wood support

Support for a round wooden bar. The bar rests on the curved end and the piece is fixed with a screw, with its head hidden inside the piece.

I use them in the kitchen shelves, so the jars do not fall:

<img src="./../media/16_kitchen_wood_support.jpg" alt="Support with its bar" width="292"/> <img src="./../media/16_kitchen_wood_support_scad.png" alt="View openscad" width="336"/>

The main parameters in `wood_support.scad` are:

- `wood_diam`: diameter of the bar, with the tolerance already added (19.8 mm).
- `support_height`: distance from the base to the center of the bar.
- `screw_diam` and `screw_head_diam`: size of the screw.

Each bar of my kitchen needed a different height, from 35 to 100 mm. `export.sh` exports all of them to `stl_output`. Two pieces of each are needed, the list is in the comments of `support_height`.
