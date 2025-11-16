switch (id_botao){
	
	case 1:
	Obj_pause_manager.paused = false;
	Obj_pause_manager.update_pause();
	break;
	
	case 2:
	layer_set_visible("config", true);
		instance_activate_object(Obj_Botao_Diminuir);
		instance_activate_object(Obj_Botao_Aumentar);
		//instance_activate_object(Obj_controladorbrilho);
		//instance_activate_object(Obj_controladorescuro);
		layer_set_visible("Menu1",false);
	break;
	
	case 3: 
	game_end();
	break;
	}