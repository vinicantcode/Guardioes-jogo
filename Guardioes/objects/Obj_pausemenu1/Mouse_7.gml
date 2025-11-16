switch (id_botao){
	
	case 1:
	Obj_manager.paused = false;
	Obj_manager.update_pause();
	break;
	
	case 2:
	layer_set_visible("config", true);
		layer_set_visible("Menu1",false);
	break;
	
	case 3: 
	global.pause=false;
	room_goto(rm_start_menu);
	layer_set_visible("Menu1",false);
	break;
	case 4:
	layer_set_visible("TelaDosave",true);
	layer_set_visible("Menu1",false);
	layer_set_visible("TelaCarregar",false);
	
	break;
	}