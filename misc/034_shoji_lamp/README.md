# Shoji lamp

> I have not printed this one yet, so it might need some adjustments.

Lamp with the look of a shoji (Japanese paper door) and the size of a book, to be placed in a bookshelf. The structure is printed, and the paper is glued on the inside.

| Assembled | Parts |
|:----:|:----:|
| <img src="./../media/34_shoji_lamp_scad.png" alt="Assembled lamp" width="268"/> | <img src="./../media/34_shoji_lamp_parts_scad.png" alt="Exploded view" width="318"/> |

It is 145 x 210 x 50 mm. Covers, spine and top let the light out, while the back and the bottom are solid. It can stand on any of those two, as the cable comes out of the corner between them.

The LED strip is wound around a column, so it does not point directly to the covers. The column is behind the wide bar of each cover, that hides its shadow. It is also a pillar between both covers, so some books can be placed on the lamp when it is lying down.

There is another lamp with the same idea, but with the look of a real book: [book lamp](../035_book_lamp).

## Printing

**The holder of the LED strip has to be printed in PETG, not in PLA.** The strip is glued to it, and PLA gets soft at 55-60 °C.

| Part | Material | Weight and time |
|:----|:----:|:----:|
| `body` | Wood PLA | 66 g, 1h 50min |
| `lid`, `spine` and `top`, in the same plate | Wood PLA | 46 g, 1h 34min |
| `holder` | **White PETG** | 26 g, 1h 01min |

Parts are exported in the position to be printed, and none of them needs supports. `export.sh` exports all of them to `stl_output`. Weight and time are the ones given by Bambu Studio for a P1S, with 0.2 mm layers.

- Add a brim of 5 mm to `holder`: it is 43 mm high and only its edge is on the bed.
- Let the bed cool down before removing `lid`, `spine` and `top`, as the bars of the lattice are thin.

## Other materials

- 75 cm of LED strip, up to 10 mm wide and 5 W in total. A COB one is better, as single LEDs are not visible. With a strip of 1 m, cut it at the closest mark.
- Shoji or washi paper: two pieces of 134 x 197 mm for the covers, one of 198 x 37.5 mm for the spine and one of 133 x 37.5 mm for the top.
- White paper or card to cover the inside of the back and the bottom, so that they reflect the light.

## Assembly

Only the paper is glued, the parts snap together.

1. Glue the paper to the inner side of `body`, `lid`, `spine` and `top`. In the covers, cut the corner that is next to the cable.
2. Press `spine` and `top` into the grooves of `body`.
3. Wind the strip around the holder, two laps. It starts at one edge and is a bit tilted, so that it goes through the window of the foot after the first lap and ends at the other edge.
4. Slide the foot into the rail of the bottom, and leave the cable in the slot of the corner. A cable tie on the inside keeps it from being pulled out.
5. Close it with `lid`. There is a notch in the back to open it with a nail.

## Customization

Main parameters in `shoji_lamp.scad`:

- `book_width`, `book_height` and `book_thickness`: size of the lamp. The console shows the length of the strip and the size of the paper.
- `frame`, `bottom_frame`, `stile` and `bar`: width of the wood. The frame needs some space to glue the paper, and the stile hides the column.
- `columns` and `rows`: holes of the lattice. Each cover has two doors, with `columns` each.
- `strip_width` and `laps`: maximum width of the strip, and laps around the column.
- `cable_diam`: diameter of the cable.
- `snap_interference`: increase it if the parts are loose, decrease it if they are hard to fit (steps of 0.05).
