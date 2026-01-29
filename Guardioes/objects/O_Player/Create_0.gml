andarConcreto=part_system_create(andar);
emissorC=part_emitter_create(andarConcreto);
if(room==Barco){
speed=1;
direction=0
}
	dist_objx=0;
	dist_objy=0;



camada_tileset = layer_get_id("tile_limite");
tile_id = layer_tilemap_get_id(camada_tileset);
global.tile_limite = tile_id;
pontos_restauracao = 4;
vel_move = 1.5;
cima = 0;
baixo = 0;
esquerda = 0;
direita = 0; 
is_andando = false;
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
animacao_frame = 0;carry_list = [
    o_caixa_de_madeira,
    Obj_Mastro,
    Obj_bandeira,
	Obj_Canhao,
	Obj_remo

];


obj_close = noone;

global.carregado = false;
perto = false;
sprcl = -1;
imgcl = -1;
obj_tipo_carregado = noone;

part_system_depth(andarConcreto, depth + 1);


O_inventario_hud.id_player = id;