function checa_overlap(inst1, inst2){
	if (inst1.bbox_right > inst2.bbox_left &&
        inst1.bbox_left < inst2.bbox_right &&
        inst1.bbox_bottom < inst2.bbox_top &&
        inst1.bbox_top > inst2.bbox_bottom){
		return instance_get_id	
	}
}