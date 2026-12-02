event_inherited();

ativada = false;
clicked = false;

pressionar = function() {
	var _puzzle_id = puzzle_id;

    with (o_alavanca) {
		
		if(_puzzle_id == puzzle_id){
			
	        switch (other.id_alavanca) {
		        case 1: 
					if (id_alavanca == 2 || id_alavanca == 3){
						ativada = !ativada;
					};
					 break;
		        case 2: 
					if (id_alavanca == 3 || id_alavanca == 4){
						ativada = !ativada;
					};
					 break;
				case 3: 
					if (id_alavanca == 4 || id_alavanca == 5){
						ativada = !ativada; break;
					}
					 break;
		        case 4: 
					if (id_alavanca == 5 || id_alavanca == 1){
						ativada = !ativada;
					}
					 break;
		        case 5:
					if (id_alavanca == 1 || id_alavanca == 2){
						ativada = !ativada;
					}
					 break;
	        }
		}
	
		
    }
  checar_vitoria();
}

function interagir(){
	if (!clicked) {
	    clicked = true;
	    ativada = !ativada;
	    pressionar();
	}
}
