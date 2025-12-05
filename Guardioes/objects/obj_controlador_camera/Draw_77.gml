gpu_set_blendenable(false);
var _scale = window_get_width()/camera_w
var frac_x = frac(camera_x);
frac_x = floor(frac_x * 1000) / 1000; // 3 casas decimais fixas
var frac_y = frac(camera_y);
frac_y = floor(frac_y * 1000) / 1000;
draw_surface_ext(
	application_surface,
	0 - (frac_x*_scale),
	0 - (frac_y*_scale),
	_scale,
	_scale,
	0,
	c_white,
	1
);



gpu_set_blendenable(true);

