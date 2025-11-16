if (keyboard_check_pressed(vk_escape)){
	paused = !paused;
	update_pause();
	layer_set_visible("config",false)
	}