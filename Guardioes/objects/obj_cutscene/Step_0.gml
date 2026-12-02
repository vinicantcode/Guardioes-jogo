if(!global.is_mobile){
	return
}


if(device_mouse_check_button_pressed(0, mb_left)){
	if(is_skip_message_shown){
		end_cutscene()
	}
	is_skip_message_shown = true
}