camera = view_camera[0];
camera_w = camera_get_view_width(camera)-1;
camera_h = camera_get_view_height(camera)-1;
//display_set_gui_size(camera_w, camera_h);
surface_resize(application_surface, camera_w+1, camera_h+1);
