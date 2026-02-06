if(room_proximo != noone){
	transition_start(room_proximo, sqc_transition_fade_out, sqc_transition_fade_in);
} else{
	transition_start(room_next(room), sqc_transition_fade_out, sqc_transition_fade_in);
}