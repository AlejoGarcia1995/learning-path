Algoritmo EJERCICIO8
	//Crear un array bidimensional de 3 filas y 4 columnas, que va a representar un edificio de
	//3 plantas, cada una de ellas con 4 pisos. Inicializar el array con valores aleatorios(función
	//azar), de 1 a 5 (incluidos). Mostrar el array por consola, y decir cuántos vecinos hay en
	//cada planta.
	//Resultado (ejemplo):
	//1 3 2 2 ? Esta sería la planta 3
	//1 2 1 5
	//2 4 2 1 ? Esta sería la planta 1
	//El número de vecinos en la planta 3 es: 8
	//El número de vecinos en la planta 3 es: 9
	//El número de vecinos en la planta 3 es: 9
	
	Definir arreglo, vecinos, valorAzar, fila, columna, sumaVecion Como Entero
	Dimensionar arreglo[3,4]
	
	fila = 0
	columna = 0
	vecinos = 0
	valorAzar = 0
	sumaVecion = 0
	
	Para fila = 0 Hasta 2 Con Paso 1 Hacer
		Para columna = 0 Hasta 3 Con Paso 1 Hacer
			arreglo[fila, columna] = 0
		FinPara
	FinPara
	
	Para fila = 0 Hasta 2 Con Paso 1 Hacer
		Para columna = 0 Hasta 3 Con Paso 1 Hacer
			valorAzar = azar(6)
			si (valorAzar > 0) Y (valorAzar <= 5) Entonces
				arreglo[fila, columna] = valorAzar
			SiNo 
				si valorAzar = 0 Entonces
					valorAzar = valorAzar + 1
					arreglo[fila, columna] = valorAzar
				FinSi
			FinSi
			Escribir arreglo[fila, columna] Sin Saltar
		FinPara
		Escribir ""
	FinPara
	
	Para fila = 0 Hasta 2 Con Paso 1 Hacer
		Para columna = 0 Hasta 3 Con Paso 1 Hacer
			vecinos = arreglo[fila, columna]
			sumaVecion = sumaVecion + vecinos
		FinPara
		Escribir "el numero de vecinos en la planta ", (fila +1), " es: ", sumaVecion
		sumaVecion = 0
	FinPara
	
	
FinAlgoritmo
