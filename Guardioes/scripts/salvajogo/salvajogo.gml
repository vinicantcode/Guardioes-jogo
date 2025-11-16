function salvajogo(save) {
    var _file;
    switch (save) {
        case 1: _file = file_text_open_write("save1.txt"); break;
        case 2: _file = file_text_open_write("save2.txt"); break;
        case 3: _file = file_text_open_write("save3.txt"); break;
    }

    var _struct = {
        x: O_Player.x,
        y: O_Player.y,
        rm: room
    };

    var _string = json_stringify(_struct);

    file_text_write_string(_file, _string);
    file_text_close(_file);
}

function carregajogo(save) {
    var _file;

    switch (save) {
        case 1: _file = file_text_open_read("save1.txt"); break;
        case 2: _file = file_text_open_read("save2.txt"); break;
        case 3: _file = file_text_open_read("save3.txt"); break;
    }

    var _json = "";
    while (!file_text_eof(_file)) {
        _json += file_text_read_string(_file);
    }
    file_text_close(_file);

    var _struct = json_parse(_json);

    global.carregado_x = _struct.x;
    global.carregado_y = _struct.y;
    global.carregado_room = _struct.rm;


    global.deve_carregar = true;

    room_goto(global.carregado_room);
}
