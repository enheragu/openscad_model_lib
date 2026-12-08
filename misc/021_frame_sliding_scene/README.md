# Frame with sliding scene

> I have not used this one yet, so it might need some adjustments.

Box with slots for a set of slides, to make a scene with several layers. Each slide is an empty frame where a layer can be fixed, and has a numbered tag to pull it out. Each tag is in a different position, so all of them can be seen at the same time.

| Closed | With some slides out |
|:----:|:----:|
| <img src="./../media/21_frame_sliding_scene_scad.png" alt="Closed box" width=400;/> | <img src="./../media/21_frame_sliding_scene_open_scad.png" alt="Box with slides out" width=400;/> |

The main parameters in `frame_and_slides.scad` are the size of the slides (`slide_size`), the number of slots (`slides_in_box`) and the size of the tags (`tag_size`).

There is no export option in this model. To export a part, comment the others at the end of the file and leave just `box()` or one `slide_base(tag_index = N)`. `tag_index` starts at 0, so slide 1 is `tag_index = 0`.
