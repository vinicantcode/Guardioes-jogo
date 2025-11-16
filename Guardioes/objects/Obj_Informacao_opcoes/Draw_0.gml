switch(Variacao){
case 1:
draw_set_font(f_basica);
draw_text(x,y, "Lorem_ipsum"/*(global.forca_claro-global.forca_escuro+1)*50*/);
break;
case 2:
global.current_gain=clamp(global.current_gain,0, 1);
draw_set_font(f_basica);
draw_set_halign(fa_center);
draw_text(x,y, global.current_gain*100);
break;
case 3:
global.TrilhaSonora=clamp(global.TrilhaSonora,0, 1);
draw_set_font(f_basica);
draw_text(x,y, (global.TrilhaSonora)*100);
break;
}