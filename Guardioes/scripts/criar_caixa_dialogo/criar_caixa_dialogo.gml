function criar_caixa_dialogo(_x, _y, width, height, texto){
var sprite = s_caixa_dialogo;
var origem_x = _x+sprite_width/2;
var origem_y = _y-height-sprite_height/2;
//var sprite_altura = sprite_get_height(s_caixa_dialogo);
//var sprite_largura = sprite_get_width(s_caixa_dialogo);
draw_sprite_stretched(sprite, 0, origem_x, origem_y, width, height);

var padding = 4;


var largura_max = (width - padding*3);
var lines = wrap_lines(texto, largura_max);
var line_qty = array_length(lines);

var letter_height = string_height("A");
var area_texto_y = (height - padding*2);
var total_height = line_qty * letter_height;

var texto_scale_y = (total_height > area_texto_y)
        ? area_texto_y / total_height
        : 1;

var texto_scale_x = 1//min(1, largura_max / string_width(texto));
var texto_x = origem_x + padding * 3;
var texto_y = origem_y + padding * 2;

//draw_set_valign(fa_bottom)
//draw_set_halign(fa_right)
draw_set_font(f_basica);
draw_set_colour(c_black);
//draw_set_halign(fa_center);
//draw_set_valign(fa_middle);

// draw manually line by line (this avoids GM's hidden bugs)
for (var i = 0; i < line_qty; i++) {
    draw_text_transformed(
        texto_x,
        texto_y + (i * letter_height * texto_scale_y),
        lines[i],
        texto_scale_y,
        texto_scale_y,
        0
    );
}


//draw_text_ext_transformed(texto_x, texto_y, texto, letter_height, largura_max, texto_scale_x, texto_scale_y, 0);

draw_set_valign(fa_top)
draw_set_halign(fa_left)
}