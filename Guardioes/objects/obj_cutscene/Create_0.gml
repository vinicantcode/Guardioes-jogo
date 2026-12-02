global.is_cutscene = true;
texto_scribble = undefined;
texto_x =  padding;
texto_y =   padding;
current_page = undefined;
width = round(/*obj_controlador_camera.camera_w*/ room_width -  padding*2);
height = round(/*obj_controlador_camera.camera_h*/ room_height -  padding*2);
is_text_ended = false;
is_skip_message_shown = false;
counter_skip = 0;
counter_skip_seconds = 3;
counter_skip_limit = 100;
page_index = 0;
page_count = 0;
typist_speed = 1/seconds_per_line;
completude = 0;
current_completude = 0;

var largura_max  = width ;
var altura_total = height;

texto_scribble = scribble(texto).starting_format("f_bonita", c_white).wrap(largura_max, altura_total);
			
current_page = texto_scribble.get_page(page_index);
page_count = texto_scribble.get_page_count();
				
typist = scribble_typist();
typist.in(typist_speed,0);

function end_cutscene(){
	if(is_text_ended){
		return
	}
	
	if(room_proximo != noone){
		transition_start(room_proximo, sqc_transition_fade_out, sqc_transition_fade_in);
	} else{
		transition_start(room_next(room), sqc_transition_fade_out, sqc_transition_fade_in);
	}
	is_text_ended = true
}

alarm[0] = seconds_per_line*game_get_speed(gamespeed_fps)*texto_scribble.get_line_count();