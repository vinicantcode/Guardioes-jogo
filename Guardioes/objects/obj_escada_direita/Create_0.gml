// Inherit the parent event
event_inherited();
var altura = 0;
var bbox_left_limite = bbox_left+1;
for(var i = bbox_bottom; i >= bbox_top; i-=2){
	if(collision_point(bbox_left_limite, i, id, true, false)){
		altura = ceil(bbox_bottom - i);
		break;
	}
}
escada_sentido = altura/ sqrt(sqr(sprite_width)+sqr(altura));
