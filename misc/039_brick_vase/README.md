# Brick vase

Vase for LEGO flowers shaped as a big 1x1 round brick, 9 times the real one, and a bracket to hang it. The proportions are the ones of the real brick (3062b). The bracket is an L plate with one stud, based on the real 1x1 bracket (36840) but thinner and taller. The vase has a hole under it and is placed on the stud, so it can be taken off just by lifting it. Without the bracket, the vase stands on a table.

<img src="./../media/39_brick_vase_scad.png" alt="Vase over the bracket, both assembled, section, and gaps between them" width="800"/>


| Part | Size (mm) | Weight | Time |
|:----:|:----:|:----:|:----:|
| Vase | 70.2 x 70.2 x 100.8 | 73 g | 2h 15min |
| Bracket | 72 x 80 x 94.4 | 48 g | 1h 06min |
| Double bracket | 144 x 80 x 94.4 | 95 g | 1h 49min |

The opening is 30 mm wide, and there are 80 mm inside for the stems. It is for a few flowers rather than for a whole bouquet, and it is not meant to hold water. With long or leaning flowers on a table, put some weight inside, such as sand or marbles.

The double bracket (`studs = 2`) holds two vases side by side:

<img src="./../media/39_brick_vase_double_scad.png" alt="Double bracket with two vases, and its back with the magnets" width="600"/>

## Mount

The back of the bracket is chosen with `mount`:

<img src="./../media/39_brick_vase_mounts_scad.png" alt="Back of the bracket with pockets for magnets, and with a recess for a strip" width="500"/>

- `magnets`: four pockets for each vase, for round magnets, 7.8 x 2.75 mm (`magnet_size`). Glue them.
- `strip`: recess for a removable adhesive strip, up to 20 mm wide (`strip_width`). It is open at the bottom, for the tab that removes the strip. `strip_depth` has to be less than the thickness of the strip, or it will not touch the wall.
- `both`: the pockets and the recess.
- `flat`: nothing, for any double sided tape.

## Printing

Print both parts as exported. The vase needs supports in the hole under it and under the step of the foot: tree supports, on build plate only. The roof of the hole is not seen, and there is a gap of 1.2 mm between it and the stud (`stud_top_gap`). The bracket needs no supports.

Weight and time are for PLA, 0.2 mm layers and 15% infill, with the supports.

`export.sh` exports the vase and the brackets, single and double, with magnets and with strip to `stl_output`, or only the parts given as arguments:

```
./export.sh
./export.sh bracket_both
./export.sh bracket_double_magnets
```

## Customization

- `scale_factor`: size of everything, how many times bigger than the real brick. `opening_d`, the wall and the plates are in mm and do not change with it.
- `opening_d`: opening for the stems.
- `step_chamfer`: 0 for a flat step as in the real brick. With 6.3 it is a cone that needs no supports.
- `stud_clearance`: gap around the stud, on each side. Increase it if the vase does not go in.
