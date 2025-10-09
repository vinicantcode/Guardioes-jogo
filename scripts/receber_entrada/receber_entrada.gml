function receber_entrada() 
{
	var l48401C94_0;
l48401C94_0 = keyboard_check(ord("A"));
if (l48401C94_0)
{
	esquerda = 1;
}

	var l460BBA2D_0;
l460BBA2D_0 = keyboard_check(ord("D"));
if (l460BBA2D_0)
{
	direita = 1;
}

	var l21056C16_0;
l21056C16_0 = keyboard_check(ord("W"));
if (l21056C16_0)
{
	cima = 1;
}

	var l36232789_0;
l36232789_0 = keyboard_check(ord("S"));
if (l36232789_0)
{
	baixo = 1;
}
}