randomise()

function get_full_file_string(_fileid){
	var _full_string = ""
	while(!file_text_eof(_fileid)){
		var _line = file_text_readln(_fileid)
		_full_string += _line
	}
	return _full_string
}

function get_quizz_info(_filename){
	var _file = file_text_open_read(QUIZZ_DIR+_filename)
	if(_file == -1){
		return -1
	}
	var _string = get_full_file_string(_file)
	file_text_close(_file)
	return json_parse(_string)
}

function get_quizz_info_by_index(_azulejo_id, _index){
	var _foldername = get_azulejo_file_name(_azulejo_id)
	return get_quizz_info(_foldername+"/quizz_" + string(_index)+ ".json")
}

function get_random_quizz(_azulejo_id){
	var _foldername = get_azulejo_file_name(_azulejo_id)
	var _num_quizzes = get_num_quizzes_on_folder(_foldername)
	var _index = irandom_range(0, _num_quizzes-1)
	var _quizz = get_quizz_info_by_index(_azulejo_id, _index)
	return _quizz
}

function get_num_quizzes_on_folder(_foldername){
	var _count = 0
	var _file = file_find_first(QUIZZ_DIR+_foldername+"/*.json", 0)
	while(_file != ""){
		_count++
		_file = file_find_next()
	}
	file_find_close()
	return _count
}

function get_azulejo_file_name(_azulejo_id){
	if(_azulejo_id > array_length(global.quizzes_folders)-1){
		return ""
	}
	return global.quizzes_folders[_azulejo_id]
}

function create_quiz(_azulejo, _moldura, _pergunta, _resposta,  alt_a, alt_b, alt_c, alt_d){
	array_push(
				o_conteiner_papel.objetos, {
					objeto:  obj_controlador_quiz,
					objeto_x: o_conteiner_papel.x,
					objeto_y: o_conteiner_papel.y,
					objeto_variaveis: {
							azulejo: _azulejo,
							texto:	 _pergunta,
							resposta: _resposta,
							alternativas: [alt_a, alt_b, alt_c, alt_d],
							padding: 10,
							moldura: _moldura
					}
				}
			  );
}