function layer_set_alpha(){
	if(event_number == 0){
		shader_set(sh_lay);
		shader_set_uniform_f(global.shader_alph, global.lay_alpha);
	}
}