# Book lamp

> I have not printed this one yet, so it might need some adjustments.

Lamp that looks like a hardcover book, to be placed in a bookshelf. The light comes out of the pages and of the title, and there is an NFC tag in the spine to open the digital version of the book with the phone.

| `skinner` | `fine` | Parts |
|:----:|:----:|:----:|
| <img src="./../media/35_book_lamp_skinner_scad.png" alt="Más allá de la libertad y la dignidad" width="243"/> | <img src="./../media/35_book_lamp_fine_scad.png" alt="Patriarchy Inc." width="236"/> | <img src="./../media/35_book_lamp_parts_scad.png" alt="Exploded view" width="287"/> |

The letters go through the colored part of covers and spine, and only a thin white layer is left there. Pages are a white box with thin walls. The LED strip is wound around a column inside it, so that one side points to the spine and the other one to the pages.

There is another lamp with the same idea, with wood and paper: [shoji lamp](../034_shoji_lamp).

## Printing

**The holder of the LED strip has to be printed in PETG, not in PLA.** The strip is glued to it, and PLA gets soft at 55-60 °C.

| Part | Material | `skinner` (145 x 210 x 50 mm) | `fine` (155 x 230 x 45 mm) |
|:----|:----:|:----:|:----:|
| `back` and `spine`, in the same plate | PLA, color and white | 123 g, 2h 22min | 138 g, 2h 31min |
| `front` | PLA, color and white | 86 g, 1h 44min | 101 g, 1h 52min |
| `pages` | White PLA | 73 g, 1h 38min | 79 g, 1h 43min |
| `holder` | **White PETG** | 20 g, 49min | 22 g, 49min |

Weight and time are the ones given by Bambu Studio for a P1S, with 0.2 mm layers. Parts are exported in the position to be printed, and none of them needs supports. Turn them off: the slicer may want to add some in the groove of the covers, but it is only a bridge of 3.4 mm.

- `back`, `front` and `spine` start with the color of the book and **change to white at 1.6 mm** (layer 9). Use 8 bottom layers, so that the colored part is solid and does not let the light through. Dark colors are better.
- Their outer face is the one on the bed. A textured plate gives them a finish similar to cloth.
- Print the first layer slowly: the inner part of some letters is only 1 mm wide.
- Walls of `pages` have only two lines, to let the light out. They have small gussets on the inside, so that they do not shake while printing. If they still do, reduce the speed.
- Add a brim of 5 mm to `holder`, as only its edge is on the bed.
- Do not use fuzzy skin: it would blur the letters. Pages are already irregular in the model.

`export.sh` exports all the parts to `stl_output`, or only the ones of the books given as arguments. It needs a recent version of OpenSCAD, change its path before running it:

```
./export.sh
./export.sh skinner
```

## Other materials

- LED strip, up to 10 mm wide and 5 W in total: 75 cm for `skinner` and 83 cm for `fine`. With a strip of 1 m, cut it at the closest mark.
- Round NFC tag of 25 mm, with the link to the book.
- Glue for PLA.

## Assembly

1. Stick the NFC tag in the ring of the inner side of `spine`.
2. Glue `back` and `front` to the frame of `spine`. They have teeth to place them, and the pages can be used to keep them parallel while the glue dries. Do not glue the pages.
3. Wind the strip around the holder, two laps. It starts at one edge and is a bit tilted, so that it goes through the window of the foot after the first lap and ends at the other edge.
4. Slide the foot into the rail of the pages, and leave the cable in their slot. A cable tie on the inside keeps it from being pulled out.
5. Slide the pages into the covers until they click. Pull them to reach the strip.

## Customization

To make another book, choose `custom` in `book` and fill in the `custom_` parameters of `book_lamp.scad`: size, title and author. It can also be added to `info`, as the other two.

Check in the preview that the title fits between the lines of the spine, as the size of the letters is not automatic. The console shows the length of the strip. The minimum thickness is around 39 mm with a strip of 10 mm, and thinner with a smaller `strip_width`.
