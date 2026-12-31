# E-reader wall case

Wall case for an old Sony Reader PRS-T1 (6", 2011) used as a control panel. Only the screen is seen. The logo and the row of buttons are under a lid that opens downwards, and the power button is pressed from below without opening anything.

| On the wall | Closed | Lid open | Parts |
|:----:|:----:|:----:|:----:|
| <img src="./../media/41_ereader_wall_case_printed_wall.jpg" alt="Printed case on the wall, with the reader showing the control panel and the cable plugged" width="160"/> | <img src="./../media/41_ereader_wall_case_printed_closed.jpg" alt="Printed case closed, on a table" width="200"/> | <img src="./../media/41_ereader_wall_case_printed_open.jpg" alt="Printed case with the lid open, with the magnets still to be glued" width="200"/> | <img src="./../media/41_ereader_wall_case_printed_parts.jpg" alt="Printed base, frame and lid, next to the reader" width="200"/> |

<img src="./../media/41_ereader_wall_case_scad.png" alt="Case closed, with the lid open, and seen from below" width="800"/>

| Part | Size (mm) | Weight | Time |
|:----:|:----:|:----:|:----:|
| `template` | 110 x 173 x 2 | 5 g | 13 min |
| `base` | 117.8 x 190.1 x 14.2 | 29 g | 44 min |
| `frame` | 117.8 x 145.9 x 14.2 | 24 g | 37 min |
| `lid` | 110.2 x 45.3 x 6.1 | 10 g | 15 min |

Besides the printed parts:

- 4 round magnets, 4.8 x 1.8 mm, and glue. The lid should open with a pull of about 140 g. With 5.8 x 1.8 mm it would be about 170 g.
- 2 pieces of 1.75 mm filament, 13 mm long, as pins of the hinge.
- Double sided tape or adhesive strips, up to 26 mm wide.
- A cable tie, up to 3.6 mm wide and at least 100 mm long, so that pulling the cable does not pull the reader. Better a reusable one, to take the plug out without cutting it.
- A micro USB cable. The plug of a straight one shows about 1 cm under the case, and one with a left or right angle is hidden if its cable goes to the left, away from the power button.

## Template

Place it on the front of the reader and check these points:

<img src="./../media/41_ereader_wall_case_template_scad.png" alt="Template on the reader, with the points to check" width="350"/>

1. The edges match the ones of the reader. If not, change `reader` and `reader_curve`.
2. The whole sunken frame of the screen is seen (`sunken_x`, `sunken_y`). The touch sensors are in it, so the case must not cover it.
3. The row of buttons is in the slot (`buttons_y`).
4. The notches are over the USB port, on the left, and over the power button, on the right (`usb_x`, `power_x`).
5. The four edges of the reader go into the mouth of the small piece without forcing it. If not, it is thicker than 8.9 mm. It does not go over the row of buttons, that sticks out about 0.7 mm: that is fine, there is room under the lid.

## Printing

Print the parts as exported, no supports needed. PLA works, but PETG is better for the arm of the power button, as it bends each time. Weight and time are for PLA, 0.2 mm layers and 15% infill.

`export.sh` exports all the parts to `stl_output`, or only the ones given as arguments:

```
./export.sh
./export.sh template
```

## Assembly

<img src="./../media/41_ereader_wall_case_assembly_scad.png" alt="Assembly steps" width="800"/>

1. Put the lid between the sides of the base and push in the two pins.
2. Glue the four magnets. Before that, check that each pair attracts.
3. Stick the base to the wall, with tape near its four corners. Clean the wall with alcohol first.
4. Stand the reader on the base.
5. Slide the frame down along the rails of the base until it clicks. It needs about 15 cm free above the case. To take it off, push it up from both sides.
6. Plug the cable, from below, and put the cable tie around the plug and the two legs of the base, with its head at one side. Tighten it just enough to hold the plug.
7. Close the lid. To open it, lift its upper edge from the side of the screen.

## Measures

Width, height and thickness are the official ones, and the rest come from the drawings of the user guide. They were checked with photos of the printed template on a real reader, and the power button was measured in them.

## Customization

- `gap`, `front_gap`: room around the reader and in front of it.
- `chin`: how far the case goes under the reader, to hide the plug.
- `rail_gap`, `rail_tight`: gap between the rails and the frame, while it slides and in its place. More if it does not slide well, or does not get to the end.
- `click`, `click_bar`: how strong the clicks that keep the frame down are. A shorter or thicker bar holds more.
- `arm`, `arm_gap`: thickness of the arm of the power button, and how far it is from the button.
- `plug_room`, `tie_width`: space for the plug between the legs of the cable tie, and width of their notches.
- `magnet`, `magnet_fit`: size of the magnets, from 3 x 1 to 8 x 3 mm, and room in their pockets.
- `holes`: holes of the base, to save plastic. The corners are for the tape.
