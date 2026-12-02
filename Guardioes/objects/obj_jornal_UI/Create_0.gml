click_cooldown = false;
is_ativado = false; 

function ativar(){
	is_ativado = true;
	visible = true;
}

function desativar(){
	is_ativado = false;
	visible = false;
}

desativar();
//instance_deactivate_object(self);