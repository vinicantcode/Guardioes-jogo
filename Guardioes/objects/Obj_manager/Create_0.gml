cont=0;
layer_set_visible("Tela_Derrota",false);


global.pause=false;
global.current_gain = audio_get_master_gain(0);
global.TrilhaSonora=0.3;
audio_sound_gain(sfx_teste, global.TrilhaSonora);
if (!audio_is_playing(sfx_teste)) {
    audio_play_sound(sfx_teste, 1, true);
}
layer_set_visible("config", false);

paused=false;
layer_name="Menu";


update_pause = function(){
	if (paused){
		global.pause=true;
		global.is_touch_control_enabled = false
		layer_set_visible(layer_name, true);
		if(instance_exists(obj_controlador_overlay_escuro) && variable_instance_exists(obj_controlador_overlay_escuro, "ativar")){
			obj_controlador_overlay_escuro.ativar();
		}
	}else{
		global.pause=false;
		global.is_touch_control_enabled = true
		layer_set_visible(layer_name, false);
		if(instance_exists(obj_controlador_overlay_escuro) && variable_instance_exists(obj_controlador_overlay_escuro, "desativar")){
			obj_controlador_overlay_escuro.desativar();
		}
	}
}
update_pause();

function toggle_pause(){
	if(!global.is_cutscene){
		paused = !paused;
		update_pause();
	}
}
