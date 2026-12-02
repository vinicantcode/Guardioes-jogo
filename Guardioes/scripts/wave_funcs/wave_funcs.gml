
function get_point_in_wave(_speed, _magnetude){
	return floor(sin((current_time/10000)*_speed)*_magnetude);
}