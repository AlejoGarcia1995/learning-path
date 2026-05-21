Algoritmo EJERCICIO2
	//Crear un array e inicializarlo con 5 números pedidos por consola (enteros). Una vez
	//guardados, buscar cuál es el número mayor. Escribir en consola el array, y devolver cuál
	//es el número mayor (entero).
	//Resultado (ejemplo):
	//6 23 9 45 18
	//El número mayor del array es el 45
	
	Definir vec Como Entero
	Definir i, valorIngresado, valorComparado Como Entero
	Dimensionar vec[5]
	
	i = 0
	valorComparado = 0
	valorIngresado = 0
	
	Para i = 0 Hasta 4 Con Paso 1 Hacer
		vec[i] = 0
	FinPara
	
	Escribir "Ingresar 5 valores para ver cual es mas grande."
	
	Para i = 0 hasta 4 Con Paso 1 Hacer
		Escribir "Ingresa: " Sin Saltar
		Leer vec[i]
	FinPara
	
	Escribir "Arreglo: " Sin Saltar
	Para i = 0 Hasta 4 Con Paso 1 Hacer
		Escribir vec[i], " " Sin Saltar
	FinPara
	
	Para i = 0 Hasta 4 Con Paso 1 Hacer
		valorIngresado = vec[i]
		si valorIngresado >= valorComparado Entonces
			valorComparado = valorIngresado
		FinSi
	FinPara
	
	Escribir " "
	Escribir "El valor de mayor tamaño es el: ", valorComparado
	
FinAlgoritmo
