Algoritmo EJERCICIO6
	//Pedir un número (entero) y calcular qué números desde el 1 hasta el propio número
	//son múltiplos de 2 y 3.
	//Recordatorio: un número es múltiplo de 2 si al dividir por 2, el resto es 0; y es múltiplo
	//de 3 si al dividir por 3, el resto es 0
	//Ejemplo: dado el número 15, los números múltiplos de 2 y 3 hasta 15 son 6 y 12 (resto
	//0 en ambas divisiones)
	
	Definir numeroUsuario, i Como Entero
	numeroUsuario = 0
	i = 0
	
	Escribir "ingresar numero: "
	Leer numeroUsuario
	
	Para i = 1 Hasta numeroUsuario Hacer
		si (i mod 2 = 0) o (i mod 3 = 0) 
			Escribir i, " " Sin Saltar
		FinSi
	FinPara
FinAlgoritmo
