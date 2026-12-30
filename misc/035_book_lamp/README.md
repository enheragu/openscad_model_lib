# Book lamp

> I have not printed this one yet, so it might need some adjustments.

Lamp that looks like a hardcover book, to be placed in a bookshelf. The light comes out of the pages and of the title, and there is an NFC tag in the spine to open the digital version of the book with the phone.

| `skinner` | `fine` | Parts |
|:----:|:----:|:----:|
| <img src="./../media/35_book_lamp_skinner_scad.png" alt="Más allá de la libertad y la dignidad, 145 x 210 x 50 mm" width="262"/> | <img src="./../media/35_book_lamp_fine_scad.png" alt="Patriarchy Inc., 155 x 230 x 45 mm" width="254"/> | <img src="./../media/35_book_lamp_parts_scad.png" alt="Exploded view" width="300"/> |

Letters and lines are white and flush with the cover, and there is nothing behind them, so that the light gets out. The mark of the NFC tag and the corners of the front are hollow on the inside too, but closed with a thin layer of the color of the book: they are hardly seen until the lamp is on.

Pages are a white frame with thin walls, open at the front and at the back. The LED strip is glued around a column inside it, so that one side points to the spine and the other one to the pages.

There is another lamp with the same idea, with the look of a paper door: [shoji lamp](../034_shoji_lamp).

## Where to place it

<img src="./../media/35_book_lamp_placement_scad.png" alt="Standing, lying down with the spine to the front, with the pages to the front, and with the spine to the front and the cable at one side" width="800"/>

The cable can come out of three places (`cable_exit`), and only `pages` are different:

- `pages` (`pages`): standing, or lying down with some space behind for the cable to turn.
- `bottom_spine` (`pages_bottom_spine`): lying down with the pages to the front, to get more light, and the spine against the wall.
- `bottom_pages` (`pages_bottom_pages`): lying down with the spine to the front and the pages against the wall.

In the last two the cable is at one side, and the book can not stand up.

## Printing

| Part | Material | `skinner` | `fine` |
|:----|:----:|:----:|:----:|
| `front` and `spine`, in the same plate | PLA, color and white | 91 g, 2h 58min | 104 g, 3h 07min |
| `back` | PLA, color | 72 g, 1h 39min | 85 g, 1h 54min |
| `pages` | White PETG | 48 g, 1h 31min | 48 g, 1h 29min |
| `holder` | **White PETG** | 17 g, 37min | 17 g, 37min |
| `clamp` | Any, with 100% infill | 1 g, 4min | 1 g, 4min |

`./export.sh` exports all the parts to `stl_output`, in the position to be printed, or only the ones of a book with `./export.sh skinner`. Weight and time are the ones given by Bambu Studio for a P1S, with 0.2 mm layers.

- **The holder has to be printed in PETG, not in PLA**: the strip is glued to it, and PLA gets soft at 55-60 °C. Add a brim of 5 mm, as only its edge is on the bed. It is the same part for all the books and for the shoji lamp.
- **`front` and `spine` have two colors, but only two filament changes**, as white is only in the first two layers. `book_lamp_skinner.3mf` and `book_lamp_fine.3mf` have both parts ready, with the pauses to change the filament by hand in a P1S without AMS. With other printers, load `_color` and `_ink` as one object with two parts. Purge well before the white.
- Use a dark color, better if it is matte: with light ones the whole cover glows and the title gets lost. With the darkest ones, as black, mark and corners will not glow.
- Covers and spine have to be solid: use 5 bottom layers. A textured plate gives them a finish similar to cloth.
- Print `spine` alone first, to check the color, the letters and the light with the tag in its place.
- Walls of `pages` have only two lines, to let the light out. If they shake while printing, reduce the speed.
- Turn supports off: the slicer may want to add some in the groove of the covers, but it is only a bridge of 3.4 mm. Do not use fuzzy skin either.
- Print `cord_clamp_test` first (2 g, 15 min), to try the clamp with the real cable.

## Other materials

- LED strip, cable, plug, fuse and screws: the same as in the [shoji lamp](../034_shoji_lamp#other-materials).
- Round NFC sticker of 25 mm, with the link to the book. Not the ones for metal. If it is opaque it hides the light of the mark, but not the one of the arcs around it.
- Matte white card, to reflect the light: one of 121 x 172 mm for `pages` (131 x 192 in `fine`), and one of 100 x 178 mm for `front` (110 x 198 in `fine`). Not aluminium foil: it conducts, and it could touch a connection.
- Glue for PLA.

## Assembly

1. Stick the NFC tag in the ring of the inner side of `spine`. It is in the upper part, where it is easier to reach with the phone.
2. Glue `back` and `front` to the frame of `spine`. They have teeth to place them, and the pages can be used to keep them parallel while the glue dries. Do not glue the pages.
3. Glue the cards. The one of `front` goes in the middle, between the corners, with a window for the title and another one for the author, 3 mm bigger than their pockets. The one of the back goes **inside `pages`**, over its floor, from 22 mm above the bottom: there is no space for it in `back`.
4. Glue the strip to the holder: up one side, around the top and down the other side.
5. Fix the cable to `pages` with the clamp and connect it, as explained in [cable and wiring](../034_shoji_lamp#cable-and-wiring). **It is mains voltage**, read it before.
6. Slide the foot of the holder into the rail of the pages. Keep the wires and the fuse on the bottom, away from the strip.
7. Slide the pages into the covers until they click, and put the M3x10 in the bottom, between both covers.

## Customization

To make another book, choose `custom` in `book` and fill in the `custom_` parameters of `book_lamp.scad`: size, title and author. Then run `./export.sh custom`. To keep it, add it to `info` as the other two.

- The size can be any from 33 mm thick. From 210 mm high the holder is always the same part, but over 230 mm the upper part gets darker.
- The size of the letters is not automatic: check in the preview that the title fits between the lines of the spine.
- The console shows the size of the card for the pages.
