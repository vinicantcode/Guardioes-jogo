// Inherit the parent event
event_inherited();

ativada = false;

image_speed = 0;

pressionar = function(){
	image_index = 1;
	ativada = true;
	checar_vitoria()
}

alarm[1] = 30;