global.forca_claro = clamp(global.forca_claro, 0, 1);

draw_set_color(c_white);
draw_set_alpha(global.forca_claro);
draw_rectangle(0, 0, display_get_width(), display_get_height(), false);
draw_set_alpha(1);
