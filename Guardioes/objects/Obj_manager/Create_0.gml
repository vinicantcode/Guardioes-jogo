if (!instance_exists(O_Player)) {
    //global.player = instance_create_layer(0, 0, "Instances", O_Player);
}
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
		layer_set_visible(layer_name, true);
	



		}
		else{
		global.pause=false;
		layer_set_visible(layer_name, false);
		
		}
}

update_pause();
