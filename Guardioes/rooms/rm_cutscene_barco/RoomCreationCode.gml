//window_set_fullscreen(true);
//display_set_gui_maximize();
//window_set_size(640,320);

// Keep GUI size in sync with display

//window_set_size(640,360);
//display_set_gui_size(320,180);



//display_set_gui_size(-1, -1);

show_debug_message("SUPERFICIE	:");
show_debug_message(surface_get_width(application_surface))
show_debug_message(surface_get_height(application_surface))

show_debug_message("DISPLAY:");
show_debug_message(display_get_gui_width())
show_debug_message(display_get_gui_height())

obj_controlador_camera.camera_x = 0//room_width/2;
obj_controlador_camera.camera_y = 0//room_height/2;
surface_resize(application_surface, room_width+1, room_height+1);