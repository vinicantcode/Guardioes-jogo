ativada = false;
clicked = false;
id_alavanca = 0;
obj_linkado = o_parede_desativavel_lateral;

function checar_vitoria(destroyed_obj) {
    var todas_ativadas = true;
    
    with (o_alavanca) {
        if (!ativada) {
            todas_ativadas = false;
			
        }
		
		if (todas_ativadas) {
			with(destroyed_obj) {
                instance_destroy(self);
			}
		}
    }
}

