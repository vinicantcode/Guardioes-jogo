andarConcreto=part_system_create(andar);
emissorC=part_emitter_create(andarConcreto);
particula_interval = 3
if(room==Barco){
speed=1;
direction=0
}
dist_objx=0;
dist_objy=0;
global.carry_permitido = false
global.interact_permitido = false
global.receita_disponivel = false
steps_for_scan = 3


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
area_interact_config = {
	width: 24,
	height: 24,
	distance: 2
}
enum facing_direction {
	NORTH,
	EAST,
	SOUTH,
	WEST
}

function get_facing_direction(){
	switch(sprite_index){
		case s_player_walk_direita:
			return facing_direction.EAST
		case s_player_walk_esquerda:
			return facing_direction.WEST
		case s_player_walk_baixo:
			return facing_direction.SOUTH
		case s_player_walk_cima:
			return facing_direction.NORTH
	}
}
last_dir = get_facing_direction()
last_interact_area = noone

function get_interact_area(){
	var _dir = get_facing_direction()
	if(_dir == last_dir and last_interact_area != noone){
		return last_interact_area
	}
	last_dir = _dir
	var _center_x = 0
	var _center_y = 0
	switch(_dir){
		case facing_direction.EAST:
			_center_x = x+ (area_interact_config.width/2  + (bbox_right-x))
			_center_y = y
			break
		case facing_direction.WEST:
			_center_x = x- (area_interact_config.width/2  + (bbox_right-x))
			_center_y = y
			break
		case facing_direction.NORTH:
			_center_x = x
			_center_y = y- (area_interact_config.height/2 + (bbox_bottom-y));
			break
		case facing_direction.SOUTH:
			_center_x = x
			_center_y = y+ (area_interact_config.height/2 + (bbox_bottom-y));
			break
	}

	var _area = {
		left:  _center_x-area_interact_config.width/2, 
		right: _center_x+area_interact_config.width/2,
		up:    _center_y-area_interact_config.height/2,
		down:  _center_y+area_interact_config.height/2
	}
	return _area
}

if(instance_exists(obj_controlador_camera) ){
	obj_controlador_camera.objeto_seguido = id;
}
animacao_frame = 0;
carry_list = [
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

function toggle_carregar(){
	if (global.carregado) {
		var _dir = get_facing_direction()
		switch(_dir){
			case facing_direction.EAST:
				instance_create_layer(x + dist_objx, y, "instances", obj_tipo_carregado);
				break
			case facing_direction.WEST:
				instance_create_layer(x -dist_objx, y, "instances", obj_tipo_carregado);
				break
			case facing_direction.NORTH:
				instance_create_layer(x, y-dist_objy, "instances", obj_tipo_carregado);
				break
			case facing_direction.SOUTH:
				instance_create_layer(x, y+dist_objy, "instances", obj_tipo_carregado);
				break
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
}

function restaurar(){
	O_Gerencia_Itens.inventario.receita_restaurar_generico();
}

part_system_depth(andarConcreto, depth + 1);

O_inventario_hud.id_player = id;
interactables_in_range = []


alarm[2] = steps_for_scan