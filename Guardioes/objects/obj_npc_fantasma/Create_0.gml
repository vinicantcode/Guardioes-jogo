// Inherit the parent event
if(obj_mundo.quizes_passados[azulejo_id]){
	alarm[2] = 5;
}

event_inherited();



quiz_end = function(){
	alarm[1] = 5;
	obj_controlador_jornal.limpar();
}
