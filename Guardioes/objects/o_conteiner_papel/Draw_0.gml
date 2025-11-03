draw_self();

var origem_x = x - sprite_width/2;
var origem_y = y - sprite_height/2;
//var borda = 2;
var padding = 4;
var altura = string_height(texto);
var texto_x = origem_x + padding * 2;
var texto_y = origem_y + padding * 2;

draw_set_font(f_bonita);
draw_set_colour(c_black);

//draw_set_halign(fa_center);
//draw_set_valign(fa_middle);


draw_text_ext(texto_x, texto_y, texto, altura, sprite_width - padding * 2);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white)