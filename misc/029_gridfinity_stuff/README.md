# Gridfinity stuff

Gridfinity box with a top that covers part of it. The front is open to take things out, and other Gridfinity boxes can be placed on the top.

<img src="./../media/29_gridfinity_stack.jpg" alt="Some boxes stacked" width="438"/> <img src="./../media/29_gridfinity_drawer.jpg" alt="Boxes in a drawer" width="497"/>

| Simple | With chambers and label |
|:----:|:----:|
| <img src="./../media/29_gridfinity_with_top_scad.png" alt="Simple box" width="288"/> | <img src="./../media/29_gridfinity_with_top_label_scad.png" alt="Box with chambers and label" width="347"/> |
| <img src="./../media/29_gridfinity_with_top.jpg" alt="Printed simple boxes, with zip ties" width="382"/> | <img src="./../media/29_gridfinity_with_top_label.jpg" alt="Printed boxes with label, with jumper wires" width="283"/> |

The main parameters in `gridfinity_with_top.scad` are:

- `width`, `depth` and `height`: size of the box, in Gridfinity units (42 mm, and 7 mm for the height).
- `top_overture_depth`: depth of the front opening, in units too.
- `vertical_chambers`: number of compartments.
- `frontal_chamfer`: cuts the upper front edge to make the access easier.
- `add_label` and `label_text`: adds a label behind the opening. Use one text, or one for each chamber separated by `;`, as in `M-M;M-F;F-F`.

`export_models.sh` exports the sizes I use. Change the path of OpenSCAD and the output paths before running it.

## Credits

- The design is based on this [zip ties bin](https://makerworld.com/es/models/1355775-gridfinity-zip-ties-bin#profileId-1630698).
- `gridfinity_basic_cup.scad` is the single file version of [Gridfinity Extended](https://www.printables.com/model/630057-gridfinity-extended-openscad). All its options are explained in its [documentation](https://docs.ostat.com/docs/openscad/gridfinity-extended/basic-cup).
