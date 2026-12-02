var _info = os_get_info()
global.is_mobile = false
if(_info[?"mobile"]){
	global.is_mobile = true
}
ds_map_destroy(_info)