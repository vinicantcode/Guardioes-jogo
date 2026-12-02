gpu_set_blendenable(false);

var _scale = is_desktop ? window_get_width() / camera_w : pixel_scale;
var frac_x = frac(camera_x);
var frac_y = frac(camera_y);
draw_surface_ext(
	application_surface,
	0 -(frac_x*_scale),
	0 -(frac_y*_scale),
	_scale,
	_scale,
	0,
	c_white,
	1
);

gpu_set_blendenable(true);