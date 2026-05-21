Algoritmo EJERCICIO6
	// Crear un array bidimensional de 4 filas y 4 columnas, inicializado con números aleatorios
	//(función azar), de 0 a 9. Crear un nuevo array bidimensional, donde las filas del array
	//anterior sean ahora las columnas. Mostrar el array bidimensional inicial por pantalla y,
	//a continuación, el nuevo array.
	//Resultado (ejemplo):
	//5 6 2 0
	//6 9 5 4
	//3 0 8 7
	//0 1 8 2
	
	//5 6 3 0
	//6 9 0 1
	//2 5 8 8
	//0 4 7 2
	
	Definir arreglo, arreglo2, fila, columna Como Entero
	Dimensionar arreglo[4,4], arreglo2[4,4]
	
	fila = 0
	columna = 0
	
	Para fila = 0 hasta 3 Con Paso 1 Hacer
		Para columna = 0 Hasta 3 Con Paso 1 Hacer
			arreglo[fila, columna] = azar(10)
			Escribir arreglo[fila, columna] Sin Saltar
		FinPara
		Escribir ""
	FinPara
	
	Escribir ""
	
	Para fila = 0 hasta 3 Con Paso 1 Hacer
		Para columna = 0 Hasta 3 Con Paso 1 Hacer
			arreglo2[columna, fila] = arreglo[fila,columna]
			Escribir arreglo[columna, fila] Sin Saltar
		FinPara
		Escribir ""
	FinPara
FinAlgoritmo
