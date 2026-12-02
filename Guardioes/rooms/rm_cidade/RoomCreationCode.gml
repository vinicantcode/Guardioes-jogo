//window_set_size(640,360);
//display_set_gui_size(320,180);
obj_controlador_camera.objeto_seguido = O_Player;
//if(instance_exists(obj_controlador_jornal)){
//	obj_controlador_jornal.limpar();
//}
if(global.is_mobile){
	spawn_touch_controls()
}

//surface_resize(application_surface, 320, 180);
show_debug_message(surface_get_height(application_surface))
show_debug_message(surface_get_width(application_surface))