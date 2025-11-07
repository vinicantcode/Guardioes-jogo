x = device_mouse_x_to_gui(0);
y = device_mouse_y_to_gui(0);


if(mouse_check_button_pressed(mb_left)){
	alarm[0] = 0.5 * game_get_speed(gamespeed_fps);
	click_flag = true;
}

/*
show_debug_message(x)
show_debug_message(mouse_x)
show_debug_message(y)
show_debug_message(mouse_y)
*/