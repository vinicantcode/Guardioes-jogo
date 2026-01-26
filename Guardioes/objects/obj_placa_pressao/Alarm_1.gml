var has_peso = instance_place(x, y, [obj_entidade_pai, o_caixa_de_madeira]);
if(has_peso){
	pressionar();
} else if(ativada){
	image_index = 0;
	ativada = false;
	checar_vitoria();
}

alarm[1] = 30;