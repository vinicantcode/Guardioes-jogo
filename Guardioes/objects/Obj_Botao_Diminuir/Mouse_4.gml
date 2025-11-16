
switch(Tipo){
	case 1:
	global.current_gain -= 0.05;
	audio_set_master_gain(0, clamp(global.current_gain, 0, 1));
	break;
	case 2:
	//global.forca_escuro+=0.05;
	//global.forca_claro-=0.05;
	break;
	case 3:
	global.TrilhaSonora-=0.05;
	audio_sound_gain(sfx_teste, global.TrilhaSonora);
	break;
}