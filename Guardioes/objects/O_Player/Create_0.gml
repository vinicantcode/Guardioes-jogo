//if( instance_exists(obj_controlador_camera)){
//	obj_controlador_camera.objeto_seguido = id;
//}
camada_tileset = layer_get_id("tile_limite");
tile_id = layer_tilemap_get_id(camada_tileset);
pontos_restauracao = 4;
vel_move = 2;
cima = 0;
baixo = 0;
esquerda = 0;
direita = 0; 
ultima_direcao_horizontal = 1;
ultima_direcao_vertical = 1;
hmove = 0;
hmove_final = 0;
vmove = 0;
vmove_final = 0;
player_prox_dir = {
	fhmove : 0,
	fvmove : 0
};
if(instance_exists(obj_controlador_camera) ){
	obj_controlador_camera.objeto_seguido = id;
}
