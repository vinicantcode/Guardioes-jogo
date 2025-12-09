/// @desc Function Description
/// @param {any*} _nome Description
/// @param {any*} _sprite Description
/// @param {any*} _texto Description
/// @param {real} [_num_pagina]=-1 Description
/// @param {any*} [_sprite_mostravel] Description
function papel(_nome, _sprite, _texto, _num_pagina = -1, _sprite_mostravel = undefined) : Item (_nome, _sprite, _sprite_mostravel) constructor {
	texto = _texto;
	num_pagina = _num_pagina;
}