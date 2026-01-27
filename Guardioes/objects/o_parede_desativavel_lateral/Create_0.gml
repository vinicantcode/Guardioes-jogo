// Inherit the parent event
event_inherited();

ativado = true;
image_speed = 0;

desativar_solido = function(){
	ativado = false;
	image_speed = 0.5;
}

ativar_solido = function(){
	ativado = true;
	if(image_speed == 0){
		image_speed = -0.5;
	}
}   

