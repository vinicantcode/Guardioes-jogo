radio_index = 50;
dialogue_bbox_left = bbox_left - radio_index;
dialogue_bbox_right = bbox_right + radio_index;
dialogue_bbox_top = bbox_top - radio_index;
dialogue_bbox_bottom = bbox_bottom + radio_index;
ativado = false;
width = 80;
height = 80;
padding = 4;

var sprite = s_caixa_dialogo;
var escala_x = width/sprite_get_width(sprite);
var escala_y = height/sprite_get_height(sprite);
origem_x = x+sprite_width/2;
origem_y = y-height-sprite_height/2;
//var sprite_altura = sprite_get_height(s_caixa_dialogo);
//var sprite_largura = sprite_get_width(s_caixa_dialogo);


var largura_max = (width - padding*escala_x);
var lines = largura_max / string_width(texto)
//wrap_lines(texto, largura_max);
var line_qty = array_length(lines);

var letter_height = string_height("A");
var area_texto_y = (height - padding*escala_y);
var total_height = line_qty * letter_height;




texto_scribble = scribble(texto).starting_format("f_basica", c_black).fit_to_box(largura_max, area_texto_y, false, 0.5)
typist = scribble_typist().in(1,0);