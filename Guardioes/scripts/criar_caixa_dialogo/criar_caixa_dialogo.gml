function criar_caixa_dialogo(_x, _y, width, height, texto){
var sprite = s_caixa_dialogo;
var origem_x = _x+sprite_width/2;
var origem_y = _y-height-sprite_height/2;
//var sprite_altura = sprite_get_height(s_caixa_dialogo);
//var sprite_largura = sprite_get_width(s_caixa_dialogo);
draw_sprite_stretched(sprite, 0, origem_x, origem_y, width, height);

var padding = 4;
var altura = string_height(texto);
var texto_x = origem_x + padding * 3;
var texto_y = origem_y + padding * 2;
//draw_set_valign(fa_bottom)
//draw_set_halign(fa_right)
draw_set_font(f_basica);
draw_set_colour(c_black);
//draw_set_halign(fa_center);
//draw_set_valign(fa_middle);


draw_text_ext_transformed(texto_x, texto_y, texto, altura, width - padding * 3, 0.5, 0.5, 0);

draw_set_valign(fa_top)
draw_set_halign(fa_left)
}