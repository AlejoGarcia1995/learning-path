Algoritmo EJERCICIO4
	//Pedir un número (entero) y calcular su factorial (entero) 
	//Recordatorio: el factorial de un número se calcula multiplicando los números desde el 
	//1 hasta el propio número, incluidos los números intermedio
	
	Definir numeroUsuario, i, j, resultado Como real
	numeroUsuario = 0
	i = 0
	j = 1
	resultado = 0
	
	Escribir "ingresar un numero: "
	Leer numeroUsuario
	
	Repetir
		i = i + 1
		resultado = j * i
		j = resultado
	Hasta Que i >= numeroUsuario
	Escribir resultado
FinAlgoritmo
