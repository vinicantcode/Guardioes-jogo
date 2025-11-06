global.paused=false;
layer_name="Menu1";
update_pause=function(){
	if (global.paused){
		instance_deactivate_all(true);
		layer_set_visible(layer_name, true);
		}
		else{
		instance_activate_all();
		layer_set_visible(layer_name, false);
		}
}
update_pause();