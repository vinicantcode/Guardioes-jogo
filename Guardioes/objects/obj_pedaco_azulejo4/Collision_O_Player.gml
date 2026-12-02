event_inherited()
//var _num_papeis = instance_number(o_pedaco_papel)
//if(_num_papeis != 0){
//	return
//}
obj_mundo.azulejos_pegos[azulejo_id] = true;
transition_start(rm_cutscene_final, sqc_transition_fade_out, sqc_transition_fade_in);
obj_controlador_jornal.limpar();