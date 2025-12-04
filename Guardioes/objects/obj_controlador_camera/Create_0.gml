objeto_seguido = noone;
objeto_retorno = noone;
look = 64;
camera = view_camera[0];
camera_x = camera_get_view_x(camera);
camera_y = camera_get_view_y(camera);
camera_w = camera_get_view_width(camera)-1;
camera_h = camera_get_view_height(camera)-1;
window_h = window_get_height();
window_w = window_get_width();

show_debug_message(window_w)
show_debug_message(window_h)
//camera_set_view_size(camera, camera_w+1, camera_h+1);
surface_resize(application_surface, camera_w+1, camera_h+1);
application_surface_draw_enable(false);

focar_ponto_temp = function(id_foco, id_retorno, tempo) {
	objeto_seguido = id_foco;
	objeto_retorno = id_retorno;
	alarm[0] = tempo *game_get_speed(gamespeed_fps);
}

set_objeto_seguido = function(_id){
	objeto_seguido = _id;
}
