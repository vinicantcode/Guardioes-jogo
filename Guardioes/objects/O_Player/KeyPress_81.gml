// SE JÁ ESTÁ CARREGANDO → soltar
if (global.carregado) {
	if(sprite_index=s_player_walk_direita){
    instance_create_layer(x + dist_objx, y, "instances", obj_tipo_carregado);
	}else if(sprite_index=s_player_walk_esquerda){
    instance_create_layer(x -dist_objx, y, "instances", obj_tipo_carregado);
	}else if(sprite_index=s_player_walk_cima){
    instance_create_layer(x, y-dist_objy, "instances", obj_tipo_carregado);
	}else if(sprite_index=s_player_walk_baixo){
    instance_create_layer(x, y+dist_objy, "instances", obj_tipo_carregado);
	}
    global.carregado = false;
    return;
}



// SE NÃO ESTÁ CARREGANDO → tentar pegar
if (obj_close != noone && instance_exists(obj_close)) {

    if (point_distance(x, y, obj_close.x, obj_close.y) < 32) {

        // guarda qual tipo estamos carregando
        obj_tipo_carregado = obj_close.object_index;

        // >>>> AQUI adiciona o sprcl e imgcl <<<<
        sprcl = obj_close.sprite_index;
        imgcl = obj_close.image_index;

        alarm[0] = 3;
        perto = true;
        global.carregado = true;
    }
}
