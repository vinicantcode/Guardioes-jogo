if(page_index < page_count-1){
	page_index++;
	current_page = texto_scribble.get_page(page_index);
	alarm[0] = seconds_per_line*game_get_speed(gamespeed_fps)*texto_scribble.get_line_count();
} else{
	if(room_proximo != noone){
		transition_start(room_proximo, sqc_transition_fade_out, sqc_transition_fade_in);
	} else{
		transition_start(room_next(room), sqc_transition_fade_out, sqc_transition_fade_in);
	}
}
