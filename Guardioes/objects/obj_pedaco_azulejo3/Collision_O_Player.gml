event_inherited()
//var _num_papeis = instance_number(o_pedaco_papel)
//if(_num_papeis == 0){
//	return
//}
transition_start(rm_cutscene_forte, sqc_transition_fade_out, sqc_transition_fade_in);
obj_mundo.azulejos_pegos[azulejo_id] = true;
obj_controlador_jornal.limpar();