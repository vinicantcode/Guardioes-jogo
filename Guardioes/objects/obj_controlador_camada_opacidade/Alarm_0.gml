var qualquer_ativado = false
with(chao_trigger){
	if(ativado){
		qualquer_ativado = true
	}
}

if(qualquer_ativado){
	opacidade_max = 0.25;
} else{
	opacidade_max = 1;
}
global.lay_alpha = lerp(global.lay_alpha, opacidade_max,  0.1);
alarm[0] = 4;