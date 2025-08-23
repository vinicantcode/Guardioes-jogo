function Item(_nome, _sprite) constructor{
	nome = _nome;
	sprite = _sprite;
	
	static set_quantidade = function(_quantidade){
		quantidade = _quantidade;
	}
}