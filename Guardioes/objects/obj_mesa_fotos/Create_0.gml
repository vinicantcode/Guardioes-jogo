is_showing_foto = false
sprite_w = sprite_get_width(spr_foto)
sprite_h = sprite_get_height(spr_foto)
var _center_x = display_get_gui_width()/2
var _center_y = display_get_gui_height()/2
area = {
	center_x: _center_x,
	center_y: _center_y,
	left: _center_x - sprite_w/2,
	top: _center_y - sprite_h/2,
	right: _center_x + sprite_w/2,
	bottom: _center_y + sprite_h/2
	
}

function interagir(){
	if(spr_foto == noone){
		return
	}
	if(global.is_touch_control_enabled){
		global.is_touch_control_enabled = false
	}
	//array_push(o_conteiner_papel.sprites, {
	//	sprite: spr_foto,
	//	sprite_x: area.center_x,
	//	sprite_y: area.center_y
	//})
	is_showing_foto = true
}