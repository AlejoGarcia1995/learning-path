Algoritmo EJERCICIO5
	//Crear un array bidimensional de 5 filas y 5 columnas, inicializado con números aleatorios
	//(función azar), de 0 a 9. Pedir por consola un valor de 0 a 9, y mostrar cuántas veces
	//aparece ese número en el array (entero). Escribir en consola también el array.
	//Resultado (ejemplo, con el número 5):
	//5 6 2 0 5
	//6 9 5 4 6
	//3 0 8 7 3
	//0 1 8 2 6
	//0 9 8 6 7
	//El número 5 aparece 3 veces
	
	Definir arreglo, numUsuario, i, fila, columna, contador Como Entero
	Dimensionar arreglo[5,5]
	
	contador = 0
	fila = 0
	columna = 0
	numUsuario = 0
	i = 0
	
	Para fila = 0 Hasta 4 Con Paso 1 Hacer
		Para columna = 0 hasta 4 Con Paso 1 Hacer
			arreglo[fila, columna] = azar(10)
			Escribir arreglo[fila, columna] Sin Saltar
		FinPara
		Escribir ""
	FinPara
	
	Escribir "Ingresar numero para identificar cuantas veces se repite."
	Leer numUsuario
	
	Para fila = 0 Hasta 4 Con Paso 1 Hacer
		Para columna = 0 hasta 4 Con Paso 1 Hacer
			si numUsuario = arreglo[fila, columna] Entonces
				contador = contador + 1
			FinSi
		FinPara
	FinPara
	
	Escribir "La cantidad de veces que aparece el numero ", numUsuario, " son ", contador, " veces"
FinAlgoritmo
