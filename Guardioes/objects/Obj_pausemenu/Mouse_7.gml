switch (id_botao){
	
	case 1:
	Obj_manager.paused = false;
	Obj_manager.update_pause();
	break;
	
	case 2:
	layer_set_visible("config", true);
	layer_set_visible("Menu",false);
	break;
	
	case 3: 
	global.pause=false;
	game_restart();
	layer_set_visible("Menu",false);
	break;

	
	}