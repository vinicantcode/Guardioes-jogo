global.carregado_x = 0;
global.carregado_y = 0;
global.carregado_room =0; 
global.deve_carregar = false;
if (!instance_exists(O_Player)) {
    global.player = instance_create_layer(0, 0, "Instances", O_Player);
}
if(room!=rm_start_menu){
layer_set_visible("TelaCarregar", false);	
	
}
global.pause=false;
global.current_gain = audio_get_master_gain(0);
global.TrilhaSonora=0.3;
layer_set_visible("TelaDoSave", false);
audio_sound_gain(sfx_teste, global.TrilhaSonora);
if (!audio_is_playing(sfx_teste)) {
    audio_play_sound(sfx_teste, 1, true);
}
layer_set_visible("config", false)
paused=false;
layer_name="Menu1";
update_pause=function(){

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
