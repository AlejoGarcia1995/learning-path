Algoritmo EJERCICIO6
	//La cifra más baja. Pedir por pantalla un número de tres cifras (de 100 a 999) (entero). 
	//Devolver cuál es la cifra más baja del número introducido. 
	//Nota: hay que comprobar que el número es de 3 cifras. 
	//Ejemplo: si introducimos el número 272, el algoritmo debe devolver: "La cifra más baja 
	//para el número 272 es 2". Pista: hay que utilizar el operador MOD y la función trunc(valor). Esta función 
	//devuelve la parte entera de un número real (ejemplo, de 23.45, devuelve 23)
	
	Definir nTotal, n1, n2, n3 Como Entero
	nTotal = 0
	n1 = 0
	n2 = 0
	n3 = 0
	
	Escribir "Ingresar un numero de 3 digitos (100 al 999): "
	Leer nTotal
	
	n1 = trunc(nTotal/100)
	n2 = trunc((nTotal mod 100) / 10)
	n3 = nTotal mod 10
	
	si (n1 > n2) Y (n1 > n3) Entonces
		Escribir "El digito de mayor valor es el: ", n1
	SiNo
		si (n2 > n1) Y (n2 > n3) Entonces
			Escribir "El digito de mayor valor es el: ", n2
		SiNo
			si (n3 > n1) Y (n3 > n2) Entonces
				Escribir "El digito de mayor valor es el: ", n3
			SiNo
				si (n1 = n2) Entonces
					Escribir "El digito de mayor valor es el: ", n1
				SiNo
					si (n1 = n3) Entonces
						Escribir "El digito de mayor valor es el: ", n1
					SiNo
						si (n2 = n3) Entonces
							Escribir "El digito de mayor valor es el: ", n2	
						FinSi
					FinSi
				FinSi
			FinSi
		FinSi
	FinSi
	
FinAlgoritmo
