# Sliding lid box

This model is a parametric sliding lid box. I've desinged a specific version to hold some electronics and stuff, but the model can be adapted to other uses. The model can be customized in OpenSCAD with the `sliding_lid_box.scad` file.

<img src="./../media/17_sliding_lid_box.png" width=400;/>

## Base design
The view in OpenSCAD is the following when choosing the 'Assembly' export option:

<img src="./../media/17_sliding_lid_box_right.png" width="435"/> <img src="./../media/17_sliding_lid_box_left.png" width="422"/>


## Further customization

Further customization can be performed importing the previous model and adding removing parts. Some examples are described below:

One version made to store some electronics, that added holes for wires and wall-fixing options too can be seen in `doorbell_rele_box.scad`. The wall is thinner in front of the LED of the board, so its light can be seen from outside. The model view is the following one:

<img src="./../media/17_doorbell_rele_box_scad.png" width="378"/> <img src="./../media/17_doorbell_rele_box_led.jpg" alt="Light of the LED through the wall" width="224"/>

Another example for other electronic stuff can be found in `curtain_box.scad`:

<img src="./../media/17_curtain_box_scad.png" width="379"/>

The box for the electronics of the [cat feeder](../023_cat_feeder) is in `cat_feeder_box.scad`. It has holes for the cables, slots to tie them, a hole for a DHT22 sensor (temperature and humidity) and another one to hang it on the wall:

<img src="./../media/17_cat_feeder_box_scad.png" width="281"/>

There are also three small boxes for a NodeMCU board with a DHT22 sensor and a hole for the USB cable:

| `nodemcu_dht22_box.scad` | `nodemcu_dht22_light_box.scad` | `nodemcu_tv_remote_box.scad` |
|:----:|:----:|:----:|
| Just the sensor | With a slot for a light sensor | With a slot for the infrared LEDs, to be used as a TV remote |
| <img src="./../media/17_nodemcu_dht22_box_scad.png" width="191"/> | <img src="./../media/17_nodemcu_dht22_light_box_scad.png" width="214"/> | <img src="./../media/17_nodemcu_tv_remote_box_scad.png" width="214"/> |
| <img src="./../media/17_nodemcu_dht22_box.jpg" alt="Printed box with the sensor" width="215"/> | <img src="./../media/17_nodemcu_dht22_light_box.jpg" alt="Printed box with the light sensor" width="202"/> | <img src="./../media/17_nodemcu_tv_remote_box.jpg" alt="Printed box with the infrared LEDs" width="290"/> |
