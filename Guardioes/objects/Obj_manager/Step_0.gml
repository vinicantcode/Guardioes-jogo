if(room!=rm_start_menu){
if (keyboard_check_pressed(vk_escape)){
	paused = !paused;
	update_pause();
	layer_set_visible("config",false)
	}
}
if(room==Barco){
layer_set_visible("Vida", true);	
}else{
layer_set_visible("Vida", false);		
}