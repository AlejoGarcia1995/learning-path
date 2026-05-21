Algoritmo EJERCICIO1
	//Pedir un número (entero) por pantalla y decir si es múltiplo de 2 y de 3 a la vez (texto). 
	//Recordatorio: un número (número 1) es múl plo de otro (número2) si al dividir el primero por el segundo, el RESTO de la división es 0. 
	
	Definir numero1 Como Entero
	numero1 = 0
	
	Escribir "Ingresar un numero: "
	Leer numero1
	
	si (numero1 mod 2 = 0) Y (numero1 mod 3 = 0) Entonces
		Escribir "El numero es multiplo de 2 y 3 simultaneamente."
	SiNo
		Escribir "No es multiplo de 2 y 3"
	FinSi
	
FinAlgoritmo
