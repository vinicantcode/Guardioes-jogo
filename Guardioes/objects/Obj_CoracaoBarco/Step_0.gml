if(barco!=noone){
vida1= variable_instance_get(barco,"vida");
if(vida1<def or layer_get_visible("Tela_Derrota")
){
b=Sprite112;	
}else{
	b=Sprite111;
	
}
}
var cam = view_camera[0];
var cx = camera_get_view_x(cam);
var cy = camera_get_view_y(cam);
switch(def){
	case 1:
	
x = cx + 20;
y = cy + 20;
break;
case 2:
x = cx + 80;
y = cy + 20;
break;
case 3:
x = cx + 140;
y = cy + 20;
break;
}
