if(texto_pergunta != "" and !instance_exists(obj_controlador_quiz) and obj_mundo.azulejos_pegos[azulejo_id]){
	create_quiz(
				azulejo_id,
				spr_moldura_quiz,
				texto_pergunta,
				alternativa_certa,
				"a",
				"b",
				"c",
				"d"
			   )
}