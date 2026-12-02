objeto_seguido = noone;
objeto_retorno = noone;
look = 64;

// Pega a câmera do view 0
camera = view_camera[0];


// Pega posição e tamanho iniciais do visor
dimensoes = {
	box_bottom : 2
}
camera_x = camera_get_view_x(camera);
camera_y = camera_get_view_y(camera);
camera_w = camera_get_view_width(camera)-1;
camera_h = camera_get_view_height(camera)-1;
window_h = window_get_height();
window_w = window_get_width();

var camera_left   = camera_x - camera_w / 2;
var camera_right  = camera_x + camera_w / 2;
var camera_top    = camera_y - camera_h / 2;
var camera_bottom = camera_y + camera_h / 2;
show_debug_message(window_w)
show_debug_message(window_h)
//camera_set_view_size(camera, camera_w+1, camera_h+1);
surface_resize(application_surface, camera_w+1, camera_h+1);
application_surface_draw_enable(false);
display_set_gui_size(camera_w, camera_h);
pixel_scale = 3;
is_desktop = (os_type == os_windows || os_type == os_macosx || os_type == os_linux);

if (!is_desktop) {
    window_set_size(camera_w * pixel_scale, camera_h * pixel_scale);
}
focar_ponto_temp = function(id_foco, id_retorno, tempo) {
	objeto_seguido = id_foco;
	objeto_retorno = id_retorno;
	alarm[0] = tempo *game_get_speed(gamespeed_fps);
}

set_objeto_seguido = function(_id){
	objeto_seguido = _id;
}


// Se a room for "Barco", ajusta altura do visor
if (room == Barco) {

    var room_h = room_height;                 // altura da sala
    var cam_w = camera_get_view_width(camera); // largura atual do visor

    // Ajusta tamanho do visor mantendo a largura e igualando a altura à da sala
    camera_set_view_size(camera, cam_w, room_h);

    // Atualiza a variável local camera_h para refletir a mudança
    camera_h = room_h;
}
