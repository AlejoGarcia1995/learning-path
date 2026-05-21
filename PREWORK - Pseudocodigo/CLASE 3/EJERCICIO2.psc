Algoritmo EJERCICIO2
	//Pedir dos números por consola (enteros) y sumar (entero) todos los números que hay 
	//entre ellos. 
	//Nota: vamos a suponer que el primer número que introduce el usuario SIEMPRE es   
	//menor que el segundo 
	//Ejemplo: si los números introducidos son el 4 y el 11, el resultado sería: 
			//5 + 6 + 7 + 8 + 9 + 10 = 45 
	
	Definir numero1, numero2, i, sumaDigitos Como Entero
	numero1 = 0
	numero2 = 0
	i = 0
	sumaDigitos = 0
	
	Escribir "Ingresar 2 numero para sumar los digitos que hay entre medio de ambos,"
	
	Escribir "Numero uno: "
	Leer numero1
	
	Escribir "Numero dos: "
	Leer numero2
	
	si numero1 < numero2 Entonces
		Para i = numero1 + 1 Hasta numero2 - 1 Hacer
			sumaDigitos = sumaDigitos + i
		FinPara
		Escribir "La suma de los digitos intermedios entre ", numero1, " y ", numero2 " es: ", sumaDigitos
	SiNo
		Para i = numero2 + 1 Hasta numero1 - 1 Hacer
			sumaDigitos = sumaDigitos - i
		FinPara
		Escribir "La suma de los digitos intermedios entre ", numero1, " y ", numero2 " es: ", (sumaDigitos * (-1))
	FinSi
FinAlgoritmo
