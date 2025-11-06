if (keyboard_check(vk_escape)){
	global.paused = !global.paused;
	update_pause();
	}