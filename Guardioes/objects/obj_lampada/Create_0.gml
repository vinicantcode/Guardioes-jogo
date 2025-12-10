// Inherit the parent event
event_inherited();

instance_create_layer(bbox_left, bbox_top,"luzes", obj_pixel);
instance_create_layer(bbox_right, bbox_top,"luzes", obj_pixel);
instance_create_layer(bbox_left, bbox_bottom,"luzes", obj_pixel);
instance_create_layer(bbox_right, bbox_bottom,"luzes", obj_pixel);

