//camera_x = lerp(camera_x, O_Player.x, 0.1);
if(window_h != window_get_height() or window_w != window_get_width() or window_get_fullscreen()){
	window_w = window_get_width();
	window_h = window_get_height();
	surface_resize(application_surface, camera_w+1, camera_h+1);
	O_inventario_hud.gui_w = camera_get_view_width(camera);
	O_inventario_hud.gui_h = camera_get_view_height(camera);
	show_debug_message(surface_get_height(application_surface))
	show_debug_message(surface_get_width(application_surface))
	//surface_resize(application_surface, window_w, window_h);
	//camera_set_view_size(camera,window_w, window_h)
}

if(instance_exists(objeto_seguido) and objeto_seguido != noone){
	camera_y = lerp(camera_y, objeto_seguido.y-camera_h/2, 0.05)
	camera_x = lerp(camera_x, objeto_seguido.x- camera_w/2, 0.05);
	//+ lengthdir_x(look, O_Player.direction)
	camera_x = floor(clamp(camera_x, 0, room_width  - camera_w));
	camera_y = floor(clamp(camera_y, 0, room_height - camera_h));
}

camera_set_view_pos(camera,  camera_x, camera_y);

camera_bboxleft = -camera_w/2;
camera_bboxtop = -camera_h/2;
camera_bboxright = camera_w/2;
camera_bboxbottom = camera_h/2;