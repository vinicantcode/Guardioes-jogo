if(!instance_exists(obj_controlador_quiz) and obj_mundo.azulejos_pegos[azulejo_id]){
	create_quiz(
				azulejo_id,
				spr_moldura_quiz,
				"por que?",
				alternativa.a,
				"porque sim",
				"não",
				"talvez",
				"obrigado"
			   )
}