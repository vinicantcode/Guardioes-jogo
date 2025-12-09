// Atualiza tamanho do visor se estiver na sala Barco
if (room == Barco)
{
    var cam = camera;

    var room_h = room_height;
    var cam_w = camera_get_view_width(cam);

    // garante que o visor permanece igual à sala
    camera_set_view_size(cam, cam_w, room_h);
}

// Atualiza posição atual da câmera
camera_x = camera_get_view_x(camera);
camera_y = camera_get_view_y(camera);
camera_w = camera_get_view_width(camera);
camera_h = camera_get_view_height(camera);

/// ---- CÂMERA SEGUINDO PLAYER ----
/// Substitua PLAYER pelo nome do objeto do player

if (instance_exists(O_Player))
{
    // Calcula posição desejada
    var alvo_x = O_Player.x - camera_w * 0.5;
    var alvo_y = O_Player.y - camera_h * 0.5;

    // Suavização (lerp)
    camera_x = lerp(camera_x, alvo_x, 0.05);
    camera_y = lerp(camera_y, alvo_y, 0.05);

    // Impede câmera de sair da sala
    camera_x = clamp(camera_x, 0, room_width  - camera_w);
    camera_y = clamp(camera_y, 0, room_height - camera_h);

    // Aplica posição final
    camera_set_view_pos(camera, camera_x, camera_y);
}

