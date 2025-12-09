function Inventario() constructor{
    items_inventario = array_create(TAMANHO_MAXIMO_INVENTARIO, 0);
    
    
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
primeiro_vazio = function() {
    var arr = [];
    var iniciou = false;

    for (var i = 0; i < array_length(items_inventario); i++) {

        // Se a posição não tem item
        if (!variable_instance_exists(items_inventario[i], "nome")) {
            // Se já tinha começado o bloco de ingredientes → para tudo
            if (iniciou) break;

            // Se ainda não começou → apenas continua procurando
            continue;
        }

        // Se tem item → começa o bloco e adiciona compactado no array
        iniciou = true;
        array_push(arr, items_inventario[i]);
    }

    return arr;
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
	adicionar_item = function (item) {
    // Verifica se há espaço livre
    var pos = primeiro_invalido();

    if (pos <= TAMANHO_MAXIMO_INVENTARIO - 1) {
        items_inventario[pos] = item;
        return pos; // ✅ retorna o índice onde adicionou o item
    }

    // Se o inventário estiver cheio
    if (array_length(items_inventario) == TAMANHO_MAXIMO_INVENTARIO) {
        return -1; // ✅ indica falha
    }

    // Caso o item seja novo e o inventário ainda tenha espaço
    var indice = encontrar_item(item);
    array_push(items_inventario, item);
    return array_length(items_inventario) - 1; // ✅ retorna a posição do item novo
}

    
    adicionar_item_com_indice = function(item, indice){
        if(indice < 0 or indice >= TAMANHO_MAXIMO_INVENTARIO or items_inventario[indice] != 0){
            return -1;
        }
        items_inventario[indice] = item;
        return 1;
    }
    
    trocar_item = function(indice1, indice2){
        if(indice1 < 0 or indice1 >= TAMANHO_MAXIMO_INVENTARIO or indice2 < 0 or indice2 >= TAMANHO_MAXIMO_INVENTARIO){
            return -1;
        }
        var _temp = items_inventario[indice1];
        items_inventario[indice1] = items_inventario[indice2];
        items_inventario[indice2] = _temp;
        return 1;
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
	dropar_item = function(_objeto_que_dropa,_direcao_horizontal ,_slots){
        if(_objeto_que_dropa.pontos_restauracao <= 0){
            return
        }
        for(var i = 0; i < array_length(items_inventario); i++){
            var item = items_inventario[i];
            if (item != 0 and instance_exists(_slots[i]) and _slots[i].is_selecionado){
                if(!layer_exists("items")){
                    layer_create(2, "items");
                }
                _objeto_dropado = instance_create_layer(
                (_objeto_que_dropa.x + _objeto_que_dropa.sprite_width * _direcao_horizontal*1.5),
                _objeto_que_dropa.y,
                "items",
                ds_map_find_value(global.mapa_item_objeto, items_inventario[i])
                );
            items_inventario[i] = 0;
            _objeto_que_dropa.pontos_restauracao--;
            return _objeto_dropado;
            }
        }
        return -1;
        
    }
	quantidade_itens = function() {
    var count = 0;
    for (var i = 0; i < array_length(items_inventario); i++) {
        if (items_inventario[i] != 0) {
            count++;
        }
    }
    return count;
}


}