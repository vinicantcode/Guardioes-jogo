function Item(_nome, _sprite, _sprite_mostravel = undefined) constructor{
	nome = _nome;
	sprite = _sprite;
	sprite_close_up = _sprite_mostravel;
	static set_quantidade = function(_quantidade){
		quantidade = _quantidade;
	}
}