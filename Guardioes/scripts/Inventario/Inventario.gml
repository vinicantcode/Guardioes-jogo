function Inventario() constructor{
	items_inventario = [];
	
	
	//retorna o primeiro indice com item validono inventario
	primeiro_invalido = function(){
		var i = 0;
		while( i < array_length(items_inventario) and variable_instance_exists(items_inventario[i], "nome")){
			i++;
		}
		return i;
	}
	
	//retorna o primeiro indice com item validono inventario
	primeiro_valido = function(){
		var i = 0;
		while(!variable_instance_exists(items_inventario[i], "nome")){
			i++;
		}
		return i;
	}
	
	//retorna uma array com os objetos de [0] até a primeira instancia com 0
	primeiro_vazio = function(){
		var primeiro_vazio = [];
		var iniciou = false;
		for(var i = 0; i < array_length(items_inventario); i++){
			if(variable_instance_exists(items_inventario[i], "nome")){
				iniciou = true;
			}
			
			if(iniciou){
				primeiro_vazio[i] = items_inventario[i];
				if(!variable_instance_exists(items_inventario[i], "nome") ){
					break;
				}
			}
		}
		return primeiro_vazio;
	}
	
	
	encontrar_item = function (_nome){
		var nao_encontrado = -1
		for( var item_encontrado = 0; item_encontrado < array_length(items_inventario); item_encontrado++){
			if(!variable_instance_exists(self.items_inventario[item_encontrado], "nome")){
				continue;
			}
			if( _nome == self.items_inventario[item_encontrado].nome){
				return item_encontrado;
			}
		}
		return nao_encontrado;
	}
	
	adicionar_item = function (item){
		if( primeiro_invalido() <= TAMANHO_MAXIMO_INVENTARIO-1){
			items_inventario[primeiro_invalido()] = item;
			return
		}
		if( array_length(items_inventario) == TAMANHO_MAXIMO_INVENTARIO){
			return -1;
		}
		var indice = encontrar_item(item);
		array_push(items_inventario,item);
	}
	
	
	//retira uma array de itens em ua lapada só
	retirar_item_array = function(_array_items_retirados){
		var iniciou = false;
		for(var i = 0; i < array_length(items_inventario); i++){
			if(variable_instance_exists(items_inventario[i], "nome")){
				iniciou = true;
			}
			
			if(iniciou){
				if(!variable_instance_exists(items_inventario[i], "nome") ){
					break;
				}
				items_inventario[i] = 0;
			}
		}
	}

}