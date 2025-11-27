//camera_x = lerp(camera_x, O_Player.x, 0.1);
camera_y = lerp(camera_y, O_Player.y- camera_h/2, 0.05);
camera_x = lerp(camera_x, O_Player.x- camera_w/2, 0.05);
//+ lengthdir_x(look, O_Player.direction)
camera_x = clamp(camera_x, 0, room_width  - camera_w);
camera_y = clamp(camera_y, 0, room_height - camera_h);
camera_set_view_pos(camera, camera_x, camera_y);

