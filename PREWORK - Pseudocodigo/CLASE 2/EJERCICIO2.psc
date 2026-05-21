Algoritmo EJERCICIO2
	//Pedir una letra (texto) por pantalla y decir si es una vocal a, e, i, o, u (texto). 
	
	Definir letra Como Caracter
	letra = ""
	
	Escribir "Introducir una letra: "
	Leer letra
	
	Segun letra hacer
		"a": Escribir "Es vocal: ", letra
		"e": Escribir "Es vocal: ", letra
		"i": Escribir "Es vocal: ", letra
		"o": Escribir "Es vocal: ", letra
		"u": Escribir "Es vocal: ", letra
		De Otro Modo:
			Escribir "La letra no es vocal es: " letra
	FinSegun
	
FinAlgoritmo
