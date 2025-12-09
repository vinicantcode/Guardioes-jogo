// Distância de olhar da câmera (se você usa isso depois)
look = 64;

// Pega a câmera do view 0
camera = view_camera[0];

// Pega posição e tamanho iniciais do visor
camera_x = camera_get_view_x(camera);
camera_y = camera_get_view_y(camera);
camera_w = camera_get_view_width(camera);
camera_h = camera_get_view_height(camera);

// Se a room for "Barco", ajusta altura do visor
if (room == Barco) {

    var room_h = room_height;                 // altura da sala
    var cam_w = camera_get_view_width(camera); // largura atual do visor

    // Ajusta tamanho do visor mantendo a largura e igualando a altura à da sala
    camera_set_view_size(camera, cam_w, room_h);

    // Atualiza a variável local camera_h para refletir a mudança
    camera_h = room_h;
}
