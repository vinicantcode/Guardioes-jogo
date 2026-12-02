var _area = get_interact_area()

interactables_in_range  = collision_rectangle(
	_area.left,
	_area.up,
	_area.right,
	_area.down,
	[obj_interagivel, obj_npc_fantasma],
	false,
	false
)

var _carryable  = collision_rectangle(
	_area.left,
	_area.up,
	_area.right,
	_area.down,
	carry_list,
	false,
	false
)

if(_carryable != noone){
	global.carry_permitido = true
} else {
	global.carry_permitido = false
}

if(interactables_in_range != noone){
	global.interact_permitido = true
} else {
	global.interact_permitido = false
}

global.receita_disponivel = O_Gerencia_Itens.inventario.receita_disponivel()

alarm[2] = steps_for_scan