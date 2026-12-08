# Parametric linear ball bearing

> I have not used this one yet, so it might need some adjustments.

Linear bearing to slide along a tube. The balls are held between two printed rings, joined with M3 screws and nuts, and stick out a bit on the inside to roll over the tube. It can have an opening on one side, in case the tube has something attached to it.

<img src="./../media/24_linear_ball_bearing_scad.png" alt="Exploded view of one row" width=500;/>

The main parameters in `linear_ball_bearing.scad` are:

- `internal_diam`: diameter of the tube.
- `external_diam`: external diameter of the bearing. It should be bigger than `internal_diam + ball_diam*2 + wall_width*2`.
- `ball_diam` and `ball_num`: size and number of balls in each row.
- `screws_fixation`: number of screws. Use the same value as in `ball_num`, so the screws stay between the balls.
- `insertion_width`: width of the opening, 0 for a closed ring.

## Printed parts

Choose the part with `export`:

- `L` and `U`: lower and upper rings, enough for a bearing with one row of balls. `export.sh` exports both to `stl`.
- `I`: intermediate ring, to add more rows between the other two.
- `A`: assembly view.
