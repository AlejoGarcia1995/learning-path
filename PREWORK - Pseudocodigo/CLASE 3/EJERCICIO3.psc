Algoritmo EJERCICIO3
	//Pedir un número por consola (entero) y escribir todos los números impares, en orden 
	//decreciente, desde ese número hasta el 1. 
	//Ejemplo: si el número introducido es el 23, se escribirían el: 23, 21, 19, 17, ?, 5, 3, 1 
	
	Definir numeroUsuario, i, almacen Como Entero
	numeroUsuario = 0
	i = 0
	almacen = 0
	
	Escribir "ingresar un numero: "
	Leer numeroUsuario
	
	
	Repetir
		si numeroUsuario mod 2 <> 0 Entonces
			i = numeroUsuario
			Escribir i, ", " Sin Saltar
			numeroUsuario = i - 1
		sino
			numeroUsuario = numeroUsuario - 1
		FinSi
	Hasta Que numeroUsuario = 1
	Escribir 1 Sin Saltar
	
FinAlgoritmo
