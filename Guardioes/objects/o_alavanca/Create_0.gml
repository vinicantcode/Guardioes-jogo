ativada = false;
clicked = false;
id_alavanca = 0;
obj_linkado = o_parede_quebravel_alavanca;

function checar_vitoria(destroyed_obj) {
    var todas_ativadas = true;
    
    with (o_alavanca) {
        if (!ativada) {
            todas_ativadas = false;
        }
		
		if (todas_ativadas) {
			with(destroyed_obj) {
                instance_destroy();
			}
		}
    }
}

function pressionar() {
    with (o_alavanca) {
        switch (other.id_alavanca) {
        case 1: if(id_alavanca== 2|| id_alavanca==4)ativada=!ativada break;
        case 2: if (id_alavanca == 3) ativada = !ativada; break;
        case 3: if (id_alavanca == 4 || id_alavanca == 5) ativada = !ativada; break;
        case 4: if (id_alavanca == 5 ) ativada = !ativada; break;
        case 5: if (id_alavanca == 1) ativada = !ativada; break;
        }
		 checar_vitoria(obj_linkado);
    }  
}