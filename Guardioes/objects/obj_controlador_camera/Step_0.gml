var limite = 180;
meio_x = camera_get_view_x(camera) + camera_get_view_width(camera) * 0.5;
meio_y = camera_get_view_y(camera) + camera_get_view_height(camera) * 0.5;


// vetor com os objetos que você quer afetar
var objetos = [
    obj_placa,
    obj_npc_fantasma,
    o_npc_rua1
];

for (var i = 0; i < array_length(objetos); i++) {
    with (objetos[i]) {
        // distância direta até o centro da câmera
        if (point_distance(x, y,
                           obj_controlador_camera.meio_x,
                           obj_controlador_camera.meio_y) > limite) {
            visible = false;
        } else {
            visible = true;
        }
    }
}
