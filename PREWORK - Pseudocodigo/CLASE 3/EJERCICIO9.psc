Algoritmo EJERCICIO9
	//Dibuja la X del cuadrado. Pedir el tamaño del lado de un cuadrado (entero) y dibujar la
	//"X" de ese cuadrado mediante "*"
	//Pista1: Se necesita un "Para" anidado.
	//Pista2: Se dibuja un "*" cuando:
	//- (altura = ancho) O (lado + 1 = ancho + alto)
	//En otro caso, se dibuja un " "
	//Nota: al Escribir, recordad que podéis añadir "Sin Saltar" para que siga escribiendo en
	//la misma línea
	
	Definir n, fila, columna Como Entero
	n = 0 
	fila = 0
	columna = 0
	
	Escribir "introduce el tamaño del lado del cuadrado (N): "
	Leer n
	
	si n > 0 Entonces
		Para fila <- 1 Hasta n Hacer
			
			Para columna <- 1 Hasta n Hacer
				si (fila = columna)o (fila + columna = n + 1) Entonces
					Escribir "*" Sin Saltar
				SiNo
					Escribir " " Sin Saltar
				FinSi
			FinPara
			
			Escribir ""
			
		FinPara
	SiNo
		Escribir "El tamaño debe ser un numero positivo."
	FinSi
	
FinAlgoritmo
