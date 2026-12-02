function Receita() : Inventario() constructor{
    _receitas = [];
    
    encontrar_receita = function (_nome){
        for(var i = 0; i < array_length(_receitas); i++){
            if(_nome ==_receitas[i].nome){
                return i;
            }
			
        }
        return -1;
    }
	Quantidade= function(){
	return array_length(_receitas);
	}
	
	adicionar_receita = function(_nome, _requisito, _produto, _sprite ){
		array_push(_receitas, {
			nome : _nome,
			requisitos : _requisito,
			produto : _produto,
			sprite : _sprite,
		});
	}
	
	receita_tem = function(_nome){
		var indice = encontrar_receita(_nome);
		var is_restauravel = false;
		
		if( indice >= 0){
			if(array_equals_deep(_receitas[indice].requisitos, O_Gerencia_Itens.inventario.primeiro_vazio())){
				restauravel = true;
			}
		}
		
		return is_restauravel;
	}
	
	receita_restaurar = function(_nome){
		var indice = encontrar_receita(_nome);
		if(indice >= 0){
			if(array_equals_deep(_receitas[indice].requisitos, primeiro_vazio())){
				retirar_item_array(primeiro_vazio());
				adicionar_item(_receitas[indice].produto);
			}
		}
	}
	
	receita_disponivel = function(){
		var ingredientes = 0;
		var requisitos = 0;
		for(var i  = 0; i < array_length(_receitas); i++){
			for(var j = 0; j < array_length(items_inventario); j++){
				requisitos = _receitas[i].requisitos;
				ingredientes = array_get_subarray(j, array_length(requisitos)+j, items_inventario);
				if(ingredientes == -1){
					break;
				}
				if(array_equals_deep(requisitos, ingredientes)){
					return true
				}
			}
		}
		return false
	}
	
	receita_restaurar_generico = function(){
		var ingredientes = 0;
		var requisitos = 0;
		for(var i  = 0; i < array_length(_receitas); i++){
			for(var j = 0; j < array_length(items_inventario); j++){
				requisitos = _receitas[i].requisitos;
				ingredientes = array_get_subarray(j, array_length(requisitos)+j, items_inventario);
				if(ingredientes == -1){
					break;
				}
				if(array_equals_deep(requisitos, ingredientes)){
					retirar_item_array(ingredientes);
					adicionar_item(_receitas[i].produto);
				}
			}
		}
	}
}