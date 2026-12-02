qtde_azulejos = 4;
azulejos_pegos = array_create(qtde_azulejos, false);
quizes_passados = array_create(qtde_azulejos, false);
//if(debug_mode){
//  azulejos_pegos[0] = true
//  azulejos_pegos[1] = true
//}
ativar_trigger_azulejo = function(azulejo) {
	azulejos_pegos[azulejo] = true;
}