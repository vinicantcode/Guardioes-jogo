y_sep = 5;
display1 = instance_create_layer(x - sprite_width/2, y-sprite_height-y_sep, "items", obj_display_item, {sprite: sprite1});
display2 = instance_create_layer(x + sprite_width/2, y-sprite_height-y_sep, "items", obj_display_item,{sprite: sprite2});
display3 = instance_create_layer(x, y+sprite_height+y_sep, "items", obj_display_item,{sprite: sprite3});
plus_x = lerp(display1.x, display2.x, 0.5);