# Door basket

> I have not printed this one yet, so it might need some adjustments.

Baskets for the inner side of a closet door, made for sleeves of Nespresso capsules (38 x 38 x 280 mm) standing up. It has the same look as the [can organizer](../033_can_organizer), which lives in the same closet.

The sleeves stand in a row at the back, and small things go in front. A comb keeps the sleeves upright and can be taken out, so the same basket can be open. A second comb, the same part turned around, holds another row of sleeves in front.

| On the door: open baskets below, one and two rows above | Basket and comb |
|:----:|:----:|
| <img src="./../media/37_door_basket_door.png" alt="Baskets on the door" width="290"/> | <img src="./../media/37_door_basket_parts.png" alt="Basket and comb" width="454"/> |

## Parts

The door is 350 mm wide and the printer is not, so each level is made of two modules of four sleeves, placed side by side:

| Part | Size (width x depth x height) | Weight |
|:----|:----:|:----:|
| `basket` | 166.6 x 87.9 x 75 mm | ~83 g |
| `comb` | 162.0 x 40.6 x 50 mm | ~21 g |

The weights are estimated from the volume of the model, with PLA. They are not from the slicer yet.

- Two modules side by side take 334.2 mm, and the door is 350 mm wide.
- The combs fit between the back and the front of the basket and click in two small windows of the sides. Each comb has its clicks at different heights on each end, so two combs turned around and back to back click in different windows.
- A sleeve has to be lifted 50 mm, the height of the comb, to take it out. Leave at least 337 mm free from the floor of a basket with sleeves to whatever is above it.

## Customization

Main parameters in `door_basket.scad`:

- `box_size` and `box_length`: section and length of the sleeve, or of any other box. `box_clearance` is the room left around it.
- `door_width`, `side_margin` and `modules`: the number of sleeves of each module is computed from them when `lanes` is 0. Each module has to fit in the printer (`max_print_width`).
- `front_depth`: depth in front of the combs. 0 leaves room for another row of sleeves.
- `height`, `front_height` and `comb_height`: height of the back and sides, of the front, and of the comb.
- `click`: how much the clicks of the comb go into the sides. Make it bigger if the comb comes out too easily, smaller if it is too hard, or 0 to remove them. `tolerance` is the gap between the comb and the basket.
- `screw_diam` and `screw_head`: countersunk screws.
- `part`: `basket` and `comb` are ready to be printed, `assembly` shows two levels on the door.

`export.sh` exports both parts to `stl_output`, or only the ones given as arguments:

```
./export.sh
./export.sh comb
```

## Printing

- The basket is printed standing on its floor and the comb standing on its bottom edge, as exported. No supports needed.
- The basket does not need brim. The comb only touches the bed with thin lines: a small brim (3 mm) helps it stay in place.
- Walls and the plate of the comb are 1.7 mm, four lines with a 0.4 nozzle, so infill does not matter. The fins of the comb are 1.2 mm, three lines: they are protected between the sleeves and leave room at the sides of the door. The back is 3 mm, for the head of the screws.
- The top edge of the front and the sides is thicker, as in the can organizer: it is where the basket gets the knocks. It grows outwards with 45 degrees below.
- The bottom of the ends of the comb is chamfered, so that it goes in easily even if the first layers come out a bit wider. Keep the elephant foot compensation of the slicer on anyway.
- Print one comb first and check the sleeves between its fins. Then print one basket, check the clicks and the door, and then the rest.

## Mounting

The back has a solid band at the top and another one at the bottom, and the rest is lattice.

- **With screws**: two countersunk screws of 3 to 3.5 mm in the holes of the top band. They go behind the sleeves and their head is flush, so the sleeves do not catch on it. The back is 3 mm thick: a screw as long as the door is thick still leaves a few millimeters of wood. The bottom of the basket presses against the door with the weight, so it does not need screws there.
- **Glued**: double sided tape (VHB or similar) on both bands. Clean the door with alcohol first.

They take 88 mm from the door to the inside of the closet.

My door is inside the frame and turns on pivots 15 to 20 mm from its left edge. When it opens, the other edge moves along an arc, and the deepest corner of the baskets moves towards the frame before it gets out. So the baskets go against the side of the pivots, 1 mm from the edge: that leaves 14.8 mm at the other side, and they need between 9 and 11.2 mm, depending on the gap with the frame. Before screwing them, tape a piece of cardboard 9 cm deep at that place and open the door slowly.
