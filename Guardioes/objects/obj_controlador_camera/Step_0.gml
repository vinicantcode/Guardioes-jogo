//camera_x = lerp(camera_x, O_Player.x, 0.1);
if(objeto_seguido != noone){
	camera_y = lerp(camera_y, objeto_seguido.y-camera_h/2, 0.05)
	camera_x = lerp(camera_x, objeto_seguido.x- camera_w/2, 0.05);
	//+ lengthdir_x(look, O_Player.direction)
	camera_x = floor(clamp(camera_x, 0, room_width  - camera_w));
	camera_y = floor(clamp(camera_y, 0, room_height - camera_h));
}

camera_set_view_pos(camera,  floor(camera_x), floor(camera_y));
