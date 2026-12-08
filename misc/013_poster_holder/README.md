# Poster holder

This is a really simple model I needed to hold some poster. It has a magnet on it so the poster doesn't move much.

| Printed | View in OpenSCAD |
|:----:|:----:|
| <img src="./../media/13_poster_holder.jpg" alt="Printed holder with its magnet" width="400"/> | <img src="./../media/13_poster_magnetic_holder_scad.png" alt="View openscad" width="323"/> |

It is the `horizontal_holder()` in `poster_magnetic_holder.scad`. It is fixed with two screws that stay hidden below the magnet. The size of the magnet is set with `magnet_length`, `magnet_width` and `magnet_height` (59.4 x 9.5 x 4 mm), and `spacer_height` is the space below it.

> The file generates the vertical version by default. Change the last line to `horizontal_holder();` to get this one.

## Other versions

- `vertical_holder()`, in the same file, has the magnet on one side. Its height depends on `tube_diameter`.
- `poster_holder.scad` has no magnet. It has a hole for a cable and a slot for the poster, tightened with two screws and nuts.

| Vertical version | Version for a cable |
|:----:|:----:|
| <img src="./../media/13_poster_magnetic_holder_vertical_scad.png" alt="Vertical holder" width="273"/> | <img src="./../media/13_poster_holder_scad.png" alt="Holder for a cable" width="295"/> |
