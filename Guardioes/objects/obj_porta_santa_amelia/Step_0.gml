// Inherit the parent event
event_inherited();

if(obj_mundo.azulejos_pegos[azulejos.fabricasa]){
	image_speed = 0
	return
}

if(image_speed == 0){
	if(point_in_rectangle(player.x, player.y, bbox_left-radius, bbox_top-radius, bbox_right+radius,  bbox_bottom+radius)){
		image_speed = 1;
		is_active = true;
	} else if(is_active){
		image_speed = -1;
		is_active = false;
	}
}
if(image_speed == 1 and image_index >= image_number-1){
	image_speed = 0;
}
if(image_speed == -1 and image_index <= 0){
	image_speed = 0;
}
