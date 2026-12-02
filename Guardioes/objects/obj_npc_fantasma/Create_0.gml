// Inherit the parent event
ghost_offset_y = 0
if(obj_mundo.quizes_passados[azulejo_id]){
	alarm[2] = 5;
}
event_inherited();

quizz = -1
get_quizz_aleatorio()

if(quizz == -1){
	show_message("Quizz {"+string(quizz_file_name)+","+string(azulejo_id)+"} não encontrado")
	instance_destroy(id)
}

quiz_end = function(){
	alarm[1] = 5;
	if(instance_exists(obj_controlador_jornal)){
		obj_controlador_jornal.limpar();
	}
	global.is_touch_control_enabled = true
}

function interagir(){
	if(!instance_exists(obj_controlador_quiz) and obj_mundo.azulejos_pegos[azulejo_id]){
		create_quiz(
					azulejo_id,
					spr_moldura_quiz,
					quizz.pergunta +"\n" 
					+ "A- "+quizz.opcoes[0] +"\n"
					+ "B- "+quizz.opcoes[1] +"\n"
					+ "C- "+quizz.opcoes[2] +"\n"
					+ "D- "+quizz.opcoes[3],
					quizz.alternativa_certa,
					"A",
					"B",
					"C",
					"D"
				   )
		global.is_touch_control_enabled = false
	}
}
function get_quizz_aleatorio(){
	quizz = {}
	if(string_trim(quizz_file_name) != ""){
		quizz = get_quizz_info(quizz_file_name)
	} else {
		quizz = get_random_quizz(azulejo_id)
	}
	return quizz
}