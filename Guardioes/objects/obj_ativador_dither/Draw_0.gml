//shader_set(shd_dither4x4)
gpu_set_tex_filter(true);
shader_set(shd_dither4x4_grayscale)

draw_sprite(s_menu_background, 0, 0, 0)
//draw_sprite_ext(s_menu_background, 0, 0, 0, 1, 1, 0, 0, 1);
shader_reset();
shader_reset();
gpu_set_tex_filter(false);