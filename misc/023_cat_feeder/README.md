# Automatic cat feeder

I spend some time out from home and I needed something to give some food to my cats between hours. So this is my solution :)

The kibble falls from a cone into a PVC tube, and a helix moved by a small stepper motor pushes it out. It is all integrated with Home Assistant to handle the automation.

<img src="./../media/22_cat_feeder_section_scad.png" alt="Section of the feeder with the name of each part" width="450"/>

## Materials

- Stepper motor 28BYJ-48 5v and its driver ULN2003.
- NodeMCU or similar board to control the motor. The electronics go in [this box](../017_sliding_lid_box/).
- PVC tube of 40 mm with a branch at 45 degrees.
- Nail of 2.4 mm to fix the helix to the lid.
- 6 countersunk M3x10 screws with their nuts, and 2 wood screws of up to 3 mm, for the gearbox.

## Versions

In the first version the motor moved the helix directly, and it got stuck with crescent shaped kibble. The second one has a gearbox in between, so the helix turns 25 times slower but with much more force. It is printed and assembled, but not tested with kibble yet.

<table>
  <tr>
    <th></th>
    <th>Model</th>
    <th>Printed parts</th>
    <th>Preassembled</th>
    <th>Assembled</th>
    <th>Materials</th>
  </tr>
  <tr align="center">
    <th>v1</th>
    <td><img src="./../media/22_cat_feeder_v1_scad.png" alt="Motor base, helix and lid" width="210"/></td>
    <td><img src="./../media/22_cat_feeder_printed_parts.jpeg" alt="Printed parts of v1 and PVC tube" width="160"/></td>
    <td><img src="./../media/22_cat_feeder_printed_parts_assembly.jpeg" alt="Motor in its base and nail in the lid" width="120"/></td>
    <td><img src="./../media/22_cat_feeder_printed_parts_assembly_2.jpg" alt="Motor base of v1 on the tube" width="120"/></td>
    <td rowspan="2"><img src="./../media/22_cat_feeder_materials.jpeg" alt="Motor, driver, board and PVC tube" width="175"/></td>
  </tr>
  <tr align="center">
    <th>v2</th>
    <td><img src="./../media/22_cat_feeder_v2_scad.png" alt="Motor base, gearbox, helix and lid" width="210"/></td>
    <td><img src="./../media/22_cat_feeder_v2_parts.jpg" alt="Printed parts of v2 and PVC tube" width="160"/></td>
    <td><img src="./../media/22_cat_feeder_v2_preassembled.jpg" alt="Motor in its base, planets in their carriers and nail in the lid" width="120"/></td>
    <td><img src="./../media/22_cat_feeder_v2_assembled.jpg" alt="Feeder of v2 with the gearbox, the motor and the cone" width="120"/></td>
  </tr>
</table>

## Gearbox

<img src="./../media/22_cat_feeder_gearbox_scad.png" alt="Exploded view of the gearbox with the name of each part" width="900"/>

The letters are the value of `export` for each part. All the pieces of the gearbox are ready to print in `stl/gearbox_cat_feeder.3mf`: PETG, 4 walls, 40 % of infill and no supports. It takes 36 g and about 2 hours.

One turn of the helix is now 51,200 full steps of the motor.

## Assembly

<img src="./../media/22_cat_feeder_assembly_scad.png" alt="Assembly of the gearbox in seven steps" width="900"/>

1. Nuts and M3 screws in the carriers, with a drop of glue.
2. Carrier 2 on the helix, with the wood screws.
3. Helix in the tube, and three planets on carrier 2.
4. Housing on the tube.
5. Carrier 1, with the other three planets.
6. Motor in its base, and motor sun on the shaft.
7. Turn the motor over and push it on the housing.

This is how it looks before the last step, with the lid and the cone ready:

<img src="./../media/22_cat_feeder_v2_gears.jpg" alt="Gears in the housing, motor in its base, lid with the nail and cone" width="450"/>

The heads of the screws have to be sunk in the carriers, or they touch other pieces. The rest just fits tight. The two side holes of the housing are for M3x10 screws with nuts, only in case it turns on the tube.

To finish, put the lid with its nail and the cone.

## Customization

Measure these diameters in your tube. `in_height` is its length.

<img src="./../media/22_cat_feeder_printed_parts_guide.jpg" alt="Diameters of the tube" width="400"/>

There is also an optional slide (`S`) that drops less kibble in the tube. Crescent shaped kibble gets stuck on it, so I do not use it.
