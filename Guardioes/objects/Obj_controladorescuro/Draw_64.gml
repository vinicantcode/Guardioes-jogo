global.forca_escuro = clamp(global.forca_escuro, 0, 1);

draw_set_color(c_black);
draw_set_alpha(global.forca_escuro);
draw_rectangle(0, 0, display_get_width(), display_get_height(), false);
draw_set_alpha(1);
