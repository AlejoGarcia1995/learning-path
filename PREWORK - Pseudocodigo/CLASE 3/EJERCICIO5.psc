Algoritmo EJERCICIO5
	//Pedir un número por consola (entero) y decir si es menor, igual o mayor a 10. Hacer 
	//que el programa continúe pidiendo un número hasta que introduzcamos el 0, y 
	//entonces, terminará. 
	//Ejemplo: 
	//1) Introduce número: 23 
	//2) 23 es mayor que 10 
	//1) Introduce número: 10 
	//2) 10 es igual a 10 
	//1) Introduce número: 2 
	//2) 2 es menor que 10 
	//1) Introduce número: 0 
	//2) 0 es menor que 10 
	//3) Adios! 
	
	Definir numeroUsuario Como Entero
	numeroUsuario = 0
	
	Escribir "Escribir un numero: "
	Leer numeroUsuario
	
	Mientras numeroUsuario <> 0 Hacer
		si numeroUsuario < 10 Entonces
			Escribir "El numero ", numeroUsuario, " es menor que 10."
			Escribir "Escribir un numero: "
			Leer numeroUsuario
		SiNo
			si numeroUsuario = 10 Entonces
				Escribir "El numero ", numeroUsuario, " es igual a 10"
				Escribir "Escribir un numero: "
				Leer numeroUsuario
			SiNo
				si numeroUsuario > 10 Entonces
					Escribir "el numero ", numeroUsuario, " es mayor a 10"
					Escribir "Escribir un numero: "
					Leer numeroUsuario
				FinSi
			FinSi
		FinSi
	FinMientras
	Escribir "Adios!"
	
FinAlgoritmo
