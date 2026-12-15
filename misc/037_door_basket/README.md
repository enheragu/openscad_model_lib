# Door basket

> Printed and in use on my closet door: four baskets, a triple and a triple with its corner cut. The first comb was too loose and came out with the smallest touch, so its clicks are deeper now. The basket did not change.

Baskets for the inner side of a closet door, made for sleeves of Nespresso capsules (38 x 38 x 280 mm) standing up. It has the same look as the [can organizer](../033_can_organizer), which lives in the same closet.

The sleeves stand in a row at the back, and small things go in front. A comb keeps the sleeves upright and can be taken out, so the same basket can be open. A second comb, the same part turned around, holds another row of sleeves in front. There is a deeper version, the triple, with a third row held by a third comb.

| Two baskets | Two baskets, one level below | Two triples, one with its corner cut |
|:----:|:----:|:----:|
| <img src="./../media/37_door_basket_printed_top.jpg" alt="Two baskets on the door, with sleeves of capsules at the back and boxes and chocolate in front" width="270"/> | <img src="./../media/37_door_basket_printed_middle.jpg" alt="Two baskets on the door, with boxes of tea, sleeves and bags of spices" width="270"/> | <img src="./../media/37_door_basket_printed_triples.jpg" alt="Two triples on the door, the left one with its corner cut and the right one with sleeves and a comb" width="270"/> |

| On the door | Basket and comb | Two triples |
|:----:|:----:|:----:|
| <img src="./../media/37_door_basket_door.png" alt="Open baskets below, one and two rows of sleeves above" width="270"/> | <img src="./../media/37_door_basket_parts.png" alt="Basket and comb" width="270"/> | <img src="./../media/37_door_basket_triples_scad.png" alt="Two triples on one level, the one at the free edge of the door with its corner cut" width="270"/> |

## Parts

The door is 350 mm wide and the printer is not, so each level is made of two modules of four sleeves, placed side by side:

| Part | Size (width x depth x height) | Weight |
|:----|:----:|:----:|
| `basket` | 166.6 x 87.9 x 75 mm | ~83 g |
| `triple` | 166.6 x 128.9 x 75 mm | ~121 g |
| `triple_cut` | 166.6 x 128.9 x 75 mm | ~122 g |
| `comb` | 162.8 x 40.6 x 50 mm | ~21 g |

The weights are estimated from the volume of the model, with PLA. They are not from the slicer yet.

- Two modules side by side take 334.2 mm, and the door is 350 mm wide.
- The combs fit between the back and the front of the basket and click in two small windows of the sides. Each comb has its clicks at different heights on each end, so two combs turned around and back to back click in different windows.
- The triple uses the same comb: two back to back, as in the basket, and a third one turned around in front of the second row. With all three combs each row has its own separators, and with fewer combs the front rows are free for other things.
- The bottom of each click is at 45 degrees, so that the comb goes in. The top is flatter and holds it: to take the comb out, pull it up firmly.
- A sleeve has to be lifted 50 mm, the height of the comb, to take it out. Leave at least 337 mm free from the floor of a basket with sleeves to whatever is above it.

## Customization

Main parameters in `door_basket.scad`:

- `box_size` and `box_length`: section and length of the sleeve, or of any other box. `box_clearance` is the room left around it.
- `door_width`, `side_margin` and `modules`: the number of sleeves of each module is computed from them when `lanes` is 0. Each module has to fit in the printer (`max_print_width`).
- `rows`: 2 for the basket, 3 for the triple.
- `cut` and `corner_cut`: cuts the front corner of one side at an angle, for the triple next to the free edge of the door. `right` is the side that is on the left looking at the basket from the front.
- `front_depth`: depth in front of the last comb. 0 leaves room for another row of sleeves.
- `floor_wall`: thickness of the floor, that carries the weight. It is 1.7 mm in the basket and 3 mm in the triple, that has a deeper floor. The comb works with any floor.
- `height`, `front_height` and `comb_height`: height of the back and sides, of the front, and of the comb.
- `click`: how much the clicks of the comb go into the sides. Make it bigger if the comb comes out too easily, smaller if it is too hard to put in, or 0 to remove them.
- `click_angle`: angle of the top of the clicks with the side. 45 comes out as easily as it goes in, more holds better, and 90 does not come out.
- `comb_gap`: gap between each end of the comb and the side. Less gap is less play, and the clicks stay in on both sides even if the comb moves to one of them.
- `click`, `click_angle` and `comb_gap` only change the comb, so they can be adjusted for baskets that are already printed. `tolerance` is the gap between the comb and the windows, and it changes the basket too.
- `screw_diam` and `screw_head`: countersunk screws.
- `part`: `basket` and `comb` are ready to be printed, `assembly` shows two levels on the door.

`export.sh` exports the four parts to `stl_output`, or only the ones given as arguments:

```
./export.sh
./export.sh triple comb
```

## Printing

- The basket is printed standing on its floor and the comb standing on its bottom edge, as exported. No supports needed.
- The basket does not need brim. The comb only touches the bed with thin lines: a small brim (3 mm) helps it stay in place.
- Walls and the plate of the comb are 1.7 mm, four lines with a 0.4 nozzle, so infill does not matter. The floor of the triple is 3 mm. The fins of the comb are 1.2 mm, three lines: they are protected between the sleeves and leave room at the sides of the door. The back is 3 mm, for the head of the screws.
- The top edge of the front and the sides is thicker, as in the can organizer: it is where the basket gets the knocks. It grows outwards with 45 degrees below.
- The bottom of the ends of the comb is chamfered, so that it goes in easily even if the first layers come out a bit wider. Keep the elephant foot compensation of the slicer on anyway.
- Print one comb first and check the sleeves between its fins. Then print one basket, check the clicks and the door, and then the rest.
- The comb has 0.2 mm of gap at each end. If the sides of your basket come out narrower and the comb does not go in, make `comb_gap` bigger: the inside of the basket should be 160.8 mm wide, at the height of the windows.

## Mounting

The back has a solid band at the top and another one at the bottom, and the rest is lattice.

- **With screws**: two countersunk screws of 3 to 3.5 mm in the holes of the top band. They go behind the sleeves and their head is flush, so the sleeves do not catch on it. The back is 3 mm thick: a screw as long as the door is thick still leaves a few millimeters of wood. The bottom of the basket presses against the door with the weight, so it does not need screws there.
- **Glued**: double sided tape (VHB or similar) on both bands. Clean the door with alcohol first.

They take 88 mm from the door to the inside of the closet, and the triple 129 mm.

My door is inside the frame and turns on pivots 15 to 20 mm from its left edge. When it opens, the other edge moves along an arc, and the deepest corner of the baskets moves towards the frame before it gets out. So the baskets go against the side of the pivots, 1 mm from the edge: that leaves 14.8 mm at the other side, and they need between 9 and 11.2 mm, depending on the gap with the frame. Before screwing them, tape a piece of cardboard 9 cm deep at that place and open the door slowly.

The triple is deeper, and at the side of the free edge of the door it would need 24 to 26 mm. So it goes on the side of the pivots, and next to it there is a basket or the `triple_cut`, that has the front corner of that side cut at an angle, 16 x 38 mm. That corner then leaves 3 mm free in the worst case, close to the 3.9 mm of the basket. It loses the place of the last sleeve of the third row, but that corner still holds small things.

Looking at the `triple_cut` from the front, the cut corner is on the left: it has to be on the side of the free edge of the door. Before printing it, try it with a piece of cardboard 13 cm deep at 33.5 cm from the edge of the pivots, with that corner cut: the door has to open without touching it.

## Weight

These are estimates, not tests. With sleeves of capsules (about 70 g each) there is no problem: a full basket is about 0.6 kg and a full triple about 0.9 kg.

- The screws hold far more than what fits in a basket: with 4 kg in a triple, each one takes about 2 kg.
- The walls and the back work very little.
- The weak point is the floor: it is a lattice, and PLA slowly gives under a constant load. The 1.7 mm floor of the basket holds about 2 kg spread over it, like bags of legumes or nuts, without bending much. The 3 mm floor of the triple is about five times stiffer, and holds 4 to 5 kg, more than what fits.
- The door and its pivots are probably the limit before the baskets. Put the heaviest things in the baskets on the side of the pivots.
