//window_set_fullscreen(true);
//surface_resize(application_surface, 1920, 1080);
//display_set_gui_maximize();
//window_set_size(640,320);

// Keep GUI size in sync with display

window_set_size(640,360);
display_set_gui_size(320,180);

show_debug_message(display_get_gui_height())
show_debug_message(display_get_gui_width())