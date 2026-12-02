if (ativado) {
    var _cam = view_camera[0];
    var _x = camera_get_view_x(_cam);
    var _y = camera_get_view_y(_cam);

    draw_set_alpha(0.75);
    draw_set_colour(c_black);
    draw_rectangle(
        _x, _y,
        _x + camera_get_view_width(_cam),
        _y + camera_get_view_height(_cam),
        false
    );
    draw_set_colour(c_white);
    draw_set_alpha(1);
}