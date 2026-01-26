var qtde_azulejos = 4;
azulejos_pegos = array_create(qtde_azulejos, false);

ativar_trigger_azulejo = function(azulejo) {
	azulejos_pegos[azulejo] = true;
}