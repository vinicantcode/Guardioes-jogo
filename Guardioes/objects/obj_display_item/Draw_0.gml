if(sprite == noone){
	draw_self();
	exit;
}
var in_sprite_width  = sprite_get_width(sprite);
var in_sprite_height = sprite_get_height(sprite);
var padding_w = 2*2 * floor(in_sprite_width/sprite_width);
var paddin_h = 2*2 * floor(in_sprite_height/sprite_height);
var new_x = x - (in_sprite_width + padding_w)/2;
var new_y = y - (in_sprite_height + paddin_h)/2;

draw_sprite_stretched(sprite_index, 0, new_x, new_y, in_sprite_width + padding_w, in_sprite_height + paddin_h);
draw_sprite(sprite, 0, x, y);
